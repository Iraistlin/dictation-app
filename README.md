# Dictation

Offline dictation for Android and the Mac. Speech never leaves the device.
Both apps use the same speech model (Cohere Transcribe 2 Nano, through
[CrispASR](https://github.com/CrispStrobe/CrispASR)) and the same cleanup rules.
The Mac also runs a small trained text model (MiniCPM5 1B) for smarter cleanup,
rewrites and spoken edits.

## Where things are

| Folder | What it is |
| --- | --- |
| `app/` | The Android app (Kotlin, Jetpack Compose). Record, transcribe, history, settings. |
| `textcore/` | The phone's text rules, plain Kotlin with tests: voice commands, fillers, stutters, your word list, near-miss names, snippets. |
| `mac/` | The Mac app (Swift). Menu bar app, hold a key to dictate into any app. See `mac/README.md`. |
| `mac/Sources/DictationText/` | The Mac's text rules: a Swift copy of `textcore/`, plus the checks around the text model. |
| `mac/llm/` | A small C wrapper over llama.cpp that the Mac app loads to run the text model. |
| `testdata/formatter-cases.txt` | Cleanup cases that both apps' tests run, so the two clean up text the same way. |
| `testdata/cleanup-eval/`, `testdata/rewrite-eval/`, `testdata/llm-eval/` | Held-out cases for scoring the text model. |
| `testdata/compare/` | Dictations for comparing against other dictation apps. |
| `tools/cleanup-train/` | Training the text model: example writing, LoRA training (MLX), merging, scoring. |
| `graphify-out/` | A generated map of the code. Rebuild it with `graphify update .` after code changes. |
| `docs/` | `ARCHITECTURE.md` (layers, rules, where new code goes), notes on what the Mac reuses from the phone. |
| `code-map/` | Obsidian notes made from the Graphify map, one per source file, linking to the real code. Open this whole folder as an Obsidian vault and press Cmd+G for Graph view. |

## How a dictation flows

1. **Record:** the mic (including Bluetooth headsets) at 16 kHz.
2. **Transcribe:** Cohere Transcribe 2 Nano (8-bit GGUF, about 480 MB) in clean mode.
3. **Clean up with rules:** the formatter turns spoken commands into text ("new line", "period", "scratch that"), drops leftover fillers and stutters, and applies your word list.
4. **Clean up with the text model (Mac):** removes what the rules can't, like a filler "like" or a corrected false start. A guard keeps the rules' text if the model changes any real word.
5. **Insert:** the phone shows the text to copy; the Mac pastes it into the app you're typing in.

Rewrites (Summary, Key points, More professional, Shorter, Longer, Rephrase, Friendlier, More casual, or your own request) run only inside the Mac app's window, never on text sent to other apps.

## Builds

GitHub Actions builds everything; there is nothing to install locally.

| Workflow | What it does |
| --- | --- |
| `build.yml` | Builds the Android app and its engine, runs the tests, and puts `dictation-N.apk` on Releases. |
| `mac.yml` | Runs the Mac tests, builds the engines and the app, checks it transcribes, and puts `Dictation-mac-N.zip` on Releases. Builds from other branches are marked as test builds. |
| `rewrite-train.yml` | One training round for the text model, with scores against the untrained model and Qwen3 4B. Run by hand. |
| `publish-text-model.yml` | Turns a training round into the GGUF the Mac app downloads, scores it, and puts it on a release. Run by hand. |

## Memory and disk

Models load when needed and unload when idle (both after 30 seconds; they load when you press the hotkey, not at launch), both are quantized, and each Mac build reports its size and peak memory.

## Measured

- Speech, Galaxy S26 Ultra: an 11 s clip in 0.82 s (13.5x real time).
- Text model, a quarter each of rounds 8 and 10 and half a preference round (trained to keep words, amounts and short summaries), shrunk with an importance matrix from a random spread of training examples (Q4_K_M, 688 MB): cleanup 158 of 158 (round 8: 149), 37 of 40 and 45 of 48 on two held-out sets (build 125: 37 and 39); summaries 10 of 12 on the first try (build 125: 5); rewrites 90 of 120 on the first try (build 125: 85).
