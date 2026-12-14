# Graph Report - dictation-app  (2026-12-14)

## Corpus Check
- 136 files · ~107,115 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 2622 nodes · 5073 edges · 151 communities (110 shown, 41 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 376 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `88d0fdbb`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .fix
- AppSettings
- DictationScreen
- DictationFormatter
- steps
- HistoryEntry
- ClosedNotch
- Ui.kt
- Dictation
- How Zach actually dictates
- What the Mac version can reuse
- MainActivity
- DictationFormatter
- ModelHost
- LLM
- Test
- NowPlaying
- Tab
- steps
- Engine
- with
- ModelStore
- Leftovers
- ScreenshotTest.kt
- Mic
- Recorder
- String
- SetupCard
- Recorder.kt
- PillModel
- HotkeyChoice
- NotchSettings
- ToolsTab.swift
- Task
- FlowLayout
- graph.yml
- mac.yml
- .missingNumbers
- dictllm.c
- FakeModel
- Dictator
- rewrite-retry-eval.yml
- steps
- Foundation
- .isRequest
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- BarsView
- SetupCard
- NotchPanel
- Dictation for Mac
- Package.swift
- DictationText
- DictationFormatterTests
- publish
- Type
- on
- cleanup_eval.py
- Inserter
- NextMeeting
- env
- build
- with
- Side by side: our app vs Wispr Flow vs Eloquent
- build-llm.sh script
- ClipboardHistory
- TextTask
- .runMic
- LockedFlag
- NookNotes
- House UI checklist
- AppDelegate
- NookTimer
- like_eval.py
- Piece
- with
- inputs
- Kind
- rewrite-train.yml
- gen_rewrites.py
- re
- Page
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
- Engine
- .swiftlint.yml
- env
- Hotkey
- SettingsScreen
- env
- .onDownload
- CleanupGuardTests
- Bool
- Phase
- test_helper.py
- OtherCopies
- PillPanel
- HistoryTools.kt
- SettingsPage
- API
- Ear
- LLMError
- Kind
- Updater
- Snippets
- Tone
- NotchPanel.swift
- .applicationDidFinishLaunching
- RecorderError
- NotchTabs.swift
- Accent
- .tail
- EngineError
- NotchGeometry
- publish-text-model.yml
- SidebarFooter
- tag
- .write
- RecordButton
- publish
- extra_run2

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 77 edges
2. `NotchModel` - 50 edges
3. `MainActivity` - 38 edges
4. `DictationScreen` - 38 edges
5. `ModelStore` - 38 edges
6. `Dictator` - 37 edges
7. `LLM` - 36 edges
8. `MenuReader` - 35 edges
9. `AppSettings` - 34 edges
10. `Engine` - 31 edges

## Surprising Connections (you probably didn't know these)
- `Known gaps` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `House UI checklist` --references--> `FlowLayout`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `One component system, every state` --references--> `FlowLayout`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `The rules` --references--> `FlowLayout`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `One component system, every state` --references--> `Panel`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Components.swift

## Import Cycles
- None detected.

## Communities (151 total, 41 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.09
Nodes (9): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests (+1 more)

### Community 1 - "AppSettings"
Cohesion: 0.12
Nodes (15): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+7 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "HistoryEntry"
Cohesion: 0.05
Nodes (20): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+12 more)

### Community 6 - "ClosedNotch"
Cohesion: 0.08
Nodes (18): NotchShape, .animatableData, ClosedNotch, .musicEars, .rightEar, .timerEars, CoverArt, .body (+10 more)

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
Cohesion: 0.20
Nodes (6): DictationFormatter, Command, Config, Token, .key, Word

### Community 17 - "ModelHost"
Cohesion: 0.20
Nodes (5): HostedModel, ModelHost, Entry, .oneAtATime, NSLock

### Community 18 - "LLM"
Cohesion: 0.11
Nodes (8): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, .modelURL, .residentBytes

### Community 20 - "Test"
Cohesion: 0.06
Nodes (12): Snippets, Entry, CommonWords, NameFixer, Piece, WordLearner, Suggestion, CleanupGuardTest (+4 more)

### Community 21 - "NowPlaying"
Cohesion: 0.05
Nodes (31): BatteryCard, .body, CardLabel, .body, ControlButton, .body, .body, MeetingCard (+23 more)

### Community 22 - "Tab"
Cohesion: 0.13
Nodes (12): Tab, dictation, home, .icon, .id, menus, settings, .size (+4 more)

### Community 23 - "steps"
Cohesion: 0.20
Nodes (12): steps, GH_REPO, GH_TOKEN, steps, continue-on-error, env, id, if (+4 more)

### Community 24 - "Engine"
Cohesion: 0.14
Nodes (6): Engine, .hostName, .isLoaded, .isLoadedNow, .residentBytes, Result

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (14): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+6 more)

### Community 27 - "Leftovers"
Cohesion: 0.14
Nodes (5): Leftovers, Item, Scan, Mover, .realBundleURL

### Community 30 - "Recorder"
Cohesion: 0.12
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "String"
Cohesion: 0.21
Nodes (7): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 32 - "SetupCard"
Cohesion: 0.16
Nodes (11): Layers, .body, .body, SetupCard, .allSet, .doneCount, .downloadFraction, StepRow (+3 more)

### Community 33 - "Recorder.kt"
Cohesion: 0.06
Nodes (13): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, Recorder (+5 more)

### Community 34 - "PillModel"
Cohesion: 0.09
Nodes (22): .body, .keySymbol, .body, .leftEar, .peek, KeyCap, .body, PillModel (+14 more)

### Community 35 - "HotkeyChoice"
Cohesion: 0.11
Nodes (12): .wordList, HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode, .label (+4 more)

### Community 36 - "NotchSettings"
Cohesion: 0.07
Nodes (28): NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch, .haptics, .hidden (+20 more)

### Community 37 - "ToolsTab.swift"
Cohesion: 0.21
Nodes (8): NoteCard, .body, NoteEditor, .body, NoteWindow, .body, ToolCard, .body

### Community 38 - "Task"
Cohesion: 0.13
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 39 - "FlowLayout"
Cohesion: 0.08
Nodes (13): PageHeader, .body, Panel, Token, .body, AdaptiveLabelStyle, DS, FlowLayout (+5 more)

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

### Community 48 - "Foundation"
Cohesion: 0.17
Nodes (3): CoreAudio, Foundation, LLMCheck

### Community 50 - "DictateTab"
Cohesion: 0.17
Nodes (7): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount, Tip

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.07
Nodes (16): AppKit, ApplicationServices, Combine, EventKit, MenuItem, MenuReader, .query, TopMenu (+8 more)

### Community 53 - "NotchModel"
Cohesion: 0.09
Nodes (13): NotchModel, Flash, charging, lowBattery, timerDone, .showsEars, .showsMusic, .showsPeek (+5 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "BarsView"
Cohesion: 0.08
Nodes (10): BreathingGlow, GlowView, .color, .isFlipped, MusicBars, BarsView, .intrinsicContentSize, CameraPreview (+2 more)

### Community 56 - "SetupCard"
Cohesion: 0.20
Nodes (6): TimeLeft, LevelBar, .body, SettingsTab, .textModelStatus, .modelDetail

### Community 57 - "NotchPanel"
Cohesion: 0.20
Nodes (3): NotchPanel, .canBecomeKey, .canBecomeMain

### Community 60 - "DictationText"
Cohesion: 0.17
Nodes (5): AVFoundation, DictationText, ServiceManagement, SwiftUI, XCTest

### Community 61 - "DictationFormatterTests"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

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

### Community 67 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 68 - "NextMeeting"
Cohesion: 0.07
Nodes (18): AudioToolbox, CoreWLAN, NextMeeting, Access, denied, granted, unknown, Meeting (+10 more)

### Community 69 - "env"
Cohesion: 0.33
Nodes (6): env, CRISPASR_SHA, LLAMA_TAG, LLM_REPO, MODEL_URL, MRA_SHA

### Community 70 - "build"
Cohesion: 0.50
Nodes (4): runs-on, timeout-minutes, jobs, build

### Community 71 - "with"
Cohesion: 0.50
Nodes (4): with, key, name, path

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 74 - "ClipboardHistory"
Cohesion: 0.08
Nodes (17): ClipboardHistory, Clip, FileTray, Item, NookData, .folder, ClipboardCard, .body (+9 more)

### Community 75 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 77 - "LockedFlag"
Cohesion: 0.20
Nodes (8): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value

### Community 78 - "NookNotes"
Cohesion: 0.26
Nodes (9): NookNotes, .note, .openCount, Saved, Todo, TodoRow, .body, TodosCard (+1 more)

### Community 79 - "House UI checklist"
Cohesion: 0.13
Nodes (12): divider(), FlowRow, hangQuote(), LevelMeter, Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched) (+4 more)

### Community 81 - "NookTimer"
Cohesion: 0.05
Nodes (22): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol, .body, NookTimer, .isActive (+14 more)

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "Piece"
Cohesion: 0.24
Nodes (7): Piece, dash, join, lineBreak, mark, open, word

### Community 84 - "with"
Cohesion: 0.06
Nodes (44): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+36 more)

### Community 85 - "inputs"
Cohesion: 0.14
Nodes (14): default, description, required, extra_run, teacher_run, on, push, workflow_dispatch (+6 more)

### Community 86 - "Kind"
Cohesion: 0.22
Nodes (9): Kind, dash, join, mark, newline, open, paragraph, paren (+1 more)

### Community 87 - "rewrite-train.yml"
Cohesion: 0.18
Nodes (10): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, name, permissions (+2 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 91 - "Page"
Cohesion: 0.22
Nodes (9): MainView, Page, dictate, history, .icon, .id, settings, snippets (+1 more)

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

### Community 97 - "Permissions"
Cohesion: 0.15
Nodes (5): Permissions, .micStatus, done, .body, .body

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

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 106 - "SettingsScreen"
Cohesion: 0.16
Nodes (3): Page, SettingsScreen, TestActions

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 110 - "Bool"
Cohesion: 0.36
Nodes (3): MenuBarHider, .isHidden, .body

### Community 111 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 112 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 116 - "PillPanel"
Cohesion: 0.28
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

### Community 117 - "HistoryTools.kt"
Cohesion: 0.21
Nodes (3): HistoryTools, Item, Stats

### Community 120 - "SettingsPage"
Cohesion: 0.18
Nodes (10): SettingsPage, closed, dictation, general, home, menuBar, notch, tabs (+2 more)

### Community 125 - "Ear"
Cohesion: 0.05
Nodes (42): Ear, battery, date, .icon, .id, meeting, music, none (+34 more)

### Community 126 - "LLMError"
Cohesion: 0.33
Nodes (6): LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

### Community 130 - "Kind"
Cohesion: 0.19
Nodes (6): StrayFiles, Kind, model, releaseZip, StrayFilesTests, FormatterNamesTests

### Community 131 - "Updater"
Cohesion: 0.06
Nodes (24): UpdateRow, .body, .detail, .title, UpdateCheck, Updater, .automatic, Build (+16 more)

### Community 132 - "Snippets"
Cohesion: 0.20
Nodes (8): Status, loading, noAccess, noMenus, ready, Snippets, Entry, SnippetsTests

### Community 133 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 135 - ".applicationDidFinishLaunching"
Cohesion: 0.19
Nodes (3): LoginItem, .isOn, MicWatcher

### Community 136 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 137 - "NotchTabs.swift"
Cohesion: 0.11
Nodes (34): View, HomeTab, AccentSwatches, .body, ClosedOptions, .body, ClosedPreview, .body (+26 more)

### Community 142 - "Accent"
Cohesion: 0.22
Nodes (8): Accent, blue, .color, graphite, .id, system, .title, violet

### Community 144 - "EngineError"
Cohesion: 0.29
Nodes (7): EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed

### Community 148 - "publish-text-model.yml"
Cohesion: 0.20
Nodes (8): env, TAG, TRAIN_RUN, name, permissions, actions, contents, eval_gguf.sh script

### Community 149 - "SidebarFooter"
Cohesion: 0.40
Nodes (4): SidebarFooter, .body, .dot, .line

### Community 150 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 154 - "RecordButton"
Cohesion: 0.12
Nodes (10): matchSystemBars(), Palette, RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING (+2 more)

### Community 159 - "publish"
Cohesion: 0.50
Nodes (4): jobs, publish, runs-on, timeout-minutes

### Community 160 - "extra_run2"
Cohesion: 0.50
Nodes (4): default, description, required, extra_run2

## Knowledge Gaps
- **359 isolated node(s):** `home`, `menus`, `tray`, `tools`, `dictation` (+354 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 939 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **41 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `ModelStore`, `.applicationDidFinishLaunching`, `Hotkey`, `Phase`, `AppDelegate`, `NookTimer`, `DictateTab`, `NotchGeometry`, `MenuReader`, `PillPanel`, `SidebarFooter`, `.deliver`, `Recorder`?**
  _High betweenness centrality (0.213) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchSettings` (e.g. with `.init()` and `.startReaders()`) actually correct?**
  _`NotchSettings` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `home`, `menus`, `tray` to the rest of the system?**
  _359 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.fix` be split into smaller, more focused modules?**
  _Cohesion score 0.08879492600422834 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `Recorder.kt`, `DictationScreen`, `.render`, `Engine`, `MainActivity.kt`, `Hotkey`, `TextTask`, `.onDownload`?**
  _High betweenness centrality (0.183) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.125 - nodes in this community are weakly interconnected._