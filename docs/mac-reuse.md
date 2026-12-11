# What the Mac version can reuse

The Mac app (M3, 8 GB, a floating window bound to a key that types into any
app) should stay close to the phone app. These parts carry over.

## Speech engine and model

- **Engine:** CrispASR at the same commit the phone uses (see `CRISPASR_SHA` in
  `.github/workflows/build.yml`). On a Mac it builds natively with CMake and
  can use Metal on Apple silicon.
- **Model:** the same Cohere Transcribe 2 Nano Q8_0 GGUF (481 MB), from the
  same Hugging Face file the phone downloads (see `MODEL_URL` in `Engine.kt`). Nano is
  the right size for 8 GB of memory.
- **How the phone calls it:** `app/src/main/java/app/dictation/Engine.kt`.
  The flags are worth copying as they are: `--transcript-mode` for clean
  mode, `--hotwords` for the word list, `-nt -np` for plain output, and
  `-otxt -of <base>` to get the text in a file instead of parsing stdout.
  On a Mac it's better to link the library and keep the model loaded, so
  each dictation skips the model load.

## Text cleanup and voice commands

- `textcore/` is plain Kotlin with no Android code: voice commands ("new
  line", "new paragraph", "period", "scratch that"), leftover filler words
  and stutters, and the custom word list.
- A Kotlin/JVM Mac app can use the module directly. A Swift app needs a
  port, and `textcore/src/test/.../DictationFormatterTest.kt` is the spec:
  the port should pass the same cases.

## Things learned on the phone

- Audio must be 16 kHz mono 16-bit for the model (`Recorder.kt`).
- Show a live level meter and say which mic is in use. Most "it isn't
  hearing me" problems were the wrong mic, not the model.
- Keep the last recording so it can be played back when a dictation comes
  back empty.

## What doesn't carry over

The Android UI, mic routing (`Mics.kt`) and model download screen are
phone-only.
