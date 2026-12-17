import CoreGraphics
import Foundation

// Lists the windows of one process, front to back, and says whether the update
// prompt is covered by another of its windows. Used by the build's checks.
guard CommandLine.arguments.count > 1, let pid = Int32(CommandLine.arguments[1]) else {
    print("usage: windowcheck <pid> [--after]")
    exit(2)
}
let list = CGWindowListCopyWindowInfo([.optionOnScreenOnly], kCGNullWindowID) as? [[String: Any]] ?? []
let screenHeight = CGDisplayBounds(CGMainDisplayID()).height
var mine: [(layer: Int, rect: CGRect)] = []
for w in list where (w[kCGWindowOwnerPID as String] as? Int32) == pid {
    let layer = w[kCGWindowLayer as String] as? Int ?? 0
    var r = CGRect.zero
    if let b = w[kCGWindowBounds as String] as? NSDictionary {
        _ = CGRectMakeWithDictionaryRepresentation(b as CFDictionary, &r)
    }
    print("window, front to back: layer \(layer), at \(Int(r.minX)),\(Int(r.minY)), \(Int(r.width)) by \(Int(r.height))")
    mine.append((layer, r))
}
// The prompt: alert-sized, and not the dock along the bottom edge.
let notchBack = mine.contains { $0.layer >= 25 && $0.rect.height > 300 }
if CommandLine.arguments.count > 2, CommandLine.arguments[2] == "--after" {
    print("After pressing Later: notch window back on screen: \(notchBack ? "yes" : "no")")
    exit(notchBack ? 0 : 1)
}
guard let index = mine.firstIndex(where: {
    $0.rect.width >= 250 && $0.rect.width < 700 && $0.rect.height >= 100 && $0.rect.height < 500
        && $0.rect.maxY < screenHeight - 2
}) else {
    print("Update prompt: not on screen")
    exit(1)
}
let prompt = mine[index]
let coveredBy = mine[..<index].filter { $0.rect.intersects(prompt.rect) }
print("Update prompt: layer \(prompt.layer), top at \(Int(prompt.rect.minY)) of \(Int(screenHeight)); "
    + "covered by another Nook window: \(coveredBy.isEmpty ? "no" : "yes (layer \(coveredBy.map(\.layer)))")")
exit(coveredBy.isEmpty ? 0 : 1)
