# Graph Report - dictation-app  (2026-12-15)

## Corpus Check
- 142 files · ~118,777 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 2900 nodes · 5706 edges · 164 communities (125 shown, 39 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 400 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `d830a1ec`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .body
- AppSettings
- DictationScreen
- DictationFormatter
- steps
- HistoryEntry
- NotchView.swift
- MainActivity.kt
- Ui.kt
- Dictation
- How Zach actually dictates
- What the Mac version can reuse
- MainActivity
- Equatable
- NookDriver.swift
- LLM
- .runMic
- Test
- CardLabel
- steps
- Engine
- with
- ModelStore
- AppDelegate
- ScreenshotTest.kt
- Mic
- Recorder
- String
- Stats
- Recorder.kt
- PillModel
- ModelHost
- FocusLength
- Inserter
- Task
- FlowLayout
- graph.yml
- mac.yml
- .missingNumbers
- dictllm.c
- FakeModel
- NookTimer
- rewrite-retry-eval.yml
- steps
- StatusStrip
- ToolsTab.swift
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- .applicationDidFinishLaunching
- SetupCard
- NotchPanel
- Dictation for Mac
- Package.swift
- SwiftUI
- .shootNotch
- publish
- API
- on
- cleanup_eval.py
- SettingsActivity
- re
- env
- look
- NookNotes
- Side by side: our app vs Wispr Flow vs Eloquent
- Leftovers
- ClipboardHistory
- TextTask
- os
- LockedFlag
- GlowView
- House UI checklist
- NotchMotion
- NextMeeting
- like_eval.py
- NowPlaying
- with
- inputs
- String
- rewrite-train.yml
- gen_rewrites.py
- json
- Dictator
- .entries
- Motion
- resume_run
- with
- build.yml
- jobs
- RecorderError
- .render
- publish
- .fix
- on
- Engine
- .swiftlint.yml
- env
- PageHeader
- Audio.swift
- env
- Mics
- .isRequest
- AppKit
- AppSettings
- test_helper.py
- Ear
- SettingsScreen
- SettingsPage
- DictationFormatterTests
- Kind
- Mover
- publish-text-model.yml
- API
- Updater
- NotchGeometry
- Hotkey
- tag
- Type
- PillPanel
- CleanupGuardTests
- Palette
- Command
- Permissions
- Identifiable
- Phase
- Haptics
- Mode
- NotchShape
- Page
- ObservableObject
- NotchSettings
- CGFloat
- Foundation
- SystemControls
- GlowStrength
- Status
- publish
- OtherCopies
- Track
- extra_run2
- Accent
- .tail
- env
- Snippets

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 91 edges
2. `NotchModel` - 56 edges
3. `MainActivity` - 38 edges
4. `DictationScreen` - 38 edges
5. `ModelStore` - 38 edges
6. `Dictator` - 37 edges
7. `LLM` - 36 edges
8. `MenuReader` - 35 edges
9. `AppSettings` - 34 edges
10. `SystemControls` - 31 edges

## Surprising Connections (you probably didn't know these)
- `Known gaps` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `One component system, every state` --references--> `Panel`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Components.swift
- `House UI checklist` --references--> `Type`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `Palette`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `RecordButton`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (164 total, 39 thin omitted)

### Community 0 - ".body"
Cohesion: 0.27
Nodes (3): .body, CommonWords, WordLearner

### Community 1 - "AppSettings"
Cohesion: 0.11
Nodes (12): .wordList, HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode, .label (+4 more)

### Community 2 - "DictationScreen"
Cohesion: 0.09
Nodes (7): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "HistoryEntry"
Cohesion: 0.09
Nodes (13): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+5 more)

### Community 6 - "NotchView.swift"
Cohesion: 0.08
Nodes (20): NotchShape, .animatableData, NotchDictationTab, .body, .rightEar, CoverArt, .body, EarView (+12 more)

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

### Community 16 - "Equatable"
Cohesion: 0.08
Nodes (25): DictationFormatter, Command, Config, Kind, dash, join, mark, newline (+17 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (39): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+31 more)

### Community 18 - "LLM"
Cohesion: 0.14
Nodes (7): LLM, .hasModel, .hostName, .isLoaded, .isLoadedNow, .modelURL, .residentBytes

### Community 20 - "Test"
Cohesion: 0.06
Nodes (13): HistoryTools, Item, Stats, CommonWords, NameFixer, Piece, WordLearner, Suggestion (+5 more)

### Community 21 - "CardLabel"
Cohesion: 0.10
Nodes (21): BatteryCard, .body, CardLabel, .body, ControlButton, .body, HomeTab, .body (+13 more)

### Community 23 - "steps"
Cohesion: 0.23
Nodes (16): steps, steps, steps, steps, continue-on-error, id, if, name (+8 more)

### Community 24 - "Engine"
Cohesion: 0.11
Nodes (13): Engine, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed (+5 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (14): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+6 more)

### Community 30 - "Recorder"
Cohesion: 0.13
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "String"
Cohesion: 0.22
Nodes (7): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 32 - "Stats"
Cohesion: 0.17
Nodes (5): HistoryTools, Item, Stats, HistoryToolsTests, .cal

### Community 33 - "Recorder.kt"
Cohesion: 0.09
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "PillModel"
Cohesion: 0.09
Nodes (22): .body, .keySymbol, .leftEar, .peek, KeyCap, .body, Phase, hidden (+14 more)

### Community 35 - "ModelHost"
Cohesion: 0.20
Nodes (5): HostedModel, ModelHost, Entry, .oneAtATime, NSLock

### Community 36 - "FocusLength"
Cohesion: 0.29
Nodes (7): FocusLength, .id, long, .rest, short, .title, .work

### Community 37 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "Task"
Cohesion: 0.13
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 39 - "FlowLayout"
Cohesion: 0.27
Nodes (3): FlowLayout, Row, .body

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 41 - "mac.yml"
Cohesion: 0.18
Nodes (9): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, collect(), build-llm.sh script (+1 more)

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "FakeModel"
Cohesion: 0.23
Nodes (3): FakeModel, .isLoadedNow, ModelHostTests

### Community 45 - "NookTimer"
Cohesion: 0.13
Nodes (10): NookTimer, .isActive, .isRunning, Kind, focus, .icon, rest, timer (+2 more)

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "StatusStrip"
Cohesion: 0.12
Nodes (16): .body, .body, BatteryBadge, .body, BluetoothGlyph, .body, ClockText, .body (+8 more)

### Community 49 - "ToolsTab.swift"
Cohesion: 0.11
Nodes (14): CameraPreview, CameraView, MirrorCard, .body, NoteEditor, .body, NoteWindow, TimerCard (+6 more)

### Community 50 - "DictateTab"
Cohesion: 0.14
Nodes (8): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount, Tip, .body

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.10
Nodes (12): MenuItem, MenuReader, .query, TopMenu, MenuRow, .body, MenusTab, .body (+4 more)

### Community 53 - "NotchModel"
Cohesion: 0.05
Nodes (35): NotchModel, .earWidth, Flash, charging, lowBattery, timerDone, .sharesMusic, .showsEars (+27 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - ".applicationDidFinishLaunching"
Cohesion: 0.19
Nodes (3): LoginItem, .isOn, MicWatcher

### Community 56 - "SetupCard"
Cohesion: 0.11
Nodes (12): TimeLeft, LevelBar, .body, SettingsTab, .textModelStatus, SetupCard, .allSet, .doneCount (+4 more)

### Community 57 - "NotchPanel"
Cohesion: 0.09
Nodes (4): FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain

### Community 60 - "SwiftUI"
Cohesion: 0.20
Nodes (6): AVFoundation, DictationText, FormatterNamesTests, ServiceManagement, SwiftUI, XCTest

### Community 61 - ".shootNotch"
Cohesion: 0.20
Nodes (6): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens

### Community 62 - "publish"
Cohesion: 0.17
Nodes (12): publish, publish-look, permissions, contents, if, if, needs, permissions (+4 more)

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 68 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 69 - "env"
Cohesion: 0.33
Nodes (6): env, CRISPASR_SHA, LLAMA_TAG, LLM_REPO, MODEL_URL, MRA_SHA

### Community 70 - "look"
Cohesion: 0.25
Nodes (8): runs-on, timeout-minutes, jobs, build, look, needs, runs-on, timeout-minutes

### Community 71 - "NookNotes"
Cohesion: 0.28
Nodes (8): NookNotes, .note, .openCount, Saved, Todo, TodoRow, .body, .body

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "Leftovers"
Cohesion: 0.24
Nodes (3): Leftovers, Item, Scan

### Community 74 - "ClipboardHistory"
Cohesion: 0.08
Nodes (17): ClipboardHistory, Clip, FileTray, Item, NookData, .folder, ClipboardCard, .body (+9 more)

### Community 75 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 76 - "os"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

### Community 77 - "LockedFlag"
Cohesion: 0.20
Nodes (8): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value

### Community 78 - "GlowView"
Cohesion: 0.09
Nodes (13): BreathingGlow, GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion (+5 more)

### Community 79 - "House UI checklist"
Cohesion: 0.15
Nodes (8): divider(), FlowRow, LevelMeter, Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched), One component system, every state

### Community 80 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 81 - "NextMeeting"
Cohesion: 0.13
Nodes (6): NextMeeting, Access, denied, granted, unknown, Meeting

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "NowPlaying"
Cohesion: 0.20
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 84 - "with"
Cohesion: 0.06
Nodes (44): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+36 more)

### Community 85 - "inputs"
Cohesion: 0.14
Nodes (14): default, description, required, extra_run, teacher_run, on, push, workflow_dispatch (+6 more)

### Community 86 - "String"
Cohesion: 0.33
Nodes (4): NameFixer, Piece, Suggestion, .entry

### Community 87 - "rewrite-train.yml"
Cohesion: 0.18
Nodes (10): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, name, permissions (+2 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "json"
Cohesion: 0.26
Nodes (8): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request()

### Community 92 - "Motion"
Cohesion: 0.20
Nodes (10): Motion, bars, breathe, .detail, .glows, .id, off, pulse (+2 more)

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

### Community 97 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 98 - ".render"
Cohesion: 0.22
Nodes (5): History, Entry, HistoryActivity, dp(), rounded()

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 102 - "Engine"
Cohesion: 0.15
Nodes (3): Download, Engine, Result

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - "PageHeader"
Cohesion: 0.15
Nodes (13): Layers, PageHeader, .body, Panel, Token, .body, View, StatsRow (+5 more)

### Community 106 - "Audio.swift"
Cohesion: 0.24
Nodes (5): AudioToolbox, CoreAudio, CoreWLAN, IOBluetooth, Wav

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 110 - "AppKit"
Cohesion: 0.16
Nodes (5): AppKit, ApplicationServices, Combine, EventKit, Security

### Community 111 - "AppSettings"
Cohesion: 0.12
Nodes (15): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+7 more)

### Community 112 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 116 - "SettingsScreen"
Cohesion: 0.16
Nodes (4): Page, SettingsScreen, TestActions, hangQuote()

### Community 120 - "SettingsPage"
Cohesion: 0.12
Nodes (15): SettingsPage, closed, dictation, general, home, menuBar, notch, tabs (+7 more)

### Community 122 - "DictationFormatterTests"
Cohesion: 0.26
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 125 - "Kind"
Cohesion: 0.21
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 127 - "publish-text-model.yml"
Cohesion: 0.20
Nodes (8): env, TAG, TRAIN_RUN, name, permissions, actions, contents, eval_gguf.sh script

### Community 130 - "API"
Cohesion: 0.15
Nodes (7): API, LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

### Community 131 - "Updater"
Cohesion: 0.07
Nodes (22): UpdateRow, .body, .detail, .title, Updater, .automatic, Build, .currentBuild (+14 more)

### Community 132 - "NotchGeometry"
Cohesion: 0.29
Nodes (3): NotchGeometry, .summary, .screenFrame

### Community 134 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 135 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 136 - "PillPanel"
Cohesion: 0.31
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

### Community 139 - "Palette"
Cohesion: 0.19
Nodes (3): Palette, RecordButton, Spring

### Community 140 - "Command"
Cohesion: 0.25
Nodes (6): Command, next, pause, play, previous, toggle

### Community 141 - "Permissions"
Cohesion: 0.15
Nodes (5): Permissions, .micStatus, done, .body, .body

### Community 142 - "Identifiable"
Cohesion: 0.05
Nodes (45): DictationPlace, bottom, .detail, .id, notch, pointer, .title, HapticStrength (+37 more)

### Community 143 - "Phase"
Cohesion: 0.29
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 145 - "Mode"
Cohesion: 0.33
Nodes (6): Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING

### Community 146 - "NotchShape"
Cohesion: 0.11
Nodes (12): AppKitGlass, BottomRounded, FrostedBlur, .body, GlassFill, .body, .k, .olderGlass (+4 more)

### Community 148 - "Page"
Cohesion: 0.13
Nodes (14): MainView, .body, Page, dictate, history, .icon, .id, settings (+6 more)

### Community 149 - "ObservableObject"
Cohesion: 0.15
Nodes (6): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol, .body

### Community 150 - "NotchSettings"
Cohesion: 0.05
Nodes (55): MenuBarHider, .isHidden, NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch (+47 more)

### Community 151 - "CGFloat"
Cohesion: 0.11
Nodes (7): The rules, AdaptiveLabelStyle, DS, HangingQuote, .body, HoverGrow, .body

### Community 152 - "Foundation"
Cohesion: 0.12
Nodes (4): Foundation, LLMCheck, Demo, UpdateCheck

### Community 153 - "SystemControls"
Cohesion: 0.06
Nodes (28): ControlCard, ControlsPanel, .bluetooth, .body, .power, .sound, .wifi, .wifiIcon (+20 more)

### Community 154 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 155 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

### Community 156 - "publish"
Cohesion: 0.50
Nodes (4): jobs, publish, runs-on, timeout-minutes

### Community 158 - "Track"
Cohesion: 0.25
Nodes (3): .body, Track, trackTime()

### Community 159 - "extra_run2"
Cohesion: 0.50
Nodes (4): default, description, required, extra_run2

### Community 167 - "Accent"
Cohesion: 0.22
Nodes (8): Accent, blue, .color, graphite, .id, system, .title, violet

### Community 173 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

## Knowledge Gaps
- **432 isolated node(s):** `.macOSMajor`, `.volume`, `.bluetooth`, `.wifi`, `.percent` (+427 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1035 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **39 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `Hotkey`, `PillPanel`, `AppKit`, `Phase`, `DictateTab`, `Page`, `NotchModel`, `.applicationDidFinishLaunching`, `NotchPanel`, `ModelStore`, `AppDelegate`, `.shootNotch`, `Recorder`?**
  _High betweenness centrality (0.113) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchSettings` (e.g. with `.init()` and `.startReaders()`) actually correct?**
  _`NotchSettings` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.macOSMajor`, `.volume`, `.bluetooth` to the rest of the system?**
  _432 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.1111111111111111 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `Recorder.kt`, `DictationScreen`, `.render`, `Hotkey`, `Engine`, `MainActivity.kt`, `TextTask`, `Mics`?**
  _High betweenness centrality (0.097) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **Should `DictationScreen` be split into smaller, more focused modules?**
  _Cohesion score 0.0946969696969697 - nodes in this community are weakly interconnected._