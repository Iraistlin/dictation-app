import Foundation

/// One message between Nook and its model helper, the separate process that
/// holds the speech and text models while you dictate.
///
/// A frame is 8 bytes (the header's length, then the payload's length, both
/// 32-bit little-endian), then a JSON header, then raw bytes such as audio.
public enum HelperFrame {
    public enum FrameError: Error, Equatable {
        case tooLarge
        case notAnObject
    }

    /// The largest header and payload a frame may carry: 16 MB of JSON and
    /// 512 MB of payload (about two hours of 16 kHz audio).
    public static let maxHeader = 16 << 20
    public static let maxPayload = 512 << 20
    public static let prefixSize = 8

    public static func encode(_ header: [String: Any], payload: Data = Data()) throws -> Data {
        let json = try JSONSerialization.data(withJSONObject: header)
        guard json.count <= maxHeader, payload.count <= maxPayload else { throw FrameError.tooLarge }
        var out = Data(capacity: prefixSize + json.count + payload.count)
        out.append(contentsOf: le32(UInt32(json.count)))
        out.append(contentsOf: le32(UInt32(payload.count)))
        out.append(json)
        out.append(payload)
        return out
    }

    /// The two lengths from a frame's first 8 bytes, or nil if they are out of range.
    public static func lengths(_ prefix: Data) -> (header: Int, payload: Int)? {
        guard prefix.count == prefixSize else { return nil }
        let b = [UInt8](prefix)
        let h = Int(b[0]) | Int(b[1]) << 8 | Int(b[2]) << 16 | Int(b[3]) << 24
        let p = Int(b[4]) | Int(b[5]) << 8 | Int(b[6]) << 16 | Int(b[7]) << 24
        guard h <= maxHeader, p <= maxPayload else { return nil }
        return (h, p)
    }

    public static func header(_ json: Data) throws -> [String: Any] {
        guard let dict = try JSONSerialization.jsonObject(with: json) as? [String: Any] else {
            throw FrameError.notAnObject
        }
        return dict
    }

    /// Audio samples as raw bytes, and back.
    public static func payload(_ samples: [Float]) -> Data {
        samples.withUnsafeBufferPointer { Data(buffer: $0) }
    }

    public static func samples(_ payload: Data) -> [Float] {
        let count = payload.count / MemoryLayout<Float>.size
        var out = [Float](repeating: 0, count: count)
        out.withUnsafeMutableBytes { dst in
            payload.withUnsafeBytes { src in
                if count > 0 { dst.copyMemory(from: UnsafeRawBufferPointer(rebasing: src[0..<(count * 4)])) }
            }
        }
        return out
    }

    private static func le32(_ v: UInt32) -> [UInt8] {
        [UInt8(v & 0xff), UInt8(v >> 8 & 0xff), UInt8(v >> 16 & 0xff), UInt8(v >> 24 & 0xff)]
    }
}
