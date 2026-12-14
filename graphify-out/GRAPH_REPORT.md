# Graph Report - dictation-app  (2026-12-14)

## Corpus Check
- 132 files · ~101,087 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 2433 nodes · 4629 edges · 161 communities (119 shown, 42 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 329 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `e5ca3567`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .fix
- AppSettings
- DictationScreen
- DictationFormatter
- steps
- HistoryEntry
- NotchRoot
- MainActivity.kt
- Ui.kt
- Dictation
- How Zach actually dictates
- What the Mac version can reuse
- MainActivity
- DictationFormatter
- View
- LLM
- SettingsScreen.kt
- Test
- NowPlaying
- Palette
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
- PillView
- HotkeyChoice
- NotchSettings
- Mics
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
- HistoryRow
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
- SettingsActivity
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
- ModelHost
- TextModel
- .runMic
- LockedFlag
- MenuItem
- House UI checklist
- AppDelegate
- Foundation
- like_eval.py
- ClockText
- with
- inputs
- NotchShape
- rewrite-train.yml
- gen_rewrites.py
- re
- BatteryState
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
- TextTask
- .swiftlint.yml
- env
- Hotkey
- VisualEffect
- env
- .onDownload
- CleanupGuardTests
- AppKit
- Phase
- test_helper.py
- OtherCopies
- HistoryTab
- Tone
- SettingsPage
- MenusTab
- OpenDelay
- API
- CleanupGuard
- Kind
- Updater
- Snippets
- DictationFormatterTests
- RewriteCheck
- .applicationDidFinishLaunching
- Track
- NotchTabs.swift
- .entries
- TextTasksTest
- PageHeader
- Pill.swift
- Accent
- .tail
- EngineError
- Mover
- Tab
- publish-text-model.yml
- SidebarFooter
- tag
- State
- DS
- Mode
- .body
- Rejection
- Snippets
- Status
- publish
- extra_run2

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 50 edges
2. `NotchModel` - 47 edges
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
- `One component system, every state` --references--> `Panel`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Components.swift
- `House UI checklist` --references--> `FlowLayout`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `One component system, every state` --references--> `FlowLayout`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `The rules` --references--> `FlowLayout`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift

## Import Cycles
- None detected.

## Communities (161 total, 42 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.12
Nodes (8): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "AppSettings"
Cohesion: 0.11
Nodes (17): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+9 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "HistoryEntry"
Cohesion: 0.06
Nodes (18): History, .stats, .url, HistoryEntry, .item, .body, .filtered, ActiveWindow (+10 more)

### Community 6 - "NotchRoot"
Cohesion: 0.11
Nodes (14): ClosedNotch, .body, .musicEars, CoverArt, .body, NotchChips, .body, NotchRoot (+6 more)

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

### Community 15 - "MainActivity"
Cohesion: 0.14
Nodes (4): Engine, Result, MainActivity, Listener

### Community 16 - "DictationFormatter"
Cohesion: 0.10
Nodes (22): DictationFormatter, Command, Config, Kind, dash, join, mark, newline (+14 more)

### Community 17 - "View"
Cohesion: 0.14
Nodes (16): View, BatteryCard, .body, CardLabel, .body, ControlButton, .body, HomeTab (+8 more)

### Community 18 - "LLM"
Cohesion: 0.14
Nodes (7): LLM, .hasModel, .hostName, .isLoaded, .isLoadedNow, .modelURL, .residentBytes

### Community 19 - "SettingsScreen.kt"
Cohesion: 0.08
Nodes (3): Page, SettingsScreen, TestActions

### Community 20 - "Test"
Cohesion: 0.05
Nodes (13): HistoryTools, Item, Stats, CommonWords, NameFixer, Piece, WordLearner, Suggestion (+5 more)

### Community 21 - "NowPlaying"
Cohesion: 0.12
Nodes (11): NowPlaying, .available, Command, next, pause, play, previous, toggle (+3 more)

### Community 22 - "Palette"
Cohesion: 0.13
Nodes (5): divider(), LevelMeter, Palette, RecordButton, Spring

### Community 23 - "steps"
Cohesion: 0.20
Nodes (12): steps, GH_REPO, GH_TOKEN, steps, continue-on-error, env, id, if (+4 more)

### Community 24 - "Engine"
Cohesion: 0.09
Nodes (7): Engine, API, .hostName, .isLoaded, .isLoadedNow, .residentBytes, Result

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.13
Nodes (9): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+1 more)

### Community 27 - "Leftovers"
Cohesion: 0.27
Nodes (3): Leftovers, Item, Scan

### Community 30 - "Recorder"
Cohesion: 0.10
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 32 - "SetupCard"
Cohesion: 0.24
Nodes (6): SetupCard, .allSet, .doneCount, .downloadFraction, StepRow, .body

### Community 33 - "Recorder.kt"
Cohesion: 0.11
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "PillView"
Cohesion: 0.14
Nodes (9): .keySymbol, .peek, Phase, hidden, listening, message, working, PillView (+1 more)

### Community 35 - "HotkeyChoice"
Cohesion: 0.14
Nodes (10): HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode, .label, rightCommand (+2 more)

### Community 36 - "NotchSettings"
Cohesion: 0.11
Nodes (13): NotchSettings, .batteryAlert, .clock24, .dictationInNotch, .haptics, .hidden, .liveActivities, .openTo (+5 more)

### Community 37 - "Mics"
Cohesion: 0.26
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 38 - "Task"
Cohesion: 0.13
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 39 - "FlowLayout"
Cohesion: 0.14
Nodes (4): AdaptiveLabelStyle, FlowLayout, Row, HoverGrow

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

### Community 45 - "Dictator"
Cohesion: 0.12
Nodes (4): Dictator, PillPanel, .canBecomeKey, .canBecomeMain

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "HistoryRow"
Cohesion: 0.15
Nodes (8): HangingQuote, .body, HistoryRow, .body, .meta, .split, StatsRow, .body

### Community 50 - "DictateTab"
Cohesion: 0.19
Nodes (6): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.18
Nodes (3): MenuReader, .query, TopMenu

### Community 53 - "NotchModel"
Cohesion: 0.10
Nodes (10): NotchModel, Flash, charging, lowBattery, .showsEars, .showsMusic, .showsPeek, .order (+2 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "BarsView"
Cohesion: 0.17
Nodes (3): MusicBars, BarsView, .intrinsicContentSize

### Community 56 - "SetupCard"
Cohesion: 0.28
Nodes (4): TimeLeft, SettingsTab, .textModelStatus, .modelDetail

### Community 57 - "NotchPanel"
Cohesion: 0.09
Nodes (6): NotchGeometry, FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain, .screenFrame

### Community 60 - "DictationText"
Cohesion: 0.20
Nodes (4): AVFoundation, DictationText, SwiftUI, XCTest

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
Cohesion: 0.16
Nodes (7): ApplicationServices, Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 68 - "NextMeeting"
Cohesion: 0.14
Nodes (7): .content, NextMeeting, Access, denied, granted, unknown, Meeting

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

### Community 74 - "ModelHost"
Cohesion: 0.20
Nodes (5): HostedModel, ModelHost, Entry, .oneAtATime, NSLock

### Community 77 - "LockedFlag"
Cohesion: 0.20
Nodes (8): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value

### Community 79 - "House UI checklist"
Cohesion: 0.18
Nodes (9): FlowRow, hangQuote(), Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched), One component system, every state, The rules (+1 more)

### Community 81 - "Foundation"
Cohesion: 0.14
Nodes (4): AudioToolbox, CoreAudio, Foundation, LLMCheck

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "ClockText"
Cohesion: 0.14
Nodes (12): CoreWLAN, .rightEar, BatteryBadge, .body, ClockText, .body, StatusStrip, .body (+4 more)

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

### Community 90 - "BatteryState"
Cohesion: 0.17
Nodes (5): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol

### Community 91 - "Page"
Cohesion: 0.25
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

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
Cohesion: 0.18
Nodes (4): Permissions, .micStatus, done, .body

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

### Community 102 - "TextTask"
Cohesion: 0.15
Nodes (11): TextTask, CASUAL, CLEANUP, FORMAL, FRIENDLY, INSTRUCT, KEYPOINTS, LONG (+3 more)

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 110 - "AppKit"
Cohesion: 0.18
Nodes (6): AppKit, Combine, EventKit, MenuBarHider, .isHidden, ServiceManagement

### Community 111 - "Phase"
Cohesion: 0.29
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 112 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 116 - "HistoryTab"
Cohesion: 0.19
Nodes (9): Layers, HistoryTab, .groups, .body, NotchDictationTab, .body, .body, SnippetsTab (+1 more)

### Community 117 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 120 - "SettingsPage"
Cohesion: 0.15
Nodes (12): SettingsPage, dictation, general, home, menuBar, notch, tabs, Page (+4 more)

### Community 122 - "MenusTab"
Cohesion: 0.21
Nodes (8): MenuRow, .body, MenusTab, .body, .header, .itemList, .results, .searchField

### Community 125 - "OpenDelay"
Cohesion: 0.10
Nodes (19): OpenDelay, .id, instant, relaxed, .seconds, short, .title, OpenStyle (+11 more)

### Community 126 - "API"
Cohesion: 0.15
Nodes (7): API, LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

### Community 127 - "CleanupGuard"
Cohesion: 0.22
Nodes (7): CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL, EMPTY

### Community 130 - "Kind"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 131 - "Updater"
Cohesion: 0.06
Nodes (24): UpdateRow, .body, .detail, .title, UpdateCheck, Updater, .automatic, Build (+16 more)

### Community 132 - "Snippets"
Cohesion: 0.35
Nodes (3): Snippets, Entry, SnippetsTests

### Community 133 - "DictationFormatterTests"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 135 - ".applicationDidFinishLaunching"
Cohesion: 0.19
Nodes (3): LoginItem, .isOn, MicWatcher

### Community 136 - "Track"
Cohesion: 0.21
Nodes (4): TrackProgress, .body, Track, trackTime()

### Community 137 - "NotchTabs.swift"
Cohesion: 0.14
Nodes (19): AccentSwatches, .body, GeneralOptions, .body, HomeOptions, .body, MemoryRow, .body (+11 more)

### Community 140 - "PageHeader"
Cohesion: 0.27
Nodes (7): PageHeader, .body, Panel, Token, .body, .body, .body

### Community 141 - "Pill.swift"
Cohesion: 0.21
Nodes (11): .body, Tip, .body, .leftEar, KeyCap, .body, .content, PulsingDot (+3 more)

### Community 142 - "Accent"
Cohesion: 0.22
Nodes (8): Accent, blue, .color, graphite, .id, system, .title, violet

### Community 143 - ".tail"
Cohesion: 0.22
Nodes (3): LiveText, LiveTextTests, FormatterNamesTests

### Community 144 - "EngineError"
Cohesion: 0.15
Nodes (12): RecorderError, .errorDescription, noMic, startFailed, timedOut, EngineError, .errorDescription, libraryMissing (+4 more)

### Community 146 - "Tab"
Cohesion: 0.18
Nodes (9): Tab, dictation, home, .icon, .id, menus, settings, .size (+1 more)

### Community 148 - "publish-text-model.yml"
Cohesion: 0.20
Nodes (8): env, TAG, TRAIN_RUN, name, permissions, actions, contents, eval_gguf.sh script

### Community 149 - "SidebarFooter"
Cohesion: 0.33
Nodes (4): SidebarFooter, .body, .dot, .line

### Community 150 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 151 - "State"
Cohesion: 0.22
Nodes (5): State, downloading, failed, missing, ready

### Community 154 - "Mode"
Cohesion: 0.33
Nodes (6): Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING

### Community 155 - ".body"
Cohesion: 0.33
Nodes (3): LevelBar, .body, .body

### Community 156 - "Rejection"
Cohesion: 0.33
Nodes (6): Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 158 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

### Community 159 - "publish"
Cohesion: 0.50
Nodes (4): jobs, publish, runs-on, timeout-minutes

### Community 160 - "extra_run2"
Cohesion: 0.50
Nodes (4): default, description, required, extra_run2

## Knowledge Gaps
- **310 isolated node(s):** `ServiceManagement`, `.micStatus`, `.isOn`, `EventKit`, `unknown` (+305 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 876 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **42 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `BatteryState`, `HistoryEntry`, `.applicationDidFinishLaunching`, `Hotkey`, `AppKit`, `Phase`, `AppDelegate`, `DictateTab`, `SidebarFooter`, `NotchPanel`, `ModelStore`, `Recorder`?**
  _High betweenness centrality (0.201) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchSettings` (e.g. with `.init()` and `.startReaders()`) actually correct?**
  _`NotchSettings` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `ServiceManagement`, `.micStatus`, `.isOn` to the rest of the system?**
  _310 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.fix` be split into smaller, more focused modules?**
  _Cohesion score 0.12121212121212122 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `Recorder.kt`, `DictationScreen`, `.render`, `Mics`, `MainActivity.kt`, `Hotkey`, `TextModel`?**
  _High betweenness centrality (0.184) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.11052631578947368 - nodes in this community are weakly interconnected._