# Graph Report - dictation-app  (2026-12-13)

## Corpus Check
- 116 files · ~83,968 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 1916 nodes · 3549 edges · 130 communities (93 shown, 37 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 227 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `8ffd95cd`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .fix
- AppSettings
- DictationScreen
- DictationFormatter
- steps
- SettingsScreen.kt
- Mics
- MainActivity.kt
- Ui.kt
- Dictation
- MainView.swift
- What the Mac version can reuse
- ScreenshotTest.kt
- DictationFormatter
- Dictator
- Mics
- Mics
- Test
- Palette
- FlowLayout
- steps
- Engine
- Palette
- ModelStore
- AppDelegate
- View
- API
- Recorder
- Inserter
- RecordButton
- Recorder.kt
- .runMic
- HotkeyChoice
- DictationText
- Mic
- .runMic
- TextModel
- RecorderError
- MainView.swift
- Hotkey
- Engine
- FakeModel
- PageHeader
- Permissions
- steps
- View
- View
- .flashCopied
- SidebarFooter
- EngineError
- Recorder.kt
- VisualEffect
- Tone
- CleanupGuard
- RecorderError
- Dictation for Mac
- Package.swift
- Snippets
- TextWatcher
- History
- on
- cleanup_eval.py
- .record
- DictationFormatterTests
- env
- build
- with
- Side by side: our app vs Wispr Flow vs Eloquent
- build-llm.sh script
- .missingNumbers
- TextTask
- DictationText
- RewriteCheck
- ModelHost
- Foundation
- .runMic
- like_eval.py
- SettingsActivity
- with
- inputs
- HistoryEntry
- rewrite-train.yml
- gen_rewrites.py
- re
- Snippets
- TextTasksTest
- rewrite_eval.py
- PillPanel
- AppKit
- publish-text-model.yml
- Audio.swift
- How Zach actually dictates
- tag
- DS
- Bool
- State
- ButtonKind
- Listener
- .deliver
- AppKit
- publish
- extra_run
- Phase
- publish-text-model.yml
- Outcome
- test_helper.py
- Outcome
- SetupCard
- tag
- Leftovers
- Mover
- CleanupGuardTests
- HistoryTools.kt
- API
- Phase
- publish
- House UI checklist
- extra_run2
- .write

## God Nodes (most connected - your core abstractions)
1. `DictationScreen` - 38 edges
2. `MainActivity` - 38 edges
3. `ModelStore` - 38 edges
4. `LLM` - 35 edges
5. `Dictator` - 35 edges
6. `AppSettings` - 32 edges
7. `DictationFormatter` - 31 edges
8. `Engine` - 30 edges
9. `Recorder` - 29 edges
10. `DictationFormatter` - 28 edges

## Surprising Connections (you probably didn't know these)
- `Known gaps` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `House UI checklist` --references--> `Palette`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `Type`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `pill()`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (130 total, 37 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.06
Nodes (13): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, DictationFormatterTests (+5 more)

### Community 1 - "AppSettings"
Cohesion: 0.12
Nodes (16): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .playSounds, .restoreClipboard, .setupDone (+8 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "SettingsScreen.kt"
Cohesion: 0.14
Nodes (6): .item, HistoryTools, Item, Stats, HistoryToolsTests, .cal

### Community 6 - "Mics"
Cohesion: 0.07
Nodes (12): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, SettingsActivity (+4 more)

### Community 7 - "MainActivity.kt"
Cohesion: 0.09
Nodes (4): History, Entry, Snippets, Entry

### Community 8 - "Ui.kt"
Cohesion: 0.11
Nodes (13): ButtonKind, FILLED, OUTLINED, TEXT, TONAL, face(), iconButton(), label() (+5 more)

### Community 9 - "Dictation"
Cohesion: 0.29
Nodes (6): Builds, Dictation, How a dictation flows, Measured, Memory and disk, Where things are

### Community 12 - "What the Mac version can reuse"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 16 - "DictationFormatter"
Cohesion: 0.10
Nodes (22): DictationFormatter, Command, Config, Kind, dash, join, mark, newline (+14 more)

### Community 17 - "Dictator"
Cohesion: 0.28
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

### Community 18 - "Mics"
Cohesion: 0.13
Nodes (7): LLM, .hasModel, .hostName, .isLoaded, .isLoadedNow, .modelURL, .residentBytes

### Community 19 - "Mics"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 20 - "Test"
Cohesion: 0.07
Nodes (10): CommonWords, NameFixer, Piece, WordLearner, Suggestion, CleanupGuardTest, HistoryToolsTest, NameFixerTest (+2 more)

### Community 22 - "FlowLayout"
Cohesion: 0.14
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 23 - "steps"
Cohesion: 0.20
Nodes (12): steps, GH_REPO, GH_TOKEN, steps, continue-on-error, env, id, if (+4 more)

### Community 24 - "Engine"
Cohesion: 0.15
Nodes (6): Engine, .hostName, .isLoaded, .isLoadedNow, .residentBytes, Result

### Community 25 - "Palette"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (15): .lastRecordingURL, MainView, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL (+7 more)

### Community 29 - "API"
Cohesion: 0.09
Nodes (4): SidebarFooter, .body, .dot, .line

### Community 30 - "Recorder"
Cohesion: 0.12
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "Inserter"
Cohesion: 0.20
Nodes (3): ApplicationServices, Inserter, .hasAccessibility

### Community 32 - "RecordButton"
Cohesion: 0.16
Nodes (8): RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING, Spring

### Community 33 - "Recorder.kt"
Cohesion: 0.10
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - ".runMic"
Cohesion: 0.15
Nodes (6): History, .stats, .url, HistoryEntry, .body, .filtered

### Community 35 - "HotkeyChoice"
Cohesion: 0.14
Nodes (10): HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode, .label, rightCommand (+2 more)

### Community 36 - "DictationText"
Cohesion: 0.20
Nodes (5): AVFoundation, CoreAudio, DictationText, SwiftUI, XCTest

### Community 37 - "Mic"
Cohesion: 0.20
Nodes (3): AudioToolbox, Mic, Mics

### Community 40 - "RecorderError"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 41 - "MainView.swift"
Cohesion: 0.22
Nodes (7): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, bundle.sh script

### Community 43 - "Engine"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "FakeModel"
Cohesion: 0.21
Nodes (3): FakeModel, .isLoadedNow, ModelHostTests

### Community 46 - "Permissions"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "View"
Cohesion: 0.10
Nodes (21): Layers, PageHeader, .body, Panel, Token, .body, Tip, .body (+13 more)

### Community 50 - ".flashCopied"
Cohesion: 0.19
Nodes (6): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount

### Community 51 - "SidebarFooter"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "EngineError"
Cohesion: 0.11
Nodes (13): .body, PillModel, PillView, .body, .content, .separator, PulsingDot, .body (+5 more)

### Community 53 - "Recorder.kt"
Cohesion: 0.17
Nodes (6): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens

### Community 54 - "VisualEffect"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "Tone"
Cohesion: 0.13
Nodes (3): Download, Engine, Result

### Community 56 - "CleanupGuard"
Cohesion: 0.22
Nodes (7): CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL, EMPTY

### Community 57 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 60 - "Snippets"
Cohesion: 0.31
Nodes (3): Snippets, Entry, SnippetsTests

### Community 62 - "History"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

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

### Community 74 - ".missingNumbers"
Cohesion: 0.15
Nodes (9): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value (+1 more)

### Community 75 - "TextTask"
Cohesion: 0.15
Nodes (11): TextTask, CASUAL, CLEANUP, FORMAL, FRIENDLY, INSTRUCT, KEYPOINTS, LONG (+3 more)

### Community 76 - "DictationText"
Cohesion: 0.18
Nodes (6): HistoryRow, .body, .meta, .split, HistoryTab, .groups

### Community 78 - "ModelHost"
Cohesion: 0.25
Nodes (3): HostedModel, ModelHost, Entry

### Community 82 - "like_eval.py"
Cohesion: 0.22
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 84 - "with"
Cohesion: 0.06
Nodes (44): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+36 more)

### Community 85 - "inputs"
Cohesion: 0.14
Nodes (14): default, description, required, extra_run, teacher_run, on, push, workflow_dispatch (+6 more)

### Community 86 - "HistoryEntry"
Cohesion: 0.33
Nodes (6): Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 87 - "rewrite-train.yml"
Cohesion: 0.18
Nodes (10): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, name, permissions (+2 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 90 - "Snippets"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 92 - "rewrite_eval.py"
Cohesion: 0.29
Nodes (8): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request()

### Community 93 - "PillPanel"
Cohesion: 0.50
Nodes (4): resume_run, default, description, required

### Community 94 - "AppKit"
Cohesion: 0.25
Nodes (8): with, distribution, gradle-version, if-no-files-found, java-version, key, name, path

### Community 95 - "publish-text-model.yml"
Cohesion: 0.29
Nodes (5): concurrency, cancel-in-progress, group, name, build-android.sh script

### Community 96 - "Audio.swift"
Cohesion: 0.29
Nodes (7): runs-on, timeout-minutes, jobs, build, text-helper, runs-on, timeout-minutes

### Community 97 - "How Zach actually dictates"
Cohesion: 0.15
Nodes (6): LoginItem, .isOn, Permissions, .micStatus, .body, .body

### Community 98 - "tag"
Cohesion: 0.40
Nodes (3): HistoryActivity, dp(), rounded()

### Community 99 - "DS"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "Bool"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

### Community 101 - "State"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 102 - "ButtonKind"
Cohesion: 0.20
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

### Community 103 - "Listener"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - ".deliver"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - "AppKit"
Cohesion: 0.25
Nodes (3): AppKit, Combine, ServiceManagement

### Community 106 - "publish"
Cohesion: 0.29
Nodes (7): EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed

### Community 107 - "extra_run"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "Phase"
Cohesion: 0.22
Nodes (6): .keySymbol, Phase, hidden, listening, message, working

### Community 109 - "publish-text-model.yml"
Cohesion: 0.20
Nodes (8): env, TAG, TRAIN_RUN, name, permissions, actions, contents, eval_gguf.sh script

### Community 110 - "Outcome"
Cohesion: 0.25
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 113 - "test_helper.py"
Cohesion: 0.47
Nodes (3): ask(), prompt(), read_line()

### Community 115 - "Outcome"
Cohesion: 0.50
Nodes (4): Outcome, copied, pasted, pastedAndCopied

### Community 116 - "SetupCard"
Cohesion: 0.22
Nodes (7): SetupCard, .allSet, .doneCount, .downloadFraction, .modelDetail, StepRow, .body

### Community 117 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 125 - "HistoryTools.kt"
Cohesion: 0.21
Nodes (3): HistoryTools, Item, Stats

### Community 126 - "API"
Cohesion: 0.15
Nodes (7): API, LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

### Community 127 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 130 - "publish"
Cohesion: 0.50
Nodes (4): jobs, publish, runs-on, timeout-minutes

### Community 131 - "House UI checklist"
Cohesion: 0.14
Nodes (10): divider(), FlowRow, hangQuote(), LevelMeter, Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched) (+2 more)

### Community 132 - "extra_run2"
Cohesion: 0.50
Nodes (4): default, description, required, extra_run2

## Knowledge Gaps
- **200 isolated node(s):** `NORMAL`, `LIVE`, `WARN`, `GOOD`, `DISPLAY` (+195 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 690 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **37 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `PageHeader` to `AppKit`, `.deliver`, `Dictator`, `.flashCopied`, `SettingsActivity`, `EngineError`, `Recorder.kt`, `Engine`, `ModelStore`, `AppDelegate`, `API`, `Recorder`, `Phase`?**
  _High betweenness centrality (0.162) - this node is a cross-community bridge._
- **Are the 4 inferred relationships involving `DictationScreen` (e.g. with `oval()` and `Palette`) actually correct?**
  _`DictationScreen` has 4 INFERRED edges - model-reasoned connections that need verification._
- **What connects `NORMAL`, `LIVE`, `WARN` to the rest of the system?**
  _200 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.fix` be split into smaller, more focused modules?**
  _Cohesion score 0.06428988895382817 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `ScreenshotTest.kt` to `Recorder.kt`, `DictationScreen`, `TextModel`, `MainActivity.kt`, `SettingsActivity`, `Palette`?**
  _High betweenness centrality (0.122) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `LLM` (e.g. with `LockedFlag` and `.run()`) actually correct?**
  _`LLM` has 2 INFERRED edges - model-reasoned connections that need verification._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.11695906432748537 - nodes in this community are weakly interconnected._