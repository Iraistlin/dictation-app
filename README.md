# Dictation

An offline dictation app for Android, built on Cohere Transcribe 2 Nano.
Speech never leaves the phone.

- **Engine:** [CrispASR](https://github.com/CrispStrobe/CrispASR) (MIT), built for arm64 in GitHub Actions and shipped inside the app.
- **Model:** Cohere Transcribe 2 Nano, 8-bit GGUF (481 MB), downloaded once on first launch.
- **Mac version:** see `docs/mac-reuse.md` for what it can reuse.
- **Text cleanup:** `textcore/`, plain Kotlin with tests. It handles voice commands ("new line", "new paragraph", "period", "scratch that"), leftover filler words and stutters, and your own word list. Kept free of Android code so the Mac version can share it.

## Getting the app

Every push to `main` builds the app. Open **Releases**, download the newest `dictation-N.apk` on the phone, and install it.
The first launch asks to download the speech model.

## Measured

Galaxy S26 Ultra, Termux CPU build, 6 threads: an 11 s clip took 0.82 s (13.5x real time).
