# Notes for Copilot

The app: `app/` is the Android app (`MainActivity`; `Recorder` captures audio; `Engine` runs the CrispASR speech engine on Cohere Transcribe 2 Nano; `History`). `textcore/` is plain Kotlin text cleanup (`DictationFormatter`: filler words, voice commands) with its own tests. `.github/workflows/build.yml` cross-compiles the engine with the Android NDK and builds the APK.

`graphify-out/` holds a map of the code built by Graphify (`pip install graphifyy==0.9.129`, then `graphify update .`). `graphify-out/GRAPH_REPORT.md` is a quick way to see how the parts connect, but treat it as a guide and check the source before relying on it. The graph files are generated, so review the code changes rather than the graph diff, but do say if the graph looks out of date.

`mac/` is the Mac app (Swift, menu bar, Apple silicon): `Dictator` runs the hold-a-key flow, `Hotkey` watches the key, `Recorder` captures 16 kHz audio, `Engine` loads CrispASR's dylibs with dlopen and runs Nano with Metal, `Inserter` pastes into the front app, `Pill` is the floating status window. `mac/Sources/DictationText` is a Swift port of `textcore`; the two must behave the same, and both run the test cases in `testdata/formatter-cases.txt`. `.github/workflows/mac.yml` builds and signs it.
