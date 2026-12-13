# Architecture

How the code is laid out, the rules that keep the two apps in step, and where
new work goes. The README covers what the app does and how a dictation flows;
this is for whoever changes the code next.

## Layers

Each layer only calls the one below it.

| Layer | Phone | Mac | What lives here |
| --- | --- | --- | --- |
| Screens | `app/.../*Screen.kt`, `*Activity.kt`, `Ui.kt` | `MainView.swift` and one file per tab (`DictateTab`, `HistoryTab`, `WordsTab`, `SnippetsTab`, `SettingsTab`), `SetupCard`, `Pill`, `Components` | Layout and user input only. No text rules, no model calls. |
| Flow | `MainActivity.kt` | `Dictator.swift`, `AppDelegate.swift` | One dictation from key or button to inserted text: record, transcribe, clean up, insert, save to history. |
| Shared rules | `textcore/` (Kotlin) | `mac/Sources/DictationText/` (Swift) | Pure text code with no platform imports: voice commands, fillers, your words, snippets, the guard around the text model, history stats, `ModelHost`. Fully unit tested. |
| Engines | `Engine.kt`, `TextModel.kt` | `Engine.swift` (speech), `LLM.swift` (text) | Load a model, run it, unload it. C libraries (CrispASR, llama.cpp through `mac/llm/` and `llm-cli/`) loaded at run time. |
| Platform | `Recorder.kt`, `Mics.kt`, `Download.kt` | `Audio.swift`, `Inserter.swift`, `Hotkey.swift`, `ModelStore.swift`, `Mover.swift` | Mics, downloads, pasting into other apps, permissions, install location. |

## Rules that keep it healthy

- **One spec for both apps.** `textcore/` and `DictationText/` are ports of each
  other. Both run `testdata/formatter-cases.txt`, so a cleanup case added there
  is checked on both. Change a rule in both languages in the same commit.
- **The model never gets the last word.** Rules run first. The text model's
  cleanup goes through `CleanupGuard`, which keeps the rules' text if the model
  added, dropped or changed a real word or dropped a symbol like `(`.
- **Rewrites stay in the app.** Hotkey dictation into other apps is cleanup
  only; rewrites and spoken edits run only in the Dictation window.
- **Each model has one serial queue.** All work on a model runs on its own
  queue (`Engine.queue`, `LLM.queue`), so a model is never used from two
  threads at once. `isLoaded` is a `LockedFlag`, safe to read anywhere.
- **Memory has one budget.** Every model registers with `ModelHost` and calls
  `makeRoom(for:)` before it loads. The budget is a quarter of the Mac's memory
  (2 GB on 8 GB). Speech (about 0.5 GB) and text (about 0.7 GB) fit together;
  a bigger model added later pushes them out, least recently used first, and
  they reload when next needed. Models also unload when idle (both after
  30 seconds; they load on the hotkey, not at launch).
- **Disk has one copy of each model,** in `~/Library/Application Support/Dictation`
  on the Mac and app storage on the phone. A new text model round deletes the
  old one after it downloads, and the Mac app removes leftovers at launch.
- **Size and memory don't grow.** A new text model round ships only if it beats
  the last one at the same size (Q4_K_M, about 690 MB). Each Mac build reports
  peak memory and app size.

## Adding things

- **A new text task** (a rewrite style, say): add its instruction to
  `tools/cleanup-train/tasks.json` and `LLM.Task` (the build checks they match
  word for word), add examples in `gen_rewrites.py`, add held-out cases in
  `testdata/rewrite-eval/`, then train a round.
- **A new voice command or cleanup rule:** add cases to
  `testdata/formatter-cases.txt` first, then the rule in both
  `DictationFormatter.kt` and `DictationFormatter.swift`.
- **A new model or feature that needs one** (a coding helper, say): give it its
  own engine class with its own queue, conform it to `HostedModel`, call
  `ModelHost.shared.makeRoom(for: self)` just before loading and
  `ModelHost.shared.used(self)` on each use, and keep its files in `ModelStore`
  so they're downloaded and cleaned up the same way. Its screen goes in a new
  tab file; its text logic, if any, in `DictationText/` with tests.
- **A new screen:** a new file per tab. Keep state in the flow layer or an
  `ObservableObject`, not in the view.

## Training

`tools/cleanup-train/` writes examples with a teacher model (Qwen3 4B), trains
a LoRA on MiniCPM5 1B with MLX, merges, converts to GGUF, and scores:

- **Cleanup:** `cleanup_eval.py` on `testdata/cleanup-eval/`, scored by rules
  (no real word lost, fillers gone), through the same guard the apps use.
- **Rewrites:** `rewrite_eval.py` on `testdata/rewrite-eval/`: fact checks, a
  shape check per task, and a judge. The teacher's family (Qwen) judges for the
  score rounds are compared on, and a second judge from another family
  (Phi-4 mini) gives a second opinion beside it, so a round can't win just by
  sounding like the teacher.

## Checks

| Workflow | When | What |
| --- | --- | --- |
| `checks.yml` | every push | ruff on the Python tools, ktlint and the shared-rule tests on Kotlin, SwiftLint and the shared-rule tests on Swift. Lint runs against `ktlint-baseline.xml` and `swiftlint-baseline.json`: old problems are listed there, new ones fail. |
| `build.yml` | pushes that touch anything but the Mac app and docs | Phone APK and its tests. |
| `mac.yml` | main, or by hand | Mac app, with an end-to-end transcription check, and a release. |
| `graph.yml` | main | Refreshes `graphify-out/` and the Obsidian notes in `code-map/` (the repo root is the vault). |

## Known gaps

- The phone has no `ModelHost` yet; it holds one text model and one speech model
  and has more memory, so it hasn't needed one.
- The Kotlin and Swift rules agree on every shared case, but untested edges
  (unusual Unicode, Windows line endings) could still differ.
- The lint baselines hold about 360 ktlint and 60 SwiftLint findings from before
  lint was added. Fix them a file at a time when touching the file.
