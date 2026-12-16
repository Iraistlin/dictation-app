# Nook for Mac

The Mac version of the phone app: hold a key, talk, and the text appears in
whatever app you're typing in. Offline, on Apple silicon.

- **Menu bar app** (`AppDelegate.swift`): a mic icon, no Dock icon.
- **Hotkey** (`Hotkey.swift`, `Dictator.swift`): hold Right Option to talk, let go to finish.
  Double-tap to talk hands-free, tap again to finish. Esc cancels. Right Command or Fn can be picked instead.
- **Floating pill** (`Pill.swift`): shows it's listening, the level and the mic, without taking focus.
- **Typing into other apps** (`Inserter.swift`): pastes with ⌘V and puts the old clipboard back.
- **Engine** (`Engine.swift`): CrispASR, the same commit as the phone, built with Metal as dylibs
  (`scripts/build-engine.sh`) and loaded at run time. The model stays loaded between dictations and
  unloads after 15 idle minutes.
- **Model** (`ModelStore.swift`): Cohere Transcribe 2 Nano Q8_0, the same file as the phone, downloaded
  once into `~/Library/Application Support/Dictation`.
- **Text cleanup** (`Sources/DictationText`): a Swift port of `textcore/`. Both run every case in
  `testdata/formatter-cases.txt`; a rule change goes in both, with its new cases in that one file.

## Building

`.github/workflows/mac.yml` builds on GitHub's macOS runners: it runs the cleanup tests, builds the engine,
builds the app, transcribes a sample through the real engine and model, then signs and zips
`Nook.app` into the repo's Releases.

Signing uses a private self-signed key kept in the repo's Actions secrets `SIGNING_P12_BASE64` and
`SIGNING_P12_PASSWORD`, made once with `scripts/make-signing-key.sh`. It isn't trusted by Apple, so macOS
asks once to allow the app, but every build has the same identity, so the Microphone and Accessibility
permissions carry over to updates. Until the secrets exist, builds fall back to the old public key in
`signing/` and the build log warns about it.

`Dictation --check file.wav` transcribes one file and prints the timing, for testing the engine.
