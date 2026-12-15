# Graph Report - dictation-app  (2026-12-15)

## Corpus Check
- 158 files · ~128,317 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 3176 nodes · 6312 edges · 180 communities (142 shown, 38 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 466 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `e3b30426`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- String
- WidgetKind
- MessagesReader
- DictationFormatter
- steps
- HapticStrength
- SystemControls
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
- NotchSettings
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
- NotchMotion
- Inserter
- Task
- CGFloat
- graph.yml
- mac.yml
- .missingNumbers
- dictllm.c
- FakeModel
- NookTimer
- rewrite-retry-eval.yml
- steps
- StatusItems.swift
- NotchGeometry
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- OpenDelay
- SetupCard
- NotchPanel
- Dictation for Mac
- Package.swift
- PillPanel
- .shootNotch
- publish
- SpotifyReader
- on
- cleanup_eval.py
- SettingsActivity
- re
- env
- look
- NotchView.swift
- Side by side: our app vs Wispr Flow vs Eloquent
- Leftovers
- ClipboardHistory
- TextTask
- os
- LockedFlag
- GlowView
- House UI checklist
- FileTray
- NextMeeting
- like_eval.py
- Command
- with
- inputs
- Foundation
- rewrite-train.yml
- gen_rewrites.py
- json
- Dictator
- FlowLayout
- Motion
- resume_run
- with
- build.yml
- jobs
- View
- .render
- publish
- HistoryEntry
- on
- Engine
- .swiftlint.yml
- env
- PageHeader
- .refresh
- env
- Mics
- .isRequest
- AppKit
- AppSettings
- test_helper.py
- Ear
- SettingsScreen
- DictationScreen
- SettingsPage
- State
- Kind
- WeatherReader
- ClosedNotch
- API
- Updater
- NookNotes
- FocusLength
- WidgetSettings
- Type
- DiscordWidget
- HotkeyChoice
- HistoryTools.kt
- Palette
- CalendarWidget
- Permissions
- Accent
- Phase
- Haptics
- WidgetHeader
- GlassFill
- RecorderError
- .shootNotch
- NotchTabs.swift
- CleanupGuardTests
- Mover
- .save
- GlowStrength
- API
- CameraView
- OtherCopies
- Track
- DictationText
- Hotkey
- SetupCard
- CaseIterable
- SettingsTab
- .tail
- NowPlaying
- MusicSides
- Preferred
- Command
- publish-text-model.yml
- tag
- OpenStyle
- Snippets
- env
- ButtonKind
- Status
- publish
- extra_run2
- Outcome

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 94 edges
2. `NotchModel` - 55 edges
3. `DictationScreen` - 38 edges
4. `MainActivity` - 38 edges
5. `ModelStore` - 38 edges
6. `WidgetKind` - 37 edges
7. `NowPlaying` - 37 edges
8. `Dictator` - 37 edges
9. `LLM` - 36 edges
10. `MenuReader` - 35 edges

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

## Communities (180 total, 38 thin omitted)

### Community 0 - "String"
Cohesion: 0.09
Nodes (9): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests (+1 more)

### Community 1 - "WidgetKind"
Cohesion: 0.05
Nodes (40): CoreGraphics, .body, WidgetBoard, .available, .file, EditStrip, .body, TileDrop (+32 more)

### Community 2 - "MessagesReader"
Cohesion: 0.08
Nodes (14): MessagesReader, Access, granted, needed, unknown, .folder, Message, MessagesWidget (+6 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "HapticStrength"
Cohesion: 0.33
Nodes (6): HapticStrength, .id, light, medium, strong, .title

### Community 6 - "SystemControls"
Cohesion: 0.08
Nodes (26): ControlCard, ControlsPanel, .bluetooth, .body, .power, .sound, .wifi, .wifiIcon (+18 more)

### Community 8 - "Ui.kt"
Cohesion: 0.06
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

### Community 16 - "Equatable"
Cohesion: 0.06
Nodes (30): .line, DictationFormatter, Command, Config, Kind, dash, join, mark (+22 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (40): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+32 more)

### Community 18 - "LLM"
Cohesion: 0.14
Nodes (7): LLM, .hasModel, .hostName, .isLoaded, .isLoadedNow, .modelURL, .residentBytes

### Community 20 - "Test"
Cohesion: 0.07
Nodes (10): CommonWords, NameFixer, Piece, WordLearner, Suggestion, CleanupGuardTest, HistoryToolsTest, NameFixerTest (+2 more)

### Community 21 - "CardLabel"
Cohesion: 0.10
Nodes (24): BatteryCard, .body, CardLabel, .body, ControlButton, .body, HomeTab, MeetingCard (+16 more)

### Community 22 - "NotchSettings"
Cohesion: 0.07
Nodes (27): NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch, .glassOpacity, .haptics (+19 more)

### Community 23 - "steps"
Cohesion: 0.23
Nodes (16): steps, steps, steps, steps, continue-on-error, id, if, name (+8 more)

### Community 24 - "Engine"
Cohesion: 0.09
Nodes (15): Darwin, Engine, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing (+7 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (14): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+6 more)

### Community 27 - "AppDelegate"
Cohesion: 0.11
Nodes (4): AppDelegate, LoginItem, .isOn, ServiceManagement

### Community 30 - "Recorder"
Cohesion: 0.11
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "String"
Cohesion: 0.22
Nodes (7): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 32 - "Stats"
Cohesion: 0.16
Nodes (6): .item, HistoryTools, Item, Stats, HistoryToolsTests, .cal

### Community 33 - "Recorder.kt"
Cohesion: 0.10
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "PillModel"
Cohesion: 0.09
Nodes (23): .body, .keySymbol, .leftEar, .peek, KeyCap, .body, PillModel, Phase (+15 more)

### Community 35 - "ModelHost"
Cohesion: 0.20
Nodes (5): HostedModel, ModelHost, Entry, .oneAtATime, NSLock

### Community 36 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 38 - "Task"
Cohesion: 0.13
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 39 - "CGFloat"
Cohesion: 0.11
Nodes (5): AdaptiveLabelStyle, DS, HoverGrow, .split, .body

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
Cohesion: 0.14
Nodes (10): NookTimer, .isActive, .isRunning, Kind, focus, .icon, rest, timer (+2 more)

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "StatusItems.swift"
Cohesion: 0.18
Nodes (6): AudioToolbox, CoreAudio, CoreWLAN, IOBluetooth, MicWatcher, Wav

### Community 49 - "NotchGeometry"
Cohesion: 0.29
Nodes (3): NotchGeometry, .summary, .screenFrame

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
Cohesion: 0.06
Nodes (24): NotchModel, .earWidth, Flash, charging, lowBattery, newMessage, timerDone, .sharesMusic (+16 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 56 - "SetupCard"
Cohesion: 0.09
Nodes (18): Layers, MainView, .body, Page, dictate, history, .icon, .id (+10 more)

### Community 57 - "NotchPanel"
Cohesion: 0.10
Nodes (4): FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain

### Community 60 - "PillPanel"
Cohesion: 0.19
Nodes (4): Demo, PillPanel, .canBecomeKey, .canBecomeMain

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

### Community 67 - "SettingsActivity"
Cohesion: 0.16
Nodes (3): SettingsActivity, Listener, TestActions

### Community 68 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 69 - "env"
Cohesion: 0.33
Nodes (6): env, CRISPASR_SHA, LLAMA_TAG, LLM_REPO, MODEL_URL, MRA_SHA

### Community 70 - "look"
Cohesion: 0.25
Nodes (8): runs-on, timeout-minutes, jobs, build, look, needs, runs-on, timeout-minutes

### Community 71 - "NotchView.swift"
Cohesion: 0.08
Nodes (21): .body, BreathingGlow, .rightEar, CoverArt, .body, EarView, .body, .shown (+13 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "Leftovers"
Cohesion: 0.24
Nodes (3): Leftovers, Item, Scan

### Community 74 - "ClipboardHistory"
Cohesion: 0.12
Nodes (8): ClipboardHistory, Clip, NookData, .folder, ClipboardCard, .body, ClipRow, .body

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
Cohesion: 0.16
Nodes (9): GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion, .sparkWidth (+1 more)

### Community 79 - "House UI checklist"
Cohesion: 0.15
Nodes (10): divider(), FlowRow, hangQuote(), LevelMeter, Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched) (+2 more)

### Community 80 - "FileTray"
Cohesion: 0.19
Nodes (9): FileTray, Item, FilesCard, .body, .dropHint, FileTile, .body, TrayTab (+1 more)

### Community 81 - "NextMeeting"
Cohesion: 0.10
Nodes (8): EventKit, .content, NextMeeting, Access, denied, granted, unknown, Meeting

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "Command"
Cohesion: 0.29
Nodes (6): Command, next, pause, play, previous, toggle

### Community 84 - "with"
Cohesion: 0.06
Nodes (44): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+36 more)

### Community 85 - "inputs"
Cohesion: 0.14
Nodes (14): default, description, required, extra_run, teacher_run, on, push, workflow_dispatch (+6 more)

### Community 86 - "Foundation"
Cohesion: 0.12
Nodes (5): Combine, Foundation, IOKit.ps, LLMCheck, UpdateCheck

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
Cohesion: 0.12
Nodes (13): MenuBarHider, .isHidden, Motion, bars, breathe, .detail, .glows, .id (+5 more)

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

### Community 97 - "View"
Cohesion: 0.13
Nodes (10): HangingQuote, .body, View, HistoryRow, .body, .meta, HistoryTab, .groups (+2 more)

### Community 98 - ".render"
Cohesion: 0.23
Nodes (9): History, Entry, HistoryActivity, dp(), label(), pill(), rounded(), style() (+1 more)

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "HistoryEntry"
Cohesion: 0.15
Nodes (6): History, .stats, .url, HistoryEntry, .body, .filtered

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 102 - "Engine"
Cohesion: 0.11
Nodes (3): Download, Engine, Result

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - "PageHeader"
Cohesion: 0.33
Nodes (7): PageHeader, .body, Panel, Token, .body, .body, .body

### Community 106 - ".refresh"
Cohesion: 0.10
Nodes (16): .body, BluetoothGlyph, .body, ClockText, .body, StatusButtonStyle, StatusStrip, .bluetooth (+8 more)

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 110 - "AppKit"
Cohesion: 0.16
Nodes (7): AppKit, ApplicationServices, BatteryWidget, MusicWidget, WidgetView, .body, SwiftUI

### Community 111 - "AppSettings"
Cohesion: 0.11
Nodes (17): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+9 more)

### Community 112 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 117 - "DictationScreen"
Cohesion: 0.11
Nodes (7): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN

### Community 120 - "SettingsPage"
Cohesion: 0.12
Nodes (15): SettingsPage, closed, dictation, general, home, menuBar, notch, tabs (+7 more)

### Community 122 - "State"
Cohesion: 0.11
Nodes (8): .body, State, available, checking, failed, idle, installing, upToDate

### Community 125 - "Kind"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "WeatherReader"
Cohesion: 0.18
Nodes (6): WeatherReader, .fahrenheit, Report, WeatherWidget, .body, .pickPlace

### Community 127 - "ClosedNotch"
Cohesion: 0.14
Nodes (10): ClosedNotch, .body, .musicEars, .musicShared, .tapTarget, .timerEars, NotchRoot, .body (+2 more)

### Community 130 - "API"
Cohesion: 0.15
Nodes (7): API, LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

### Community 131 - "Updater"
Cohesion: 0.15
Nodes (9): UpdateRow, .body, .detail, .title, Updater, .automatic, Build, .currentBuild (+1 more)

### Community 132 - "NookNotes"
Cohesion: 0.28
Nodes (9): NookNotes, .note, .openCount, Saved, Todo, TodoRow, .body, TodosCard (+1 more)

### Community 133 - "FocusLength"
Cohesion: 0.29
Nodes (7): FocusLength, .id, long, .rest, short, .title, .work

### Community 134 - "WidgetSettings"
Cohesion: 0.26
Nodes (10): .body, WidgetSettings, .calendarDots, .capture, .cities, City, .id, .obsidianFolder (+2 more)

### Community 135 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 136 - "DiscordWidget"
Cohesion: 0.26
Nodes (5): DiscordWidget, .appURL, .body, .count, DockBadge

### Community 137 - "HotkeyChoice"
Cohesion: 0.14
Nodes (10): HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode, .label, rightCommand (+2 more)

### Community 138 - "HistoryTools.kt"
Cohesion: 0.21
Nodes (3): HistoryTools, Item, Stats

### Community 139 - "Palette"
Cohesion: 0.13
Nodes (9): Palette, RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING (+1 more)

### Community 140 - "CalendarWidget"
Cohesion: 0.27
Nodes (3): CalendarWidget, .body, .calendar

### Community 141 - "Permissions"
Cohesion: 0.22
Nodes (3): Permissions, .micStatus, .body

### Community 142 - "Accent"
Cohesion: 0.12
Nodes (16): Accent, blue, .color, custom, graphite, green, .id, orange (+8 more)

### Community 143 - "Phase"
Cohesion: 0.29
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 145 - "WidgetHeader"
Cohesion: 0.21
Nodes (6): .body, WidgetHeader, .body, WorldClockWidget, .addMenu, .body

### Community 146 - "GlassFill"
Cohesion: 0.07
Nodes (21): NotchShape, .animatableData, AppKitGlass, BottomRounded, FrostedBlur, .body, GlassFill, .body (+13 more)

### Community 148 - "RecorderError"
Cohesion: 0.15
Nodes (12): RecorderError, .errorDescription, noMic, startFailed, timedOut, UpdateError, badReply, .errorDescription (+4 more)

### Community 149 - ".shootNotch"
Cohesion: 0.13
Nodes (4): BatteryMonitor, BatteryState, .detail, .symbol

### Community 150 - "NotchTabs.swift"
Cohesion: 0.12
Nodes (23): AccentSwatches, .body, ClosedOptions, .body, ClosedPreview, EarPicker, .body, GeneralOptions (+15 more)

### Community 153 - ".save"
Cohesion: 0.27
Nodes (5): done, Capture, CaptureWidget, .body, .status

### Community 154 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 156 - "CameraView"
Cohesion: 0.15
Nodes (7): CameraPreview, CameraView, MirrorCard, .body, NoteEditor, .body, NoteWindow

### Community 158 - "Track"
Cohesion: 0.21
Nodes (4): ImageIO, .body, Track, trackTime()

### Community 161 - "SetupCard"
Cohesion: 0.15
Nodes (9): TimeLeft, .textModelStatus, SetupCard, .allSet, .doneCount, .downloadFraction, .modelDetail, StepRow (+1 more)

### Community 162 - "CaseIterable"
Cohesion: 0.11
Nodes (18): DictationPlace, bottom, .detail, .id, notch, pointer, .title, Style (+10 more)

### Community 163 - "SettingsTab"
Cohesion: 0.15
Nodes (7): AVFoundation, LevelBar, .body, SettingsTab, .body, cover(), MediaPlayer

### Community 165 - "NowPlaying"
Cohesion: 0.18
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 166 - "MusicSides"
Cohesion: 0.29
Nodes (7): MusicSides, brief, .detail, .id, share, takeOver, .title

### Community 167 - "Preferred"
Cohesion: 0.33
Nodes (5): Preferred, .id, spotify, system, .title

### Community 168 - "Command"
Cohesion: 0.29
Nodes (6): Command, next, pause, play, previous, toggle

### Community 169 - "publish-text-model.yml"
Cohesion: 0.20
Nodes (8): env, TAG, TRAIN_RUN, name, permissions, actions, contents, eval_gguf.sh script

### Community 170 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 171 - "OpenStyle"
Cohesion: 0.33
Nodes (6): OpenStyle, .detail, hover, .id, peek, .title

### Community 173 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 174 - "ButtonKind"
Cohesion: 0.40
Nodes (5): ButtonKind, FILLED, OUTLINED, TEXT, TONAL

### Community 176 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

### Community 177 - "publish"
Cohesion: 0.50
Nodes (4): jobs, publish, runs-on, timeout-minutes

### Community 178 - "extra_run2"
Cohesion: 0.50
Nodes (4): default, description, required, extra_run2

### Community 179 - "Outcome"
Cohesion: 0.50
Nodes (4): Outcome, copied, pasted, pastedAndCopied

## Knowledge Gaps
- **492 isolated node(s):** `.body`, `.body`, `EventKit`, `unknown`, `granted` (+487 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1121 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **38 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `Hotkey`, `AppKit`, `Phase`, `DictateTab`, `.shootNotch`, `SetupCard`, `NotchPanel`, `ModelStore`, `AppDelegate`, `PillPanel`, `.shootNotch`, `Recorder`?**
  _High betweenness centrality (0.097) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchSettings` (e.g. with `.init()` and `.startReaders()`) actually correct?**
  _`NotchSettings` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.body`, `.body`, `EventKit` to the rest of the system?**
  _492 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `String` be split into smaller, more focused modules?**
  _Cohesion score 0.08879492600422834 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `Hotkey`, `Recorder.kt`, `.render`, `Engine`, `MainActivity.kt`, `TextTask`, `Mics`, `DictationScreen`?**
  _High betweenness centrality (0.075) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **Should `WidgetKind` be split into smaller, more focused modules?**
  _Cohesion score 0.05427547363031234 - nodes in this community are weakly interconnected._