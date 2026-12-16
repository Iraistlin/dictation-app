import AppKit
import Combine
import SQLite3
import SwiftUI

/// New iMessages, read from Messages' own database on this Mac.
///
/// macOS keeps that database behind Full Disk Access, so this widget asks for
/// it plainly and does nothing until it's given. It doesn't poll: it watches
/// the database file and reads the newest few messages only when it changes.
/// It runs only while the Messages widget is on a board.
final class MessagesReader: ObservableObject {
    static let shared = MessagesReader()

    struct Message: Identifiable, Equatable {
        let id: Int64
        let text: String
        /// A phone number, an email address, or a group's name.
        let from: String
        /// Messages' id for the conversation, used to reply.
        let chat: String
        let date: Date
    }

    enum Access: Equatable { case unknown, granted, needed }

    @Published private(set) var recent: [Message] = []
    @Published private(set) var access: Access = .unknown
    /// A message that came in while Nook was watching.
    let arrived = PassthroughSubject<Message, Never>()

    private let queue = DispatchQueue(label: "nook.messages", qos: .utility)
    private var watchers: [DispatchSourceFileSystemObject] = []
    private var pending: DispatchWorkItem?
    private var lastSeen: Int64 = 0
    private var running = false

    static var folder: URL {
        FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent("Library/Messages", isDirectory: true)
    }

    func start() {
        guard !running else { return }
        running = true
        queue.async { [weak self] in
            self?.read(first: true)
            self?.watch()
        }
    }

    func stop() {
        guard running else { return }
        running = false
        queue.async { [weak self] in
            self?.watchers.forEach { $0.cancel() }
            self?.watchers = []
            DispatchQueue.main.async { self?.recent = [] }
        }
    }

    /// Checks again, after the user turns on Full Disk Access.
    func retry() {
        queue.async { [weak self] in
            self?.read(first: true)
            if self?.watchers.isEmpty == true { self?.watch() }
        }
    }

    /// Sends a reply in the same conversation. The text goes in as an argument, so nothing in it can run.
    func reply(_ text: String, to message: Message, done: @escaping (Bool) -> Void) {
        let p = Process()
        p.executableURL = URL(fileURLWithPath: "/usr/bin/osascript")
        p.arguments = ["-e", "on run argv",
                       "-e", "tell application \"Messages\" to send (item 1 of argv) to chat id (item 2 of argv)",
                       "-e", "end run", text, message.chat]
        p.standardOutput = FileHandle.nullDevice
        p.standardError = FileHandle.nullDevice
        p.terminationHandler = { proc in DispatchQueue.main.async { done(proc.terminationStatus == 0) } }
        do { try p.run() } catch { done(false) }
    }

    // MARK: Watching

    private func watch() {
        guard running, watchers.isEmpty else { return }
        for name in ["chat.db", "chat.db-wal"] {
            let path = Self.folder.appendingPathComponent(name).path
            let fd = open(path, O_EVTONLY)
            guard fd >= 0 else { continue }
            let src = DispatchSource.makeFileSystemObjectSource(fileDescriptor: fd, eventMask: [.write, .extend, .delete, .rename],
                                                                queue: queue)
            src.setEventHandler { [weak self, weak src] in
                guard let self = self else { return }
                if let e = src?.data, e.contains(.delete) || e.contains(.rename) {
                    // The file was replaced: watch the new one.
                    self.watchers.forEach { $0.cancel() }
                    self.watchers = []
                    self.queue.asyncAfter(deadline: .now() + 1) { self.watch() }
                }
                self.soon()
            }
            src.setCancelHandler { close(fd) }
            src.resume()
            watchers.append(src)
        }
    }

    /// Many writes come at once when a message lands; read once they settle.
    private func soon() {
        pending?.cancel()
        let w = DispatchWorkItem { [weak self] in self?.read(first: false) }
        pending = w
        queue.asyncAfter(deadline: .now() + 0.4, execute: w)
    }

    // MARK: Reading

    private func read(first: Bool) {
        let path = Self.folder.appendingPathComponent("chat.db").path
        var db: OpaquePointer?
        guard sqlite3_open_v2(path, &db, SQLITE_OPEN_READONLY, nil) == SQLITE_OK, let db = db else {
            sqlite3_close(db)
            publish(access: .needed, messages: nil)
            return
        }
        defer { sqlite3_close(db) }
        let sql = """
            SELECT m.ROWID, m.text, m.attributedBody, m.date, IFNULL(h.id, ''), IFNULL(c.guid, ''), IFNULL(c.display_name, '')
            FROM message m
            LEFT JOIN handle h ON h.ROWID = m.handle_id
            LEFT JOIN chat_message_join j ON j.message_id = m.ROWID
            LEFT JOIN chat c ON c.ROWID = j.chat_id
            WHERE m.is_from_me = 0 AND m.item_type = 0 AND m.associated_message_type = 0
            ORDER BY m.date DESC LIMIT 5
            """
        var stmt: OpaquePointer?
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK else {
            sqlite3_finalize(stmt)
            publish(access: .needed, messages: nil)
            return
        }
        defer { sqlite3_finalize(stmt) }
        var out: [Message] = []
        while sqlite3_step(stmt) == SQLITE_ROW {
            let id = sqlite3_column_int64(stmt, 0)
            var text = Self.string(stmt, 1) ?? ""
            if text.isEmpty, let blob = sqlite3_column_blob(stmt, 2) {
                let data = Data(bytes: blob, count: Int(sqlite3_column_bytes(stmt, 2)))
                text = Self.textFromBody(data) ?? ""
            }
            let raw = sqlite3_column_int64(stmt, 3)
            let seconds = raw > 1_000_000_000_000 ? Double(raw) / 1_000_000_000 : Double(raw)
            let group = Self.string(stmt, 6) ?? ""
            let handle = Self.string(stmt, 4) ?? ""
            let chat = Self.string(stmt, 5) ?? ""
            guard !chat.isEmpty else { continue }
            out.append(Message(id: id, text: text.isEmpty ? "Attachment" : text, from: group.isEmpty ? handle : group,
                               chat: chat, date: Date(timeIntervalSinceReferenceDate: seconds)))
        }
        let newest = out.first?.id ?? lastSeen
        let fresh = first ? [] : out.filter { $0.id > lastSeen }
        lastSeen = max(lastSeen, newest)
        publish(access: .granted, messages: out)
        if let m = fresh.first { DispatchQueue.main.async { self.arrived.send(m) } }
    }

    /// For pictures of the app.
    func preview() {
        access = .granted
        recent = [Message(id: 1, text: "Running ten late, save me a seat", from: "Maya Chen", chat: "", date: Date())]
    }

    private func publish(access: Access, messages: [Message]?) {
        DispatchQueue.main.async {
            self.access = access
            if let m = messages, m != self.recent { self.recent = m }
        }
    }

    private static func string(_ stmt: OpaquePointer?, _ col: Int32) -> String? {
        guard let c = sqlite3_column_text(stmt, col) else { return nil }
        return String(cString: c)
    }

    /// Newer macOS keeps the text only in `attributedBody`, an archived
    /// NSAttributedString. Its plain text follows the "NSString" class name,
    /// after a few marker bytes and a length. Read by hand: unarchiving
    /// someone else's data with NSUnarchiver can throw and crash.
    static func textFromBody(_ data: Data) -> String? {
        let bytes = [UInt8](data)
        let marker = Array("NSString".utf8)
        guard bytes.count > marker.count + 8,
              let at = (0...(bytes.count - marker.count)).first(where: { Array(bytes[$0..<$0 + marker.count]) == marker })
        else { return nil }
        var i = at + marker.count + 5
        guard i < bytes.count else { return nil }
        var length = Int(bytes[i])
        i += 1
        if length == 0x81, i + 2 <= bytes.count {
            length = Int(bytes[i]) | Int(bytes[i + 1]) << 8
            i += 2
        } else if length == 0x82, i + 4 <= bytes.count {
            length = Int(bytes[i]) | Int(bytes[i + 1]) << 8 | Int(bytes[i + 2]) << 16 | Int(bytes[i + 3]) << 24
            i += 4
        }
        guard length > 0, i + length <= bytes.count else { return nil }
        return String(bytes: bytes[i..<i + length], encoding: .utf8)
    }

    static func openPrivacy() {
        if let u = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_AllFiles") {
            NSWorkspace.shared.open(u)
        }
    }
}

struct MessagesWidget: View {
    @ObservedObject var reader: MessagesReader
    @State private var picked: Int64?
    @State private var draft = ""
    @State private var sending = false
    @State private var note: String?

    private var target: MessagesReader.Message? {
        reader.recent.first { $0.id == picked } ?? reader.recent.first
    }

    var body: some View {
        NotchCard {
            VStack(alignment: .leading, spacing: 8) {
                WidgetHeader(icon: "message.fill", text: "Messages")
                switch reader.access {
                case .needed: needsAccess
                case .unknown:
                    Spacer(minLength: 0)
                    ProgressView().controlSize(.small)
                case .granted: list
                }
            }
        }
    }

    private var needsAccess: some View {
        VStack(alignment: .leading, spacing: 6) {
            Spacer(minLength: 0)
            Text("Needs Full Disk Access").font(.system(size: 14, weight: .semibold))
            Text("macOS keeps messages there. Turn on Nook, then check again.")
                .font(.system(size: 11)).foregroundColor(NotchStyle.secondary).fixedSize(horizontal: false, vertical: true)
            HStack {
                Button("Open Settings") { MessagesReader.openPrivacy() }.buttonStyle(.borderedProminent)
                Button("Check again") { reader.retry() }.buttonStyle(.bordered)
            }
            .controlSize(.small)
        }
    }

    @ViewBuilder private var list: some View {
        if reader.recent.isEmpty {
            Spacer(minLength: 0)
            Text("No messages yet").font(.system(size: 13, weight: .semibold))
        } else {
            VStack(alignment: .leading, spacing: 4) {
                ForEach(reader.recent.prefix(2)) { m in row(m) }
            }
            Spacer(minLength: 0)
            replyField
        }
    }

    private func row(_ m: MessagesReader.Message) -> some View {
        let on = m.id == target?.id
        return Button { picked = m.id } label: {
            VStack(alignment: .leading, spacing: 1) {
                HStack {
                    Text(m.from).font(.system(size: 11, weight: .semibold)).lineLimit(1)
                    Spacer(minLength: 4)
                    Text(m.date, style: .time).font(.system(size: 10)).foregroundColor(NotchStyle.secondary)
                }
                Text(m.text).font(.system(size: 12)).lineLimit(1).foregroundColor(.white.opacity(0.9))
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(RoundedRectangle(cornerRadius: 8, style: .continuous).fill(on ? NotchStyle.rowHover : NotchStyle.row))
        }
        .buttonStyle(.plain)
    }

    private var replyField: some View {
        HStack(spacing: 6) {
            TextField(note ?? "Reply…", text: $draft)
                .textFieldStyle(.plain)
                .font(.system(size: 12))
                .padding(.horizontal, 8)
                .frame(height: 26)
                .background(Capsule().fill(NotchStyle.row))
                .onSubmit(send)
            Button(action: send) {
                Image(systemName: sending ? "ellipsis" : "arrow.up.circle.fill").font(.system(size: 18))
            }
            .buttonStyle(.plain)
            .disabled(draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || sending)
            .help(target.map { "Send to \($0.from)" } ?? "Send")
        }
    }

    private func send() {
        let text = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty, let m = target, !sending else { return }
        sending = true
        reader.reply(text, to: m) { ok in
            sending = false
            if ok { draft = ""; note = "Sent" } else { note = "Messages said no. Check Automation." }
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) { note = nil }
        }
    }
}
