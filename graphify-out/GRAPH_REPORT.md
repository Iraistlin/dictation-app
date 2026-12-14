# Graph Report - dictation-app  (2026-12-14)

## Corpus Check
- 126 files · ~92,885 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 2171 nodes · 4097 edges · 141 communities (96 shown, 45 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 297 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `b52f8f4f`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .fix
- AppSettings
- DictationScreen
- DictationFormatter
- steps
- HistoryEntry
- PillModel
- Ui.kt
- Dictation
- How Zach actually dictates
- What the Mac version can reuse
- MainActivity
- DictationFormatter
- .runMic
- LLM
- Test
- SettingsActivity
- Palette
- steps
- Engine
- with
- ModelStore
- Leftovers
- ScreenshotTest.kt
- Mic
- Recorder
- AppKit
- DictationFormatterTests
- Recorder.kt
- PillModel
- HotkeyChoice
- XCTestCase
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
- RecorderError
- .isRequest
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- Engine
- SetupCard
- NotchPanel
- Dictation for Mac
- Package.swift
- DictationText
- SettingsScreen
- publish
- Type
- on
- cleanup_eval.py
- Inserter
- ActiveWindow
- env
- build
- with
- Side by side: our app vs Wispr Flow vs Eloquent
- build-llm.sh script
- ModelHost
- TextTask
- Snippets
- LockedFlag
- PillPanel
- House UI checklist
- AppDelegate
- Foundation
- like_eval.py
- API
- with
- inputs
- NotchGeometry
- rewrite-train.yml
- gen_rewrites.py
- re
- .write
- String
- json
- resume_run
- with
- build.yml
- jobs
- Permissions
- .render
- publish
- os
- on
- PageHeader
- .swiftlint.yml
- env
- Hotkey
- VisualEffect
- env
- .onDownload
- FlowLayout
- .applicationDidFinishLaunching
- Phase
- OtherCopies
- test_helper.py
- Tone
- Outcome
- .onCreate
- API
- Inserter.swift
- NotchSettings
- Snippets
- Kind
- publish-text-model.yml
- NotchChips
- .entries
- tag
- EngineError
- publish
- extra_run2

## God Nodes (most connected - your core abstractions)
1. `ModelStore` - 38 edges
2. `MainActivity` - 38 edges
3. `DictationScreen` - 38 edges
4. `Dictator` - 37 edges
5. `LLM` - 36 edges
6. `MenuReader` - 35 edges
7. `AppSettings` - 34 edges
8. `Engine` - 31 edges
9. `DictationFormatter` - 31 edges
10. `NotchModel` - 31 edges

## Surprising Connections (you probably didn't know these)
- `Known gaps` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `Notes for Copilot` --references--> `Dictator`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Dictator.swift
- `Layers` --references--> `SettingsTab`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/SettingsTab.swift
- `Layers` --references--> `SetupCard`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/SetupCard.swift
- `Adding things` --references--> `ModelStore`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/ModelStore.swift

## Import Cycles
- None detected.

## Communities (141 total, 45 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.12
Nodes (8): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "AppSettings"
Cohesion: 0.08
Nodes (24): Layers, MainView, .body, SidebarFooter, .body, .dot, .line, AppSettings (+16 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "HistoryEntry"
Cohesion: 0.06
Nodes (17): History, .stats, HistoryEntry, .item, HistoryRow, .body, .meta, .split (+9 more)

### Community 6 - "PillModel"
Cohesion: 0.13
Nodes (13): BatteryLabel, ClosedNotch, .body, .rightEar, NotchRoot, .body, .flare, .radius (+5 more)

### Community 8 - "Ui.kt"
Cohesion: 0.09
Nodes (15): afterTextChanged(), TextWatcher, ButtonKind, FILLED, OUTLINED, TEXT, TONAL, face() (+7 more)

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
Nodes (27): IOKit.ps, BatteryState, .symbol, .body, .body, DictationFormatter, Command, Config (+19 more)

### Community 18 - "LLM"
Cohesion: 0.14
Nodes (7): LLM, .hasModel, .hostName, .isLoaded, .isLoadedNow, .modelURL, .residentBytes

### Community 20 - "Test"
Cohesion: 0.06
Nodes (13): HistoryTools, Item, Stats, CommonWords, NameFixer, Piece, WordLearner, Suggestion (+5 more)

### Community 22 - "Palette"
Cohesion: 0.13
Nodes (9): Palette, RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING (+1 more)

### Community 23 - "steps"
Cohesion: 0.20
Nodes (12): steps, GH_REPO, GH_TOKEN, steps, continue-on-error, env, id, if (+4 more)

### Community 24 - "Engine"
Cohesion: 0.15
Nodes (6): Engine, .hostName, .isLoaded, .isLoadedNow, .residentBytes, Result

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (15): .lastRecordingURL, .url, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL (+7 more)

### Community 27 - "Leftovers"
Cohesion: 0.15
Nodes (5): Leftovers, Item, Scan, Mover, .realBundleURL

### Community 29 - "Mic"
Cohesion: 0.22
Nodes (3): AudioToolbox, Mic, Mics

### Community 30 - "Recorder"
Cohesion: 0.12
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 32 - "DictationFormatterTests"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 33 - "Recorder.kt"
Cohesion: 0.09
Nodes (11): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, Recorder (+3 more)

### Community 34 - "PillModel"
Cohesion: 0.09
Nodes (21): .body, .keySymbol, .body, ClockLabel, .body, .leftEar, .peek, KeyCap (+13 more)

### Community 35 - "HotkeyChoice"
Cohesion: 0.14
Nodes (10): HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode, .label, rightCommand (+2 more)

### Community 36 - "XCTestCase"
Cohesion: 0.22
Nodes (3): LiveText, LiveTextTests, FormatterNamesTests

### Community 38 - "Task"
Cohesion: 0.13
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
Cohesion: 0.23
Nodes (3): FakeModel, .isLoadedNow, ModelHostTests

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 50 - "DictateTab"
Cohesion: 0.15
Nodes (7): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount, Tip

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.08
Nodes (17): MenuItem, MenuReader, .query, Status, loading, noAccess, noMenus, ready (+9 more)

### Community 53 - "NotchModel"
Cohesion: 0.11
Nodes (12): NotchModel, Flash, .showsEars, .showsPeek, Tab, dictation, .icon, .id (+4 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 56 - "SetupCard"
Cohesion: 0.10
Nodes (14): TimeLeft, LevelBar, .body, SettingsTab, .body, .textModelStatus, SetupCard, .allSet (+6 more)

### Community 57 - "NotchPanel"
Cohesion: 0.12
Nodes (5): FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain, .screenFrame

### Community 60 - "DictationText"
Cohesion: 0.17
Nodes (5): AVFoundation, DictationText, ServiceManagement, SwiftUI, XCTest

### Community 61 - "SettingsScreen"
Cohesion: 0.19
Nodes (3): Page, SettingsScreen, TestActions

### Community 62 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 63 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 68 - "ActiveWindow"
Cohesion: 0.19
Nodes (6): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens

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

### Community 74 - "ModelHost"
Cohesion: 0.20
Nodes (5): HostedModel, ModelHost, Entry, .oneAtATime, NSLock

### Community 75 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 77 - "LockedFlag"
Cohesion: 0.20
Nodes (8): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value

### Community 78 - "PillPanel"
Cohesion: 0.15
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

### Community 79 - "House UI checklist"
Cohesion: 0.11
Nodes (13): divider(), FlowRow, hangQuote(), LevelMeter, Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched) (+5 more)

### Community 81 - "Foundation"
Cohesion: 0.15
Nodes (3): CoreAudio, Foundation, LLMCheck

### Community 82 - "like_eval.py"
Cohesion: 0.22
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 84 - "with"
Cohesion: 0.06
Nodes (44): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+36 more)

### Community 85 - "inputs"
Cohesion: 0.14
Nodes (14): default, description, required, extra_run, teacher_run, on, push, workflow_dispatch (+6 more)

### Community 86 - "NotchGeometry"
Cohesion: 0.17
Nodes (3): NotchGeometry, NotchShape, .animatableData

### Community 87 - "rewrite-train.yml"
Cohesion: 0.18
Nodes (10): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, name, permissions (+2 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 91 - "String"
Cohesion: 0.07
Nodes (26): Page, dictate, history, .icon, .id, settings, snippets, words (+18 more)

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

### Community 97 - "Permissions"
Cohesion: 0.22
Nodes (3): Permissions, .micStatus, done

### Community 98 - ".render"
Cohesion: 0.29
Nodes (5): History, Entry, HistoryActivity, dp(), rounded()

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "os"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 102 - "PageHeader"
Cohesion: 0.27
Nodes (7): PageHeader, .body, Panel, Token, .body, .body, .body

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 110 - ".applicationDidFinishLaunching"
Cohesion: 0.22
Nodes (3): LoginItem, .isOn, MicWatcher

### Community 111 - "Phase"
Cohesion: 0.29
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 116 - "test_helper.py"
Cohesion: 0.47
Nodes (3): ask(), prompt(), read_line()

### Community 117 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 122 - "Outcome"
Cohesion: 0.50
Nodes (4): Outcome, copied, pasted, pastedAndCopied

### Community 126 - "API"
Cohesion: 0.15
Nodes (7): API, LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

### Community 131 - "NotchSettings"
Cohesion: 0.23
Nodes (6): MenuBarHider, .isHidden, NotchSettings, .dictationInNotch, .openOnHover, .body

### Community 132 - "Snippets"
Cohesion: 0.35
Nodes (3): Snippets, Entry, SnippetsTests

### Community 133 - "Kind"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 135 - "publish-text-model.yml"
Cohesion: 0.20
Nodes (8): env, TAG, TRAIN_RUN, name, permissions, actions, contents, eval_gguf.sh script

### Community 137 - "NotchChips"
Cohesion: 0.18
Nodes (9): MemoryRow, NotchDictationTab, .body, NotchOptions, NotchSettingsTab, .body, NotchChips, .body (+1 more)

### Community 139 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 140 - "EngineError"
Cohesion: 0.29
Nodes (7): EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed

### Community 145 - "publish"
Cohesion: 0.50
Nodes (4): jobs, publish, runs-on, timeout-minutes

### Community 146 - "extra_run2"
Cohesion: 0.50
Nodes (4): default, description, required, extra_run2

## Knowledge Gaps
- **228 isolated node(s):** `ServiceManagement`, `.micStatus`, `.isOn`, `idle`, `recording` (+223 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 768 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **45 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `AppSettings`, `NotchSettings`, `ActiveWindow`, `Hotkey`, `.applicationDidFinishLaunching`, `PillPanel`, `AppDelegate`, `Phase`, `DictateTab`, `NotchPanel`, `ModelStore`, `Recorder`, `AppKit`?**
  _High betweenness centrality (0.237) - this node is a cross-community bridge._
- **Are the 4 inferred relationships involving `DictationScreen` (e.g. with `oval()` and `Palette`) actually correct?**
  _`DictationScreen` has 4 INFERRED edges - model-reasoned connections that need verification._
- **What connects `ServiceManagement`, `.micStatus`, `.isOn` to the rest of the system?**
  _228 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.fix` be split into smaller, more focused modules?**
  _Cohesion score 0.12121212121212122 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `Recorder.kt`, `DictationScreen`, `.render`, `MainActivity.kt`, `Hotkey`, `TextTask`, `.onDownload`, `Engine`, `.onCreate`?**
  _High betweenness centrality (0.217) - this node is a cross-community bridge._
- **Are the 6 inferred relationships involving `Dictator` (e.g. with `Notes for Copilot` and `AppDelegate`) actually correct?**
  _`Dictator` has 6 INFERRED edges - model-reasoned connections that need verification._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.082010582010582 - nodes in this community are weakly interconnected._