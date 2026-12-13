// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "Dictation",
    platforms: [.macOS(.v13)],
    products: [
        .executable(name: "Dictation", targets: ["Dictation"]),
        .library(name: "DictationText", targets: ["DictationText"]),
    ],
    targets: [
        // Text cleanup and voice commands: a Swift port of textcore/ (Kotlin).
        // Both run the cases in testdata/formatter-cases.txt, so they behave the same.
        .target(name: "DictationText"),
        .testTarget(name: "DictationTextTests", dependencies: ["DictationText"]),
        // The menu-bar app. The speech engine (CrispASR) is loaded at run time
        // from the app bundle's Frameworks folder, so it isn't linked here.
        .executableTarget(
            name: "Dictation",
            dependencies: ["DictationText"],
            linkerSettings: [
                .linkedFramework("AppKit"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("Carbon"),
                .linkedFramework("CoreAudio"),
                .linkedFramework("IOKit"),
                .linkedFramework("ServiceManagement"),
            ]
        ),
    ]
)
