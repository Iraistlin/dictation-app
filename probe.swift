import AppKit
import ApplicationServices
print("AX trusted:", AXIsProcessTrusted())
print("screen:", NSScreen.main?.frame ?? .zero, "scale:", NSScreen.main?.backingScaleFactor ?? 0)
let target = CGPoint(x: 400, y: 300)
CGEvent(mouseEventSource: nil, mouseType: .mouseMoved, mouseCursorPosition: target, mouseButton: .left)?.post(tap: .cghidEventTap)
usleep(300_000)
print("cursor after move:", CGEvent(source: nil)?.location ?? .zero)
print("preflight screen capture:", CGPreflightScreenCaptureAccess())
