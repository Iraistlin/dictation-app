# Graph Report - dictation-app  (2026-12-16)

## Corpus Check
- 167 files · ~135,901 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 3361 nodes · 6639 edges · 192 communities (139 shown, 53 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 492 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `888adf91`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- String
- HotkeyChoice
- DictationScreen
- DictationFormatter
- steps
- DockView
- SystemControls
- Ui.kt
- Dictation
- How Zach actually dictates
- What the Mac version can reuse
- MainActivity
- DictationFormatter
- NookDriver.swift
- LLM
- DiscordControl
- Test
- View
- NotchSettings
- steps
- Engine
- with
- ModelStore
- AppDelegate
- ScreenshotTest.kt
- DockController
- Recorder
- String
- HistoryEntry
- Recorder.kt
- PillModel
- DockSettings
- NotchMotion
- steps
- Task
- DS
- graph.yml
- build-engine.sh
- .missingNumbers
- dictllm.c
- FakeModel
- NookTimer
- rewrite-retry-eval.yml
- steps
- StatusButtonStyle
- AppKit
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- OpenDelay
- Equatable
- NotchPanel
- Nook for Mac
- Package.swift
- BatteryState
- .report
- publish
- SpotifyReader
- on
- cleanup_eval.py
- SettingsActivity
- re
- env
- jobs
- NotchView.swift
- Side by side: our app vs Wispr Flow vs Eloquent
- DockView
- ClipboardHistory
- TextModel
- os
- DockModel
- GlowView
- BarsView
- FileTray
- NextMeeting
- like_eval.py
- DockController
- with
- inputs
- DictationText
- rewrite-train.yml
- gen_rewrites.py
- json
- Dictator
- EdgeStrip
- Motion
- TextModel
- with
- build.yml
- jobs
- steps
- .render
- publish
- House UI checklist
- on
- Engine
- .swiftlint.yml
- env
- View
- .body
- env
- WidgetSettings
- .isRequest
- DictationWidget
- AppSettings
- test_helper.py
- Ear
- SettingsScreen.kt
- DictationScreen
- NotchMask
- Mics
- CleanupGuard
- StripView
- FileTray
- LLMError
- Updater
- ToolsTab.swift
- BarsView
- CameraView
- Type
- Tone
- .entries
- ClipboardCard
- Palette
- PlacedGlass
- .body
- Accent
- TextTask
- Haptics
- FlowLayout
- GlassFill
- Kind
- Tab
- Hotkey
- XCTestCase
- HistoryTools.kt
- ControlCard
- GlowStrength
- Tab
- DockIcon
- Type
- Catcher
- DockIcons
- .entries
- RewriteCheck
- Track
- NowPlaying
- CaseIterable
- NowPlaying
- Identifiable
- Pane
- Kind
- TextTasksTest
- NextMeeting
- env
- AVFoundation
- train
- NSView
- .now
- Page
- EngineError
- ControlsPanel
- TextWatcher
- Snippets
- .onCreate
- ActiveWindow
- publish-look
- .sound
- build-llm.sh
- bundle.sh
- ButtonKind
- VisualEffect
- Listener

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 98 edges
2. `NotchModel` - 57 edges
3. `WidgetKind` - 41 edges
4. `DictationScreen` - 38 edges
5. `MainActivity` - 38 edges
6. `ModelStore` - 38 edges
7. `Dictator` - 38 edges
8. `NowPlaying` - 37 edges
9. `LLM` - 36 edges
10. `MenuReader` - 35 edges

## Surprising Connections (you probably didn't know these)
- `One component system, every state` --references--> `Panel`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Components.swift
- `Adding things` --references--> `HostedModel`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `Known gaps` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `Layers` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `House UI checklist` --references--> `Palette`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (192 total, 53 thin omitted)

### Community 0 - "String"
Cohesion: 0.14
Nodes (7): CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "HotkeyChoice"
Cohesion: 0.05
Nodes (40): CoreGraphics, WidgetBoard, .available, EditStrip, .body, TileDrop, WidgetBoardView, .body (+32 more)

### Community 2 - "DictationScreen"
Cohesion: 0.09
Nodes (13): MessagesReader, Access, granted, needed, unknown, .folder, Message, MessagesWidget (+5 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "DockView"
Cohesion: 0.13
Nodes (15): jobs, judge, write, needs, runs-on, timeout-minutes, mode, flag (+7 more)

### Community 6 - "SystemControls"
Cohesion: 0.17
Nodes (6): .bluetooth, SystemControls, .canSetBluetooth, Device, .id, Output

### Community 8 - "Ui.kt"
Cohesion: 0.13
Nodes (12): afterTextChanged(), divider(), dp(), face(), iconButton(), label(), oval(), pill() (+4 more)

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

### Community 17 - "NookDriver.swift"
Cohesion: 0.15
Nodes (37): act(), alive(), all(), attr(), chips(), click(), clickThrough(), closeNotch() (+29 more)

### Community 18 - "LLM"
Cohesion: 0.10
Nodes (8): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, .modelURL, .residentBytes

### Community 20 - "Test"
Cohesion: 0.07
Nodes (10): CommonWords, NameFixer, Piece, WordLearner, Suggestion, CleanupGuardTest, HistoryToolsTest, NameFixerTest (+2 more)

### Community 21 - "View"
Cohesion: 0.11
Nodes (23): BatteryCard, .body, CardLabel, .body, ControlButton, .body, HomeTab, MeetingCard (+15 more)

### Community 22 - "NotchSettings"
Cohesion: 0.05
Nodes (51): NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch, .glassOpacity, .haptics (+43 more)

### Community 23 - "steps"
Cohesion: 0.23
Nodes (16): steps, steps, steps, steps, continue-on-error, id, if, name (+8 more)

### Community 24 - "Engine"
Cohesion: 0.10
Nodes (7): Engine, API, .hostName, .isLoaded, .isLoadedNow, .residentBytes, Result

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (14): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+6 more)

### Community 27 - "AppDelegate"
Cohesion: 0.05
Nodes (10): AppDelegate, LoginItem, .isOn, MicWatcher, Leftovers, Item, Scan, Mover (+2 more)

### Community 30 - "Recorder"
Cohesion: 0.09
Nodes (9): Recorder, .isRecording, Link, .peakLevel, RecorderError, .errorDescription, noMic, startFailed (+1 more)

### Community 31 - "String"
Cohesion: 0.22
Nodes (7): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 32 - "HistoryEntry"
Cohesion: 0.05
Nodes (20): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+12 more)

### Community 33 - "Recorder.kt"
Cohesion: 0.10
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "PillModel"
Cohesion: 0.09
Nodes (21): .keySymbol, .leftEar, .peek, KeyCap, .body, Phase, hidden, listening (+13 more)

### Community 35 - "DockSettings"
Cohesion: 0.05
Nodes (33): DockOptions, .body, DockSettings, .effectiveOpacity, .effectiveStyle, .enabled, .glassOpacity, .glow (+25 more)

### Community 36 - "NotchMotion"
Cohesion: 0.17
Nodes (6): EasedBubble, NotchMotion, .grow, .openIn, .openOut, .body

### Community 37 - "steps"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "Task"
Cohesion: 0.14
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "FakeModel"
Cohesion: 0.16
Nodes (5): HostedModel, Entry, FakeModel, .isLoadedNow, ModelHostTests

### Community 45 - "NookTimer"
Cohesion: 0.12
Nodes (11): NookTimer, .isActive, .isRunning, Kind, focus, .icon, rest, timer (+3 more)

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.12
Nodes (14): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, name, on (+6 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 49 - "AppKit"
Cohesion: 0.13
Nodes (8): AppKit, ApplicationServices, Combine, EventKit, ImageIO, ServiceManagement, SQLite3, SwiftUI

### Community 50 - "DictateTab"
Cohesion: 0.13
Nodes (9): DictateTab, .askBox, .body, .notesShown, .recording, .usualRewrite, .wordCount, Tip (+1 more)

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.09
Nodes (17): MenuItem, MenuReader, .query, Status, loading, noAccess, noMenus, ready (+9 more)

### Community 53 - "NotchModel"
Cohesion: 0.07
Nodes (24): NotchModel, .earWidth, Flash, charging, lowBattery, newMessage, timerDone, .sharesMusic (+16 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 56 - "Equatable"
Cohesion: 0.26
Nodes (4): .line, Snippets, Entry, SnippetsTests

### Community 57 - "NotchPanel"
Cohesion: 0.07
Nodes (8): .body, NotchGeometry, .summary, FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain, .screenFrame

### Community 60 - "BatteryState"
Cohesion: 0.16
Nodes (8): Phase, idle, .isRecording, recording, working, PillPanel, .canBecomeKey, .canBecomeMain

### Community 62 - "publish"
Cohesion: 0.25
Nodes (8): publish, permissions, contents, if, permissions, needs, permissions, runs-on

### Community 65 - "on"
Cohesion: 0.17
Nodes (12): runner, on, pull_request, push, workflow_dispatch, paths, branches, paths (+4 more)

### Community 66 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 68 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 69 - "env"
Cohesion: 0.18
Nodes (10): concurrency, cancel-in-progress, group, env, CRISPASR_SHA, LLAMA_TAG, LLM_REPO, MODEL_URL (+2 more)

### Community 70 - "jobs"
Cohesion: 0.25
Nodes (8): runs-on, timeout-minutes, jobs, build, look, needs, runs-on, timeout-minutes

### Community 71 - "NotchView.swift"
Cohesion: 0.12
Nodes (18): .body, .rightEar, CoverArt, .body, EarView, .body, .shown, EarWidthKey (+10 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "DockView"
Cohesion: 0.15
Nodes (14): DockTrash, .body, DockView, .body, .divider, .side, Slot, app (+6 more)

### Community 74 - "ClipboardHistory"
Cohesion: 0.16
Nodes (4): ClipboardHistory, Clip, NookData, .folder

### Community 76 - "os"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

### Community 77 - "DockModel"
Cohesion: 0.13
Nodes (11): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value (+3 more)

### Community 78 - "GlowView"
Cohesion: 0.16
Nodes (9): GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion, .sparkWidth (+1 more)

### Community 79 - "BarsView"
Cohesion: 0.18
Nodes (5): .rest, BreathingGlow, MusicBars, BarsView, .intrinsicContentSize

### Community 80 - "FileTray"
Cohesion: 0.24
Nodes (8): ControlCard, DeviceRow, .body, OutputRow, .body, PaneLink, .body, RowButtonStyle

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "DockController"
Cohesion: 0.15
Nodes (7): DockController, .screen, State, .menuOpen, DockPanel, .canBecomeKey, .canBecomeMain

### Community 84 - "with"
Cohesion: 0.06
Nodes (44): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+36 more)

### Community 85 - "inputs"
Cohesion: 0.11
Nodes (18): default, description, required, default, description, required, extra_run, extra_run2 (+10 more)

### Community 86 - "DictationText"
Cohesion: 0.11
Nodes (5): DictationText, Foundation, LLMCheck, Demo, XCTest

### Community 87 - "rewrite-train.yml"
Cohesion: 0.13
Nodes (14): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, name, on (+6 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "json"
Cohesion: 0.26
Nodes (8): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request()

### Community 91 - "EdgeStrip"
Cohesion: 0.12
Nodes (4): ClosureItem, EdgeStrip, .canBecomeKey, StripView

### Community 92 - "Motion"
Cohesion: 0.13
Nodes (13): MenuBarHider, .isHidden, Motion, bars, breathe, .detail, .glows, .id (+5 more)

### Community 93 - "TextModel"
Cohesion: 0.21
Nodes (12): steps, if, name, run, uses, with, key, merge-multiple (+4 more)

### Community 94 - "with"
Cohesion: 0.25
Nodes (8): with, distribution, gradle-version, if-no-files-found, java-version, key, name, path

### Community 95 - "build.yml"
Cohesion: 0.29
Nodes (5): concurrency, cancel-in-progress, group, name, build-android.sh script

### Community 96 - "jobs"
Cohesion: 0.29
Nodes (7): runs-on, timeout-minutes, jobs, build, text-helper, runs-on, timeout-minutes

### Community 97 - "steps"
Cohesion: 0.07
Nodes (26): runs-on, steps, env, BUILD, GH_REPO, GH_TOKEN, RUN_ID, jobs (+18 more)

### Community 98 - ".render"
Cohesion: 0.35
Nodes (3): History, Entry, HistoryActivity

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "House UI checklist"
Cohesion: 0.14
Nodes (11): FlowRow, hangQuote(), LevelMeter, Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched), One component system, every state (+3 more)

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 102 - "Engine"
Cohesion: 0.16
Nodes (3): Download, Engine, Result

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - "View"
Cohesion: 0.09
Nodes (13): PageHeader, .body, Panel, .body, Token, .body, AdaptiveLabelStyle, FlowLayout (+5 more)

### Community 106 - ".body"
Cohesion: 0.15
Nodes (10): .body, BluetoothGlyph, .body, ClockText, .body, .body, SystemStatus, .macOSMajor (+2 more)

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "WidgetSettings"
Cohesion: 0.17
Nodes (15): .body, WidgetSettings, .calendarDots, .capture, CaptureTarget, appleNotes, .id, obsidian (+7 more)

### Community 110 - "DictationWidget"
Cohesion: 0.15
Nodes (8): .body, DictationWidget, .body, .last, .status, NotchActions, WidgetHeader, .body

### Community 111 - "AppSettings"
Cohesion: 0.07
Nodes (27): Layers, MainView, .body, SidebarFooter, .body, .dot, NotchDictationTab, .body (+19 more)

### Community 112 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 120 - "NotchMask"
Cohesion: 0.19
Nodes (6): NotchShape, .animatableData, BottomRounded, .olderGlass, NotchMask, .animatableData

### Community 122 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 125 - "CleanupGuard"
Cohesion: 0.18
Nodes (7): CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL, EMPTY

### Community 126 - "StripView"
Cohesion: 0.18
Nodes (6): WeatherReader, .fahrenheit, Report, WeatherWidget, .body, .pickPlace

### Community 127 - "FileTray"
Cohesion: 0.26
Nodes (5): FileTray, Item, .body, FileTile, .body

### Community 130 - "LLMError"
Cohesion: 0.33
Nodes (6): LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

### Community 131 - "Updater"
Cohesion: 0.06
Nodes (24): UpdateRow, .body, .detail, .title, UpdateCheck, Updater, .automatic, Build (+16 more)

### Community 132 - "ToolsTab.swift"
Cohesion: 0.14
Nodes (17): NookNotes, .note, .openCount, Saved, Todo, NoteCard, .body, NoteEditor (+9 more)

### Community 133 - "BarsView"
Cohesion: 0.33
Nodes (6): FocusLength, .id, long, short, .title, .work

### Community 134 - "CameraView"
Cohesion: 0.22
Nodes (4): CameraPreview, CameraView, MirrorCard, .body

### Community 135 - "Type"
Cohesion: 0.33
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 136 - "Tone"
Cohesion: 0.26
Nodes (5): DiscordWidget, .appURL, .body, .count, DockBadge

### Community 137 - ".entries"
Cohesion: 0.14
Nodes (10): HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode, .label, rightCommand (+2 more)

### Community 138 - "ClipboardCard"
Cohesion: 0.20
Nodes (9): ClipboardCard, .body, ClipRow, .body, FilesCard, .dropHint, TrayTab, .body (+1 more)

### Community 139 - "Palette"
Cohesion: 0.13
Nodes (9): Palette, RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING (+1 more)

### Community 140 - "PlacedGlass"
Cohesion: 0.25
Nodes (3): CalendarWidget, .body, .calendar

### Community 141 - ".body"
Cohesion: 0.11
Nodes (7): Permissions, .micStatus, LevelBar, .body, SettingsTab, .body, .body

### Community 142 - "Accent"
Cohesion: 0.07
Nodes (28): Accent, blue, .color, custom, graphite, green, .id, orange (+20 more)

### Community 143 - "TextTask"
Cohesion: 0.16
Nodes (11): TextTask, CASUAL, CLEANUP, FORMAL, FRIENDLY, INSTRUCT, KEYPOINTS, LONG (+3 more)

### Community 145 - "FlowLayout"
Cohesion: 0.31
Nodes (3): WorldClockWidget, .addMenu, .body

### Community 146 - "GlassFill"
Cohesion: 0.11
Nodes (15): .background, AppKitGlass, FrostedBlur, .body, GlassFill, .body, .edgeLight, .k (+7 more)

### Community 148 - "Kind"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 149 - "Tab"
Cohesion: 0.19
Nodes (5): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol

### Community 151 - "XCTestCase"
Cohesion: 0.14
Nodes (4): LiveText, CleanupGuardTests, LiveTextTests, FormatterNamesTests

### Community 152 - "HistoryTools.kt"
Cohesion: 0.21
Nodes (3): HistoryTools, Item, Stats

### Community 153 - "ControlCard"
Cohesion: 0.29
Nodes (5): done, Capture, CaptureWidget, .body, .status

### Community 154 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 156 - "Tab"
Cohesion: 0.17
Nodes (10): Tab, dictation, home, .icon, .id, menus, settings, .size (+2 more)

### Community 158 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 161 - "DockIcons"
Cohesion: 0.15
Nodes (9): TimeLeft, .textModelStatus, SetupCard, .allSet, .doneCount, .downloadFraction, .modelDetail, StepRow (+1 more)

### Community 164 - "Track"
Cohesion: 0.33
Nodes (3): .body, Track, trackTime()

### Community 165 - "NowPlaying"
Cohesion: 0.07
Nodes (22): NowPlaying, .available, Command, next, pause, play, previous, toggle (+14 more)

### Community 166 - "CaseIterable"
Cohesion: 0.06
Nodes (30): SettingsPage, closed, dictation, dock, general, home, menuBar, notch (+22 more)

### Community 167 - "NowPlaying"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

### Community 168 - "Identifiable"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 169 - "Pane"
Cohesion: 0.14
Nodes (12): env, TAG, TRAIN_RUN, jobs, publish, name, permissions, actions (+4 more)

### Community 170 - "Kind"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 172 - "NextMeeting"
Cohesion: 0.16
Nodes (5): NextMeeting, Access, denied, granted, unknown

### Community 173 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 174 - "AVFoundation"
Cohesion: 0.17
Nodes (7): AudioToolbox, AVFoundation, CoreAudio, CoreWLAN, IOBluetooth, cover(), MediaPlayer

### Community 176 - "NSView"
Cohesion: 0.28
Nodes (3): backdrop(), Housing, Wallpaper

### Community 178 - "Page"
Cohesion: 0.25
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

### Community 179 - "EngineError"
Cohesion: 0.29
Nodes (7): EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed

### Community 180 - "ControlsPanel"
Cohesion: 0.28
Nodes (5): ControlsPanel, .body, .power, .wifi, .wifiIcon

### Community 184 - "ActiveWindow"
Cohesion: 0.33
Nodes (5): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow

### Community 185 - "publish-look"
Cohesion: 0.50
Nodes (4): publish-look, if, needs, runs-on

### Community 189 - "ButtonKind"
Cohesion: 0.40
Nodes (5): ButtonKind, FILLED, OUTLINED, TEXT, TONAL

## Knowledge Gaps
- **529 isolated node(s):** `.screen`, `.canBecomeKey`, `.canBecomeMain`, `.canBecomeKey`, `always` (+524 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1208 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **53 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `.shootNotch`, `.deliver`, `DictationWidget`, `AppSettings`, `DictateTab`, `DockController`, `DictationText`, `Hotkey`, `NotchPanel`, `ModelStore`, `AppDelegate`, `BatteryState`, `.report`, `Recorder`?**
  _High betweenness centrality (0.113) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchSettings` (e.g. with `.init()` and `.startReaders()`) actually correct?**
  _`NotchSettings` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.screen`, `.canBecomeKey`, `.canBecomeMain` to the rest of the system?**
  _529 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `String` be split into smaller, more focused modules?**
  _Cohesion score 0.13793103448275862 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `Recorder.kt`, `.render`, `Engine`, `MainActivity.kt`, `TextModel`, `DictationScreen`, `Hotkey`, `.onCreate`, `Mics`?**
  _High betweenness centrality (0.074) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **Should `HotkeyChoice` be split into smaller, more focused modules?**
  _Cohesion score 0.05427547363031234 - nodes in this community are weakly interconnected._