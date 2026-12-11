# Notes for Copilot

This repo keeps a code map built by Graphify in graphify-out/. Start with graphify-out/GRAPH_REPORT.md to see the main parts of the app and how they connect before reading source files. graphify-out/graph.json is rebuilt whole on each change, so a large diff to it in a pull request is expected; don't flag it.

The app: app/ is the Android app (MainActivity, Recorder, Engine runs the CrispASR speech engine, History). textcore/ is plain Kotlin text cleanup (DictationFormatter: filler words, voice commands) with its own tests. .github/workflows/build.yml cross-compiles the engine with the NDK and builds the APK.
