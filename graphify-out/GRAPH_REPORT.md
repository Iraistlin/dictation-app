# Graph Report - dictation-app  (2026-12-13)

## Corpus Check
- 117 files · ~85,072 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 1982 nodes · 3677 edges · 135 communities (98 shown, 37 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 244 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `c583c0f8`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .fix
- AppSettings
- DictationScreen
- DictationFormatter
- steps
- Stats
- SettingsScreen.kt
- Ui.kt
- Dictation
- How Zach actually dictates
- What the Mac version can reuse
- MainActivity
- DictationFormatter
- Mics
- LLM
- Type
- Test
- SettingsActivity
- Task
- steps
- Engine
- with
- ModelStore
- Leftovers
- ScreenshotTest.kt
- AppDelegate
- Recorder
- Inserter
- Mode
- Recorder.kt
- HistoryEntry
- HotkeyChoice
- DictationText
- Audio.swift
- .runMic
- View
- graph.yml
- mac.yml
- .missingNumbers
- dictllm.c
- FakeModel
- Dictator
- rewrite-retry-eval.yml
- publish-text-model.yml
- PageHeader
- .isRequest
- DictateTab
- gen_data.py
- PillModel
- .shootPill
- train.py
- Engine
- SettingsTab
- RecorderError
- Dictation for Mac
- Package.swift
- SwiftUI
- Palette
- publish
- on
- cleanup_eval.py
- PillPanel
- Kind
- env
- build
- with
- Side by side: our app vs Wispr Flow vs Eloquent
- build-llm.sh script
- LockedFlag
- TextTask
- HistoryTab
- SidebarFooter
- ModelHost
- House UI checklist
- Pill.swift
- Foundation
- like_eval.py
- Hotkey
- steps
- inputs
- FlowLayout
- rewrite-train.yml
- gen_rewrites.py
- re
- String
- .applicationDidFinishLaunching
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
- model
- .swiftlint.yml
- env
- with
- VisualEffect
- env
- DS
- test_helper.py
- ButtonKind
- teacher
- Page
- SetupCard
- baselines
- AppKit
- .deliver
- CleanupGuardTests
- LLMError
- Phase
- teacher_run
- HistoryTools.kt
- .write
- .tail
- Rejection

## God Nodes (most connected - your core abstractions)
1. `DictationScreen` - 38 edges
2. `MainActivity` - 38 edges
3. `ModelStore` - 38 edges
4. `Dictator` - 35 edges
5. `LLM` - 35 edges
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

## Communities (135 total, 37 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.09
Nodes (9): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests (+1 more)

### Community 1 - "AppSettings"
Cohesion: 0.12
Nodes (16): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .playSounds, .restoreClipboard, .setupDone (+8 more)

### Community 2 - "DictationScreen"
Cohesion: 0.10
Nodes (7): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "Stats"
Cohesion: 0.15
Nodes (6): .item, HistoryTools, Item, Stats, HistoryToolsTests, .cal

### Community 6 - "SettingsScreen.kt"
Cohesion: 0.12
Nodes (3): Page, SettingsScreen, TestActions

### Community 8 - "Ui.kt"
Cohesion: 0.08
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
Cohesion: 0.06
Nodes (31): .line, DictationFormatter, Command, Config, Kind, dash, join, mark (+23 more)

### Community 17 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 18 - "LLM"
Cohesion: 0.10
Nodes (8): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, .modelURL, .residentBytes

### Community 19 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 20 - "Test"
Cohesion: 0.06
Nodes (12): Snippets, Entry, CommonWords, NameFixer, Piece, WordLearner, Suggestion, CleanupGuardTest (+4 more)

### Community 21 - "SettingsActivity"
Cohesion: 0.15
Nodes (3): SettingsActivity, Listener, matchSystemBars()

### Community 22 - "Task"
Cohesion: 0.14
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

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
Cohesion: 0.09
Nodes (15): .lastRecordingURL, .url, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL (+7 more)

### Community 27 - "Leftovers"
Cohesion: 0.16
Nodes (5): Leftovers, Item, Scan, Mover, .realBundleURL

### Community 30 - "Recorder"
Cohesion: 0.12
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "Inserter"
Cohesion: 0.16
Nodes (7): ApplicationServices, Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 32 - "Mode"
Cohesion: 0.33
Nodes (6): Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING

### Community 33 - "Recorder.kt"
Cohesion: 0.11
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "HistoryEntry"
Cohesion: 0.16
Nodes (4): History, .stats, HistoryEntry, .filtered

### Community 35 - "HotkeyChoice"
Cohesion: 0.14
Nodes (10): HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode, .label, rightCommand (+2 more)

### Community 37 - "Audio.swift"
Cohesion: 0.20
Nodes (3): AudioToolbox, Mic, Mics

### Community 39 - "View"
Cohesion: 0.16
Nodes (5): AdaptiveLabelStyle, HoverGrow, View, StatsRow, .body

### Community 40 - "graph.yml"
Cohesion: 0.08
Nodes (24): concurrency, cancel-in-progress, group, GH_TOKEN, jobs, map, runs-on, steps (+16 more)

### Community 41 - "mac.yml"
Cohesion: 0.22
Nodes (7): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, bundle.sh script

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "FakeModel"
Cohesion: 0.23
Nodes (3): FakeModel, .isLoadedNow, ModelHostTests

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 47 - "publish-text-model.yml"
Cohesion: 0.06
Nodes (33): env, GH_TOKEN, TAG, TRAIN_RUN, tag, train_run, jobs, publish (+25 more)

### Community 48 - "PageHeader"
Cohesion: 0.24
Nodes (8): One component system, every state, PageHeader, .body, Panel, Token, .body, .body, .body

### Community 50 - "DictateTab"
Cohesion: 0.19
Nodes (6): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "PillModel"
Cohesion: 0.12
Nodes (10): .keySymbol, PillModel, Phase, hidden, listening, message, working, PillView (+2 more)

### Community 53 - ".shootPill"
Cohesion: 0.21
Nodes (6): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "Engine"
Cohesion: 0.15
Nodes (3): Download, Engine, Result

### Community 56 - "SettingsTab"
Cohesion: 0.19
Nodes (6): TimeLeft, LevelBar, .body, SettingsTab, .textModelStatus, .modelDetail

### Community 57 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 60 - "SwiftUI"
Cohesion: 0.29
Nodes (4): AVFoundation, Combine, ServiceManagement, SwiftUI

### Community 61 - "Palette"
Cohesion: 0.13
Nodes (5): divider(), LevelMeter, Palette, RecordButton, Spring

### Community 62 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 67 - "PillPanel"
Cohesion: 0.28
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

### Community 68 - "Kind"
Cohesion: 0.23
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
Cohesion: 0.22
Nodes (7): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag

### Community 75 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 76 - "HistoryTab"
Cohesion: 0.18
Nodes (6): HistoryRow, .body, .meta, .split, HistoryTab, .groups

### Community 77 - "SidebarFooter"
Cohesion: 0.22
Nodes (7): Layers, .body, SidebarFooter, .body, .dot, SnippetsTab, WordsTab

### Community 78 - "ModelHost"
Cohesion: 0.20
Nodes (4): HostedModel, ModelHost, Entry, NSLock

### Community 79 - "House UI checklist"
Cohesion: 0.20
Nodes (9): FlowRow, hangQuote(), Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched), The rules, HangingQuote (+1 more)

### Community 80 - "Pill.swift"
Cohesion: 0.22
Nodes (10): .body, Tip, .body, KeyCap, .body, .content, PulsingDot, .body (+2 more)

### Community 81 - "Foundation"
Cohesion: 0.17
Nodes (3): CoreAudio, Foundation, LLMCheck

### Community 82 - "like_eval.py"
Cohesion: 0.22
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 84 - "steps"
Cohesion: 0.27
Nodes (11): steps, RESUME, continue-on-error, env, if, name, run, timeout-minutes (+3 more)

### Community 85 - "inputs"
Cohesion: 0.14
Nodes (14): default, description, required, default, description, required, extra_run, extra_run2 (+6 more)

### Community 87 - "rewrite-train.yml"
Cohesion: 0.12
Nodes (16): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, jobs, train (+8 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 91 - ".applicationDidFinishLaunching"
Cohesion: 0.24
Nodes (3): LoginItem, .isOn, MicWatcher

### Community 92 - "json"
Cohesion: 0.29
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
Cohesion: 0.19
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

### Community 102 - "model"
Cohesion: 0.25
Nodes (9): strategy, model, shard, name, quant, repo, fail-fast, matrix (+1 more)

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - "with"
Cohesion: 0.22
Nodes (9): with, github-token, key, merge-multiple, name, path, pattern, retention-days (+1 more)

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 109 - "test_helper.py"
Cohesion: 0.47
Nodes (3): ask(), prompt(), read_line()

### Community 110 - "ButtonKind"
Cohesion: 0.40
Nodes (5): ButtonKind, FILLED, OUTLINED, TEXT, TONAL

### Community 111 - "teacher"
Cohesion: 0.40
Nodes (5): teacher, if, name, runs-on, timeout-minutes

### Community 113 - "Page"
Cohesion: 0.20
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

### Community 116 - "SetupCard"
Cohesion: 0.24
Nodes (6): SetupCard, .allSet, .doneCount, .downloadFraction, StepRow, .body

### Community 117 - "baselines"
Cohesion: 0.50
Nodes (4): name, runs-on, timeout-minutes, baselines

### Community 126 - "LLMError"
Cohesion: 0.33
Nodes (6): LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

### Community 127 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 130 - "teacher_run"
Cohesion: 0.50
Nodes (4): teacher_run, default, description, required

### Community 131 - "HistoryTools.kt"
Cohesion: 0.21
Nodes (3): HistoryTools, Item, Stats

### Community 137 - "Rejection"
Cohesion: 0.33
Nodes (6): Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

## Knowledge Gaps
- **195 isolated node(s):** `NORMAL`, `LIVE`, `WARN`, `GOOD`, `PHONE` (+190 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 709 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **37 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `MainActivity` connect `MainActivity` to `Recorder.kt`, `DictationScreen`, `.render`, `MainActivity.kt`, `TextTask`, `Mics`, `Hotkey`, `SettingsActivity`, `Engine`?**
  _High betweenness centrality (0.175) - this node is a cross-community bridge._
- **Are the 4 inferred relationships involving `DictationScreen` (e.g. with `oval()` and `Palette`) actually correct?**
  _`DictationScreen` has 4 INFERRED edges - model-reasoned connections that need verification._
- **What connects `NORMAL`, `LIVE`, `WARN` to the rest of the system?**
  _195 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.fix` be split into smaller, more focused modules?**
  _Cohesion score 0.08879492600422834 - nodes in this community are weakly interconnected._
- **Why does `Dictator` connect `Dictator` to `ModelStore`, `PillPanel`, `SidebarFooter`, `DictateTab`, `Hotkey`, `PillModel`, `.shootPill`, `AppKit`, `.deliver`, `.applicationDidFinishLaunching`, `AppDelegate`, `Recorder`, `Phase`?**
  _High betweenness centrality (0.170) - this node is a cross-community bridge._
- **Are the 6 inferred relationships involving `Dictator` (e.g. with `Notes for Copilot` and `AppDelegate`) actually correct?**
  _`Dictator` has 6 INFERRED edges - model-reasoned connections that need verification._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.11695906432748537 - nodes in this community are weakly interconnected._