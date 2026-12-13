# Graph Report - wt-graph  (2026-12-13)

## Corpus Check
- 83 files · ~62,742 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 24 file(s) not represented in the graph (top: .xml 17, (none) 4, .keystore 1)
- WARNING: 24 of 113 files seen (21%) have no supported extractor and are missing from this graph entirely. It may look complete while representing only part of the codebase.

## Summary
- 1513 nodes · 2773 edges · 110 communities (65 shown, 45 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 148 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `1b0e469b`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .body
- AppSettings
- DictationScreen
- DictationFormatter
- steps
- SettingsScreen.kt
- Recorder.kt
- Ui.kt
- Dictation
- CLAUDE.md
- What the Mac version can reuse
- ScreenshotTest.kt
- DictationFormatter
- Dictator
- LLM
- String
- Test
- ActiveWindow
- steps
- Engine
- HistoryEntry
- ModelStore
- AppDelegate
- PillPanel
- Recorder
- Inserter
- RecordButton
- HistoryActivity.kt
- dictllm.c
- Page
- Snippets
- View
- .isRequest
- CleanupGuardTests
- History
- mac.yml
- Engine
- graph.yml
- Type
- Pill.swift
- Permissions
- steps
- Hotkey
- DictationFormatterTests
- DictateTab
- gen_data.py
- publish-text-model.yml
- tag
- train.py
- Tone
- MainActivity
- json
- Dictation for Mac
- Package.swift
- FlowRow
- .refreshTextActions
- publish
- on
- cleanup_eval.py
- Mics
- Phase
- env
- build
- with
- Side by side: our app vs Wispr Flow vs Eloquent
- build-llm.sh script
- .missingNumbers
- .entries
- DictationText
- XCTestCase
- Audio.swift
- Mic
- .runMic
- like_eval.py
- SettingsActivity
- with
- inputs
- HistoryEntry
- rewrite-train.yml
- gen_rewrites.py
- re
- History
- RecorderError
- rewrite_eval.py
- PillPanel
- publish
- extra_run
- resume_run
- SettingsTab
- VisualEffect
- AppKit
- AppDelegate.swift
- State

## God Nodes (most connected - your core abstractions)
1. `DictationScreen` - 39 edges
2. `Dictator` - 35 edges
3. `ModelStore` - 35 edges
4. `AppSettings` - 32 edges
5. `MainActivity` - 32 edges
6. `Recorder` - 29 edges
7. `DictationFormatter` - 26 edges
8. `DictationFormatter` - 25 edges
9. `LLM` - 25 edges
10. `Engine` - 21 edges

## Surprising Connections (you probably didn't know these)
- `Notes for Copilot` --references--> `Dictator`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Dictator.swift
- `Notes for Copilot` --references--> `Inserter`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Inserter.swift
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `Notes for Copilot` --references--> `Hotkey`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Hotkey.swift
- `.body` --calls--> `.content`  [INFERRED]
  mac/Sources/Dictation/MainView.swift → mac/Sources/Dictation/Pill.swift

## Import Cycles
- None detected.

## Communities (110 total, 45 thin omitted)

### Community 0 - ".body"
Cohesion: 0.12
Nodes (8): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "AppSettings"
Cohesion: 0.07
Nodes (27): Combine, AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .playSounds, .restoreClipboard (+19 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.10
Nodes (18): DictationFormatter, Break, Command, Config, Kind, MARK, NEWLINE, OPEN (+10 more)

### Community 4 - "steps"
Cohesion: 0.05
Nodes (44): runs-on, steps, timeout-minutes, concurrency, cancel-in-progress, group, env, CRISPASR_SHA (+36 more)

### Community 6 - "Recorder.kt"
Cohesion: 0.10
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 8 - "Ui.kt"
Cohesion: 0.10
Nodes (17): ButtonKind, FILLED, OUTLINED, TEXT, TONAL, divider(), dp(), face() (+9 more)

### Community 9 - "Dictation"
Cohesion: 0.29
Nodes (6): Builds, Dictation, How a dictation flows, Measured, Memory and disk, Where things are

### Community 12 - "What the Mac version can reuse"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 16 - "DictationFormatter"
Cohesion: 0.12
Nodes (17): DictationFormatter, Command, Config, Kind, mark, newline, open, paragraph (+9 more)

### Community 18 - "LLM"
Cohesion: 0.07
Nodes (24): LLM, API, .hasModel, LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing (+16 more)

### Community 19 - "String"
Cohesion: 0.24
Nodes (6): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, empty

### Community 20 - "Test"
Cohesion: 0.08
Nodes (10): Snippets, Entry, CommonWords, NameFixer, Piece, WordLearner, Suggestion, NameFixerTest (+2 more)

### Community 22 - "ActiveWindow"
Cohesion: 0.16
Nodes (7): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens, SwiftUI

### Community 23 - "steps"
Cohesion: 0.20
Nodes (12): steps, GH_REPO, GH_TOKEN, steps, continue-on-error, env, id, if (+4 more)

### Community 24 - "Engine"
Cohesion: 0.09
Nodes (10): Engine, API, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing (+2 more)

### Community 25 - "HistoryEntry"
Cohesion: 0.13
Nodes (8): HistoryEntry, .item, HistoryRow, .body, .meta, HistoryTab, .filtered, .groups

### Community 26 - "ModelStore"
Cohesion: 0.12
Nodes (8): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .modelSizeText, .modelURL, .progress, .supportDir

### Community 28 - "PillPanel"
Cohesion: 0.20
Nodes (6): PillModel, Phase, hidden, listening, message, working

### Community 30 - "Recorder"
Cohesion: 0.14
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 32 - "RecordButton"
Cohesion: 0.15
Nodes (8): RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING, Spring

### Community 35 - "Page"
Cohesion: 0.22
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

### Community 36 - "Snippets"
Cohesion: 0.31
Nodes (3): Snippets, Entry, SnippetsTests

### Community 37 - "View"
Cohesion: 0.11
Nodes (24): .body, PageHeader, .body, Panel, .body, SetupCard, .allSet, .doneCount (+16 more)

### Community 41 - "mac.yml"
Cohesion: 0.22
Nodes (7): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, bundle.sh script

### Community 43 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 44 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 45 - "Pill.swift"
Cohesion: 0.14
Nodes (13): .keySymbol, Tip, .body, KeyCap, .body, PillView, .content, PulsingDot (+5 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 49 - "DictationFormatterTests"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 50 - "DictateTab"
Cohesion: 0.22
Nodes (5): DictateTab, .askBox, .notesShown, .recording, .wordCount

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "publish-text-model.yml"
Cohesion: 0.20
Nodes (8): env, TAG, TRAIN_RUN, name, permissions, actions, contents, eval_gguf.sh script

### Community 53 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 54 - "train.py"
Cohesion: 0.14
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 62 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "cleanup_eval.py"
Cohesion: 0.18
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 67 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 68 - "Phase"
Cohesion: 0.40
Nodes (4): Phase, idle, recording, working

### Community 69 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, LLAMA_TAG, LLM_REPO, MODEL_URL

### Community 70 - "build"
Cohesion: 0.50
Nodes (4): runs-on, timeout-minutes, jobs, build

### Community 71 - "with"
Cohesion: 0.50
Nodes (4): with, key, name, path

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 77 - "XCTestCase"
Cohesion: 0.22
Nodes (3): LiveText, LiveTextTests, FormatterNamesTests

### Community 79 - "Audio.swift"
Cohesion: 0.12
Nodes (7): AudioToolbox, AVFoundation, CoreAudio, Foundation, MicWatcher, Wav, LLMCheck

### Community 82 - "like_eval.py"
Cohesion: 0.27
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "SettingsActivity"
Cohesion: 0.17
Nodes (3): SettingsActivity, Listener, TestActions

### Community 84 - "with"
Cohesion: 0.06
Nodes (42): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+34 more)

### Community 85 - "inputs"
Cohesion: 0.14
Nodes (14): default, description, required, extra_run2, teacher_run, on, push, workflow_dispatch (+6 more)

### Community 86 - "HistoryEntry"
Cohesion: 0.16
Nodes (5): HistoryTools, Item, Stats, HistoryToolsTests, .cal

### Community 87 - "rewrite-train.yml"
Cohesion: 0.17
Nodes (10): concurrency, cancel-in-progress, group, env, TEACHER, name, permissions, actions (+2 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "re"
Cohesion: 0.30
Nodes (5): check(), names(), numbers(), shape(), spelled()

### Community 90 - "History"
Cohesion: 0.23
Nodes (4): History, .stats, .url, .body

### Community 91 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 92 - "rewrite_eval.py"
Cohesion: 0.33
Nodes (5): ask(), cmd_judge(), cmd_run(), main(), read_dictations()

### Community 93 - "PillPanel"
Cohesion: 0.27
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

### Community 94 - "publish"
Cohesion: 0.50
Nodes (4): jobs, publish, runs-on, timeout-minutes

### Community 95 - "extra_run"
Cohesion: 0.50
Nodes (4): default, description, required, extra_run

### Community 96 - "resume_run"
Cohesion: 0.50
Nodes (4): resume_run, default, description, required

### Community 97 - "SettingsTab"
Cohesion: 0.22
Nodes (6): LevelBar, .body, SettingsTab, .body, .textModelStatus, .body

### Community 107 - "AppDelegate.swift"
Cohesion: 0.40
Nodes (3): LoginItem, .isOn, ServiceManagement

### Community 108 - "State"
Cohesion: 0.33
Nodes (5): State, downloading, failed, missing, ready

## Knowledge Gaps
- **161 isolated node(s):** `.entry`, `.cleanMode`, `.hotkey`, `.liveText`, `.micUID` (+156 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 567 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **45 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `Phase`, `View`, `.deliver`, `AppKit`, `Hotkey`, `DictateTab`, `ActiveWindow`, `ModelStore`, `AppDelegate`, `PillPanel`, `PillPanel`, `Recorder`?**
  _High betweenness centrality (0.207) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `DictationScreen` (e.g. with `FlowRow` and `oval()`) actually correct?**
  _`DictationScreen` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.entry`, `.cleanMode`, `.hotkey` to the rest of the system?**
  _161 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.body` be split into smaller, more focused modules?**
  _Cohesion score 0.12121212121212122 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `DictationScreen`, `Mics`, `Recorder.kt`, `MainActivity.kt`, `History`, `Engine`, `Hotkey`, `.refreshTextActions`?**
  _High betweenness centrality (0.177) - this node is a cross-community bridge._
- **Are the 6 inferred relationships involving `Dictator` (e.g. with `Notes for Copilot` and `AppDelegate`) actually correct?**
  _`Dictator` has 6 INFERRED edges - model-reasoned connections that need verification._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.0659536541889483 - nodes in this community are weakly interconnected._