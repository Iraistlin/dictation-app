# Graph Report - wt-main  (2026-12-13)

## Corpus Check
- 117 files · ~85,830 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 28 file(s) not represented in the graph (top: .xml 18, (none) 6, .keystore 1)

## Summary
- 1984 nodes · 3689 edges · 133 communities (94 shown, 39 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 244 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `91714c51`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .fix
- AppSettings
- DictationScreen
- DictationFormatter
- steps
- Stats
- SettingsScreen
- Ui.kt
- Dictation
- How Zach actually dictates
- What the Mac version can reuse
- MainActivity
- DictationFormatter
- AppDelegate
- LLM
- Mics
- Test
- SettingsActivity
- .onCreate
- steps
- Engine
- with
- ModelStore
- Leftovers
- ScreenshotTest.kt
- .runMic
- Recorder
- Inserter
- DictationFormatterTests
- Recorder.kt
- HistoryEntry
- HotkeyChoice
- XCTestCase
- Mic
- Task
- View
- graph.yml
- mac.yml
- .missingNumbers
- dictllm.c
- FakeModel
- Dictator
- rewrite-retry-eval.yml
- steps
- PageHeader
- .isRequest
- DictateTab
- gen_data.py
- HistoryTools.kt
- .shootPill
- train.py
- Download.kt
- SettingsTab
- Hotkey
- Dictation for Mac
- Package.swift
- Snippets
- Palette
- publish
- on
- cleanup_eval.py
- API
- Kind
- env
- build
- with
- Side by side: our app vs Wispr Flow vs Eloquent
- build-llm.sh script
- LockedFlag
- TextTask
- HistoryTab
- RecorderError
- ModelHost
- House UI checklist
- TextTask
- Foundation
- like_eval.py
- publish-text-model.yml
- with
- inputs
- FlowLayout
- rewrite-train.yml
- gen_rewrites.py
- re
- SetupCard
- .entries
- json
- resume_run
- with
- build.yml
- jobs
- .body
- .render
- publish
- os
- on
- tag
- .swiftlint.yml
- env
- State
- VisualEffect
- env
- TextTasksTest
- PillPanel
- .applicationDidFinishLaunching
- test_helper.py
- Audio.swift
- SidebarFooter
- OtherCopies
- Tone
- ButtonKind
- Phase
- LLMError
- publish
- extra_run2
- Phase
- Snippets

## God Nodes (most connected - your core abstractions)
1. `ModelStore` - 38 edges
2. `MainActivity` - 38 edges
3. `DictationScreen` - 38 edges
4. `LLM` - 36 edges
5. `Dictator` - 35 edges
6. `AppSettings` - 32 edges
7. `Engine` - 31 edges
8. `DictationFormatter` - 31 edges
9. `Recorder` - 29 edges
10. `DictationFormatter` - 27 edges

## Surprising Connections (you probably didn't know these)
- `Known gaps` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `Notes for Copilot` --references--> `Dictator`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Dictator.swift
- `Adding things` --references--> `Task`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/LLM.swift
- `Layers` --references--> `DictateTab`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/DictateTab.swift
- `Layers` --references--> `HistoryTab`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/HistoryTab.swift

## Import Cycles
- None detected.

## Communities (133 total, 39 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.12
Nodes (8): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "AppSettings"
Cohesion: 0.13
Nodes (14): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .playSounds, .restoreClipboard, .setupDone (+6 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "Stats"
Cohesion: 0.14
Nodes (6): .item, HistoryTools, Item, Stats, HistoryToolsTests, .cal

### Community 8 - "Ui.kt"
Cohesion: 0.07
Nodes (6): afterTextChanged(), TextWatcher, face(), iconButton(), oval(), pressGrow()

### Community 9 - "Dictation"
Cohesion: 0.29
Nodes (6): Builds, Dictation, How a dictation flows, Measured, Memory and disk, Where things are

### Community 11 - "How Zach actually dictates"
Cohesion: 0.22
Nodes (6): graphify, UI, How a UI change gets made, How Zach actually dictates, Mac (MacBook M3, 8 GB), Phone (Galaxy S26 Ultra, often with Galaxy Buds)

### Community 12 - "What the Mac version can reuse"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 16 - "DictationFormatter"
Cohesion: 0.08
Nodes (25): DictationFormatter, Command, Config, Kind, dash, join, mark, newline (+17 more)

### Community 18 - "LLM"
Cohesion: 0.13
Nodes (7): LLM, .hasModel, .hostName, .isLoaded, .isLoadedNow, .modelURL, .residentBytes

### Community 19 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 20 - "Test"
Cohesion: 0.05
Nodes (17): CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL, EMPTY, CommonWords (+9 more)

### Community 21 - "SettingsActivity"
Cohesion: 0.15
Nodes (3): SettingsActivity, Listener, TestActions

### Community 23 - "steps"
Cohesion: 0.20
Nodes (12): steps, GH_REPO, GH_TOKEN, steps, continue-on-error, env, id, if (+4 more)

### Community 24 - "Engine"
Cohesion: 0.08
Nodes (14): Engine, API, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing (+6 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.11
Nodes (9): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+1 more)

### Community 27 - "Leftovers"
Cohesion: 0.17
Nodes (5): Leftovers, Item, Scan, Mover, .realBundleURL

### Community 30 - "Recorder"
Cohesion: 0.12
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "Inserter"
Cohesion: 0.16
Nodes (7): ApplicationServices, Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 32 - "DictationFormatterTests"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 33 - "Recorder.kt"
Cohesion: 0.10
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "HistoryEntry"
Cohesion: 0.15
Nodes (6): History, .stats, .url, HistoryEntry, .body, .filtered

### Community 35 - "HotkeyChoice"
Cohesion: 0.06
Nodes (28): Page, dictate, history, .icon, .id, settings, snippets, words (+20 more)

### Community 36 - "XCTestCase"
Cohesion: 0.18
Nodes (3): LiveTextTests, FormatterNamesTests, XCTest

### Community 38 - "Task"
Cohesion: 0.14
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 39 - "View"
Cohesion: 0.16
Nodes (5): AdaptiveLabelStyle, HoverGrow, View, StatsRow, .body

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 41 - "mac.yml"
Cohesion: 0.22
Nodes (7): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, bundle.sh script

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "FakeModel"
Cohesion: 0.24
Nodes (3): FakeModel, .isLoadedNow, ModelHostTests

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "PageHeader"
Cohesion: 0.24
Nodes (8): PageHeader, .body, Panel, .body, Token, .body, .body, .body

### Community 50 - "DictateTab"
Cohesion: 0.17
Nodes (7): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount, Tip

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "HistoryTools.kt"
Cohesion: 0.21
Nodes (3): HistoryTools, Item, Stats

### Community 53 - ".shootPill"
Cohesion: 0.16
Nodes (6): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "Download.kt"
Cohesion: 0.22
Nodes (3): Download, Engine, Result

### Community 56 - "SettingsTab"
Cohesion: 0.20
Nodes (6): TimeLeft, LevelBar, .body, SettingsTab, .textModelStatus, .modelDetail

### Community 60 - "Snippets"
Cohesion: 0.19
Nodes (6): AppKit, AVFoundation, Combine, DictationText, ServiceManagement, SwiftUI

### Community 61 - "Palette"
Cohesion: 0.10
Nodes (11): divider(), LevelMeter, Palette, RecordButton, Mode, DISABLED, IDLE, LISTENING (+3 more)

### Community 62 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 68 - "Kind"
Cohesion: 0.21
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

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

### Community 74 - "LockedFlag"
Cohesion: 0.20
Nodes (8): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value

### Community 75 - "TextTask"
Cohesion: 0.07
Nodes (15): TextModel, Failed, RewriteCheck, TextTask, CASUAL, CLEANUP, FORMAL, FRIENDLY (+7 more)

### Community 76 - "HistoryTab"
Cohesion: 0.18
Nodes (6): HistoryRow, .body, .meta, .split, HistoryTab, .groups

### Community 77 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 78 - "ModelHost"
Cohesion: 0.21
Nodes (4): HostedModel, ModelHost, Entry, NSLock

### Community 79 - "House UI checklist"
Cohesion: 0.10
Nodes (19): FlowRow, hangQuote(), Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE (+11 more)

### Community 80 - "TextTask"
Cohesion: 0.11
Nodes (14): One component system, every state, .keySymbol, .body, KeyCap, .body, PillModel, PillView, .content (+6 more)

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "publish-text-model.yml"
Cohesion: 0.20
Nodes (8): env, TAG, TRAIN_RUN, name, permissions, actions, contents, eval_gguf.sh script

### Community 84 - "with"
Cohesion: 0.06
Nodes (44): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+36 more)

### Community 85 - "inputs"
Cohesion: 0.14
Nodes (14): default, description, required, extra_run, teacher_run, on, push, workflow_dispatch (+6 more)

### Community 87 - "rewrite-train.yml"
Cohesion: 0.18
Nodes (10): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, name, permissions (+2 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 90 - "SetupCard"
Cohesion: 0.24
Nodes (6): SetupCard, .allSet, .doneCount, .downloadFraction, StepRow, .body

### Community 92 - "json"
Cohesion: 0.26
Nodes (8): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request()

### Community 93 - "resume_run"
Cohesion: 0.50
Nodes (4): resume_run, default, description, required

### Community 94 - "with"
Cohesion: 0.25
Nodes (8): with, distribution, gradle-version, if-no-files-found, java-version, key, name, path

### Community 95 - "build.yml"
Cohesion: 0.29
Nodes (5): concurrency, cancel-in-progress, group, name, build-android.sh script

### Community 96 - "jobs"
Cohesion: 0.29
Nodes (7): runs-on, timeout-minutes, jobs, build, text-helper, runs-on, timeout-minutes

### Community 97 - ".body"
Cohesion: 0.16
Nodes (4): Permissions, .micStatus, .body, .body

### Community 98 - ".render"
Cohesion: 0.20
Nodes (9): History, Entry, HistoryActivity, dp(), label(), pill(), rounded(), style() (+1 more)

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "os"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 102 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - "State"
Cohesion: 0.33
Nodes (5): State, downloading, failed, missing, ready

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 109 - "PillPanel"
Cohesion: 0.28
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

### Community 111 - ".applicationDidFinishLaunching"
Cohesion: 0.24
Nodes (3): LoginItem, .isOn, MicWatcher

### Community 112 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 113 - "Audio.swift"
Cohesion: 0.33
Nodes (3): AudioToolbox, CoreAudio, Wav

### Community 116 - "SidebarFooter"
Cohesion: 0.20
Nodes (8): Layers, .body, SidebarFooter, .body, .dot, .line, SnippetsTab, WordsTab

### Community 120 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 122 - "ButtonKind"
Cohesion: 0.40
Nodes (5): ButtonKind, FILLED, OUTLINED, TEXT, TONAL

### Community 125 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 126 - "LLMError"
Cohesion: 0.33
Nodes (6): LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

### Community 127 - "publish"
Cohesion: 0.50
Nodes (4): jobs, publish, runs-on, timeout-minutes

### Community 130 - "extra_run2"
Cohesion: 0.50
Nodes (4): default, description, required, extra_run2

### Community 131 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, hidden, listening, message, working

## Knowledge Gaps
- **195 isolated node(s):** `ServiceManagement`, `.micStatus`, `.isOn`, `idle`, `recording` (+190 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 706 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **39 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `PillPanel`, `.deliver`, `.applicationDidFinishLaunching`, `TextTask`, `AppDelegate`, `DictateTab`, `SidebarFooter`, `.shootPill`, `Engine`, `Hotkey`, `ModelStore`, `Snippets`, `Phase`, `Recorder`?**
  _High betweenness centrality (0.225) - this node is a cross-community bridge._
- **Are the 4 inferred relationships involving `DictationScreen` (e.g. with `oval()` and `Palette`) actually correct?**
  _`DictationScreen` has 4 INFERRED edges - model-reasoned connections that need verification._
- **What connects `ServiceManagement`, `.micStatus`, `.isOn` to the rest of the system?**
  _195 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.fix` be split into smaller, more focused modules?**
  _Cohesion score 0.12121212121212122 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `Recorder.kt`, `DictationScreen`, `.render`, `MainActivity.kt`, `TextTask`, `Mics`, `.onCreate`, `Download.kt`, `Hotkey`?**
  _High betweenness centrality (0.219) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `LLM` (e.g. with `LockedFlag` and `.run()`) actually correct?**
  _`LLM` has 2 INFERRED edges - model-reasoned connections that need verification._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.13333333333333333 - nodes in this community are weakly interconnected._