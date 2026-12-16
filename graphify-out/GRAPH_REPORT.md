# Graph Report - dictation-app  (2026-12-16)

## Corpus Check
- 182 files · ~151,801 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 3776 nodes · 7598 edges · 211 communities (163 shown, 48 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 581 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `9e2c1122`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- String
- HotkeyChoice
- MessagesReader
- DictationFormatter
- steps
- DockView
- SystemControls
- MainActivity.kt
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
- CardLabel
- NotchSettings
- steps
- Engine
- with
- ModelStore
- DockWidgetPopup
- ScreenshotTest.kt
- DockController
- Recorder
- String
- HistoryEntry
- Recorder.kt
- PillModel
- DockMiniWidgets.swift
- NotchMotion
- steps
- DockController
- View
- graph.yml
- build-engine.sh
- .missingNumbers
- dictllm.c
- ModelHost
- View
- rewrite-retry-eval.yml
- steps
- AppKit
- BarsView
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- OpenDelay
- DockSettings
- NotchPanel
- Nook for Mac
- Package.swift
- DockModel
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
- DockHider
- json
- Layers
- GlowView
- DockMiniParts.swift
- NookTimer
- NextMeeting
- like_eval.py
- DockController
- with
- inputs
- .body
- rewrite-train.yml
- gen_rewrites.py
- json
- Dictator
- Leftovers
- SetupCard
- BrightnessKeys
- with
- build.yml
- jobs
- .report
- .render
- publish
- SettingsPage
- on
- write
- .swiftlint.yml
- env
- WidgetHost
- FileTray
- env
- DockOptions
- .isRequest
- DictationWidget
- AppSettings
- test_helper.py
- Ear
- CameraView
- DictationScreen
- Flash
- Mics
- ToolsTab.swift
- StripView
- WidgetSettings
- .format
- Updater
- ToolsTab.swift
- Mic
- DictationText
- Type
- ClipboardCard
- HistoryTools.kt
- ClipboardCard
- Palette
- CalendarWidget
- .body
- Accent
- DictationText
- with
- RecorderError
- NotchMask
- MusicCard
- Tab
- Hotkey
- WorldClockWidget
- CustomAccentPicker
- StatusStrip
- GlowStrength
- TextTask
- Kind
- RecorderError
- Catcher
- .fix
- DictationPlace
- ControlCard
- View
- Command
- MiniDiscord
- NowPlaying
- Motion
- WidgetSize
- Equatable
- Pane
- Kind
- Mode
- Flash
- SettingsTab
- Tab
- DiscordVoiceTile
- Identifiable
- Foundation
- DockIcon
- DockIcons
- XCTestCase
- LevelEar
- Snippets
- Pane
- .body
- publish-look
- Style
- EngineError
- Haptics
- Preferred
- with
- WidgetHeader
- NotchGeometry
- Task
- StatusButtonStyle
- OtherCopies
- make-signing-key.sh
- GlassFill
- Command
- ControlsPanel
- FocusLog
- MiniMeeting
- build-llm.sh
- bundle.sh
- CleanupGuardTests
- Page
- .sync
- LevelEar
- NoteMirror
- .now

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 65 edges
2. `NotchModel` - 58 edges
3. `WidgetKind` - 43 edges
4. `Dictator` - 43 edges
5. `ModelStore` - 40 edges
6. `NowPlaying` - 39 edges
7. `DictationScreen` - 38 edges
8. `MainActivity` - 38 edges
9. `LLM` - 36 edges
10. `MenuReader` - 35 edges

## Surprising Connections (you probably didn't know these)
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `House UI checklist` --references--> `DS`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `House UI checklist` --references--> `HangingQuote`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `The rules` --references--> `HangingQuote`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `Layers` --references--> `SettingsTab`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/SettingsTab.swift

## Import Cycles
- None detected.

## Communities (211 total, 48 thin omitted)

### Community 0 - "String"
Cohesion: 0.18
Nodes (7): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry

### Community 1 - "HotkeyChoice"
Cohesion: 0.08
Nodes (24): .body, WidgetBoard, .available, WidgetKind, battery, .blurb, calendar, capture (+16 more)

### Community 2 - "MessagesReader"
Cohesion: 0.08
Nodes (14): MessagesReader, Access, granted, needed, unknown, .folder, Message, MessagesWidget (+6 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "DockView"
Cohesion: 0.12
Nodes (18): DockOutline, DockTrash, DockView, .attached, .body, .divider, .flare, .glass (+10 more)

### Community 6 - "SystemControls"
Cohesion: 0.15
Nodes (6): .sound, SystemControls, .canSetBluetooth, Device, .id, Output

### Community 8 - "Ui.kt"
Cohesion: 0.07
Nodes (25): afterTextChanged(), TextWatcher, ButtonKind, FILLED, OUTLINED, TEXT, TONAL, face() (+17 more)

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
Cohesion: 0.11
Nodes (5): Download, Engine, Result, MainActivity, Listener

### Community 16 - "DictationFormatter"
Cohesion: 0.10
Nodes (22): DictationFormatter, Command, Config, Kind, dash, join, mark, newline (+14 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (40): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+32 more)

### Community 18 - "LLM"
Cohesion: 0.08
Nodes (14): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, LLMError, .errorDescription (+6 more)

### Community 19 - "DiscordControl"
Cohesion: 0.10
Nodes (4): AppDelegate, LoginItem, .isOn, MicWatcher

### Community 20 - "Test"
Cohesion: 0.06
Nodes (12): Snippets, Entry, CommonWords, NameFixer, Piece, WordLearner, Suggestion, CleanupGuardTest (+4 more)

### Community 21 - "CardLabel"
Cohesion: 0.12
Nodes (16): .body, .body, BatteryCard, .body, CardLabel, .body, MeetingCard, .body (+8 more)

### Community 22 - "NotchSettings"
Cohesion: 0.07
Nodes (26): NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch, .glassOpacity, .haptics (+18 more)

### Community 23 - "steps"
Cohesion: 0.22
Nodes (16): steps, GH_REPO, GH_TOKEN, SIGNING_P12_BASE64, SIGNING_P12_PASSWORD, steps, steps, steps (+8 more)

### Community 24 - "Engine"
Cohesion: 0.10
Nodes (7): Engine, API, .hostName, .isLoaded, .isLoadedNow, .residentBytes, Result

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (15): CryptoKit, .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL (+7 more)

### Community 27 - "DockWidgetPopup"
Cohesion: 0.11
Nodes (16): DockWidgetList, .body, .ordered, DockWidgetPanel, .body, DockWidgetPopup, DockWidgetTile, .body (+8 more)

### Community 29 - "DockController"
Cohesion: 0.16
Nodes (9): FocusExtrasRows, HomeSizeSection, .body, NoteVaultSection, .body, WidgetListSection, .ordered, WidgetOptions (+1 more)

### Community 30 - "Recorder"
Cohesion: 0.13
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "String"
Cohesion: 0.17
Nodes (8): CleanupGuard, Re, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 32 - "HistoryEntry"
Cohesion: 0.05
Nodes (19): History, .stats, .url, HistoryEntry, HistoryRow, .body, .meta, .split (+11 more)

### Community 33 - "Recorder.kt"
Cohesion: 0.10
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "PillModel"
Cohesion: 0.08
Nodes (24): .body, .keySymbol, .body, .leftEar, .peek, KeyCap, .body, PillModel (+16 more)

### Community 35 - "DockMiniWidgets.swift"
Cohesion: 0.12
Nodes (27): StickyShape, DockMini, .body, DockView, InfoBlock, .body, MiniCalendar, .body (+19 more)

### Community 36 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 37 - "steps"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "DockController"
Cohesion: 0.13
Nodes (10): DockController, .bottomGap, .screen, State, .menuOpen, DockPanel, .canBecomeKey, .canBecomeMain (+2 more)

### Community 39 - "View"
Cohesion: 0.27
Nodes (3): FlowLayout, Row, .body

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "ModelHost"
Cohesion: 0.17
Nodes (5): HostedModel, Entry, FakeModel, .isLoadedNow, ModelHostTests

### Community 45 - "View"
Cohesion: 0.15
Nodes (11): Layers, MainView, .body, SidebarFooter, .body, .dot, .line, NotchDictationTab (+3 more)

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.12
Nodes (14): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, name, on (+6 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "AppKit"
Cohesion: 0.11
Nodes (11): AppKit, ApplicationServices, AVFoundation, Combine, EventKit, MenuBarHider, .isHidden, cover() (+3 more)

### Community 49 - "BarsView"
Cohesion: 0.14
Nodes (5): BreathingGlow, MusicBars, BarsView, .intrinsicContentSize, VisualEffect

### Community 50 - "DictateTab"
Cohesion: 0.17
Nodes (7): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount, Tip

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.08
Nodes (18): .item, MenuItem, MenuReader, .query, Status, loading, noAccess, noMenus (+10 more)

### Community 53 - "NotchModel"
Cohesion: 0.09
Nodes (10): NotchModel, .earWidth, .sharesMusic, .showsEars, .showsMusic, .showsPeek, .showsTimer, .order (+2 more)

### Community 54 - "train.py"
Cohesion: 0.14
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 56 - "DockSettings"
Cohesion: 0.06
Nodes (32): DockSettings, .discordVoice, .effectiveOpacity, .effectiveStyle, .enabled, .glassOpacity, .glow, .hideSystemDock (+24 more)

### Community 57 - "NotchPanel"
Cohesion: 0.09
Nodes (4): FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain

### Community 60 - "DockModel"
Cohesion: 0.19
Nodes (4): DockModel, Item, .openDiscord, .trashURL

### Community 61 - ".report"
Cohesion: 0.20
Nodes (6): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens

### Community 62 - "publish"
Cohesion: 0.17
Nodes (12): publish, publish-look, permissions, contents, if, if, needs, permissions (+4 more)

### Community 65 - "on"
Cohesion: 0.17
Nodes (12): runner, on, pull_request, push, workflow_dispatch, paths, branches, paths (+4 more)

### Community 66 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 67 - "SettingsActivity"
Cohesion: 0.10
Nodes (5): SettingsActivity, Listener, Page, SettingsScreen, TestActions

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
Cohesion: 0.10
Nodes (25): .body, ClosedNotch, .musicEars, .musicShared, .rightEar, .timerEars, CoverArt, .body (+17 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "DockView"
Cohesion: 0.14
Nodes (5): Leftovers, Item, Scan, Mover, .realBundleURL

### Community 74 - "ClipboardHistory"
Cohesion: 0.13
Nodes (6): ClipboardHistory, Clip, NookData, .folder, ClipRow, .body

### Community 75 - "DockHider"
Cohesion: 0.12
Nodes (5): DockHider, .isHidden, .snapshotURL, Log, os

### Community 76 - "json"
Cohesion: 0.13
Nodes (4): rows(), area(), main(), note_names()

### Community 77 - "Layers"
Cohesion: 0.13
Nodes (11): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value (+3 more)

### Community 78 - "GlowView"
Cohesion: 0.15
Nodes (10): GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion, .sparkWidth (+2 more)

### Community 79 - "DockMiniParts.swift"
Cohesion: 0.13
Nodes (18): BatteryGlyph, .body, CoffeeCup, .body, CupShape, DockLook, dockMinutes(), GaugeRing (+10 more)

### Community 80 - "NookTimer"
Cohesion: 0.12
Nodes (12): NookTimer, .isActive, .isRunning, Kind, focus, .icon, rest, timer (+4 more)

### Community 81 - "NextMeeting"
Cohesion: 0.11
Nodes (6): NextMeeting, Access, denied, granted, unknown, Meeting

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "DockController"
Cohesion: 0.29
Nodes (6): Command, next, pause, play, previous, toggle

### Community 84 - "with"
Cohesion: 0.06
Nodes (44): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+36 more)

### Community 85 - "inputs"
Cohesion: 0.11
Nodes (18): default, description, required, default, description, required, extra_run, extra_run2 (+10 more)

### Community 86 - ".body"
Cohesion: 0.13
Nodes (12): .body, BatteryBadge, .body, BluetoothGlyph, .body, ClockText, .body, .body (+4 more)

### Community 87 - "rewrite-train.yml"
Cohesion: 0.13
Nodes (14): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, name, on (+6 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "json"
Cohesion: 0.25
Nodes (8): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request()

### Community 90 - "Dictator"
Cohesion: 0.15
Nodes (4): Dictator, PillPanel, .canBecomeKey, .canBecomeMain

### Community 91 - "Leftovers"
Cohesion: 0.14
Nodes (4): FolderWatch, ScreenshotShelf, .folder, XAttr

### Community 92 - "SetupCard"
Cohesion: 0.15
Nodes (9): TimeLeft, .textModelStatus, SetupCard, .allSet, .doneCount, .downloadFraction, .modelDetail, StepRow (+1 more)

### Community 93 - "BrightnessKeys"
Cohesion: 0.15
Nodes (4): CoreGraphics, BrightnessKeys, Screen, .builtIn

### Community 94 - "with"
Cohesion: 0.25
Nodes (8): with, distribution, gradle-version, if-no-files-found, java-version, key, name, path

### Community 95 - "build.yml"
Cohesion: 0.29
Nodes (5): concurrency, cancel-in-progress, group, name, build-android.sh script

### Community 96 - "jobs"
Cohesion: 0.29
Nodes (7): runs-on, timeout-minutes, jobs, build, text-helper, runs-on, timeout-minutes

### Community 98 - ".render"
Cohesion: 0.29
Nodes (5): History, Entry, HistoryActivity, dp(), rounded()

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "SettingsPage"
Cohesion: 0.17
Nodes (12): SettingsPage, closed, dictation, dock, extras, general, home, menuBar (+4 more)

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 102 - "write"
Cohesion: 0.13
Nodes (15): jobs, judge, write, needs, runs-on, timeout-minutes, mode, flag (+7 more)

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - "WidgetHost"
Cohesion: 0.43
Nodes (4): WidgetHost, dock, .gap, notch

### Community 106 - "FileTray"
Cohesion: 0.26
Nodes (5): FileTray, Item, .body, FileTile, .body

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 110 - "DictationWidget"
Cohesion: 0.15
Nodes (7): DictationWidget, .body, .last, .status, NotchActions, NotchSettings, TrayWidget

### Community 111 - "AppSettings"
Cohesion: 0.07
Nodes (27): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+19 more)

### Community 112 - "test_helper.py"
Cohesion: 0.47
Nodes (3): ask(), prompt(), read_line()

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 116 - "CameraView"
Cohesion: 0.20
Nodes (4): CameraPreview, CameraView, MirrorCard, .body

### Community 117 - "DictationScreen"
Cohesion: 0.06
Nodes (7): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN

### Community 120 - "Flash"
Cohesion: 0.22
Nodes (7): Flash, charging, level, lowBattery, newMessage, notice, timerDone

### Community 122 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 125 - "ToolsTab.swift"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "StripView"
Cohesion: 0.16
Nodes (7): .body, WeatherReader, .fahrenheit, Report, WeatherWidget, .body, .pickPlace

### Community 127 - "WidgetSettings"
Cohesion: 0.18
Nodes (14): WidgetSettings, .calendarDots, .capture, CaptureTarget, appleNotes, .id, obsidian, .title (+6 more)

### Community 130 - ".format"
Cohesion: 0.16
Nodes (9): Apps, NookCommand, focus, music, .notice, open, stopTimer, timer (+1 more)

### Community 131 - "Updater"
Cohesion: 0.07
Nodes (22): .body, .detail, UpdateCheck, Updater, .automatic, Build, .currentBuild, State (+14 more)

### Community 132 - "ToolsTab.swift"
Cohesion: 0.13
Nodes (18): NookNotes, .note, .openCount, Saved, Todo, NoteCard, .body, NoteEditor (+10 more)

### Community 134 - "DictationText"
Cohesion: 0.24
Nodes (3): DictationText, LLMCheck, XCTest

### Community 136 - "ClipboardCard"
Cohesion: 0.31
Nodes (7): ClipboardCard, .body, FilesCard, .dropHint, TrayTab, .body, .body

### Community 137 - "HistoryTools.kt"
Cohesion: 0.21
Nodes (3): HistoryTools, Item, Stats

### Community 138 - "ClipboardCard"
Cohesion: 0.10
Nodes (15): FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder, .focusRounds (+7 more)

### Community 139 - "Palette"
Cohesion: 0.07
Nodes (19): divider(), FlowRow, hangQuote(), LevelMeter, Palette, RecordButton, Mode, DISABLED (+11 more)

### Community 140 - "CalendarWidget"
Cohesion: 0.27
Nodes (3): CalendarWidget, .body, .calendar

### Community 141 - ".body"
Cohesion: 0.20
Nodes (3): Permissions, .micStatus, .body

### Community 142 - "Accent"
Cohesion: 0.08
Nodes (23): Accent, blue, .color, custom, graphite, green, .id, orange (+15 more)

### Community 143 - "DictationText"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 144 - "with"
Cohesion: 0.21
Nodes (12): steps, if, name, run, uses, with, key, merge-multiple (+4 more)

### Community 148 - "MusicCard"
Cohesion: 0.27
Nodes (4): ControlButton, .body, MusicCard, .body

### Community 149 - "Tab"
Cohesion: 0.15
Nodes (5): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol

### Community 150 - "Hotkey"
Cohesion: 0.13
Nodes (30): ExtrasOptions, .body, AccentSwatches, .body, ClosedOptions, .body, ClosedPreview, EarPicker (+22 more)

### Community 151 - "WorldClockWidget"
Cohesion: 0.31
Nodes (3): WorldClockWidget, .addMenu, .body

### Community 153 - "StatusStrip"
Cohesion: 0.33
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 154 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 155 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 156 - "Kind"
Cohesion: 0.23
Nodes (3): NookField, .question, .body

### Community 157 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 161 - "ControlCard"
Cohesion: 0.29
Nodes (6): ControlCard, DeviceRow, .body, OutputRow, .body, RowButtonStyle

### Community 162 - "View"
Cohesion: 0.11
Nodes (7): AdaptiveLabelStyle, DS, HangingQuote, .body, HoverGrow, View, .body

### Community 163 - "Command"
Cohesion: 0.18
Nodes (7): DiscordKeys, .appURL, .running, DiscordWidget, .body, .count, DockBadge

### Community 164 - "MiniDiscord"
Cohesion: 0.17
Nodes (8): PreviewRow, .body, MiniBattery, .body, MiniDiscord, .body, MiniTimer, .body

### Community 165 - "NowPlaying"
Cohesion: 0.16
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 166 - "Motion"
Cohesion: 0.20
Nodes (10): Motion, bars, breathe, .detail, .glows, .id, off, pulse (+2 more)

### Community 167 - "WidgetSize"
Cohesion: 0.18
Nodes (12): .widgetSizes, .body, WidgetSize, .factor, .id, large, .letter, medium (+4 more)

### Community 168 - "Equatable"
Cohesion: 0.31
Nodes (3): Snippets, Entry, SnippetsTests

### Community 169 - "Pane"
Cohesion: 0.14
Nodes (12): env, TAG, TRAIN_RUN, jobs, publish, name, permissions, actions (+4 more)

### Community 170 - "Kind"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 172 - "Flash"
Cohesion: 0.19
Nodes (10): HomeTab, .body, EditStrip, .body, TileDrop, WidgetBoardView, .addButton, .body (+2 more)

### Community 173 - "SettingsTab"
Cohesion: 0.28
Nodes (4): LevelBar, .body, SettingsTab, .body

### Community 174 - "Tab"
Cohesion: 0.17
Nodes (10): Tab, dictation, home, .icon, .id, menus, settings, .size (+2 more)

### Community 175 - "DiscordVoiceTile"
Cohesion: 0.27
Nodes (5): DockNameTag, .body, DiscordVoiceTile, .body, .hoverText

### Community 176 - "Identifiable"
Cohesion: 0.06
Nodes (36): FocusLength, .id, long, .rest, short, .title, .work, HapticStrength (+28 more)

### Community 177 - "Foundation"
Cohesion: 0.15
Nodes (6): AudioToolbox, CoreAudio, CoreWLAN, Foundation, IOBluetooth, Demo

### Community 180 - "XCTestCase"
Cohesion: 0.22
Nodes (3): LiveText, LiveTextTests, FormatterNamesTests

### Community 181 - "LevelEar"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 183 - "Pane"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

### Community 184 - ".body"
Cohesion: 0.32
Nodes (5): BatteryWidget, MusicWidget, .body, WidgetView, .body

### Community 185 - "publish-look"
Cohesion: 0.19
Nodes (5): ImageIO, TrackProgress, .body, Track, trackTime()

### Community 186 - "Style"
Cohesion: 0.27
Nodes (7): PageHeader, .body, Panel, Token, .body, .body, .body

### Community 187 - "EngineError"
Cohesion: 0.29
Nodes (7): EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed

### Community 189 - "Preferred"
Cohesion: 0.40
Nodes (5): Preferred, .id, spotify, system, .title

### Community 190 - "with"
Cohesion: 0.40
Nodes (5): with, if-no-files-found, key, name, path

### Community 193 - "NotchGeometry"
Cohesion: 0.29
Nodes (3): NotchGeometry, .summary, .screenFrame

### Community 194 - "Task"
Cohesion: 0.14
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 198 - "GlassFill"
Cohesion: 0.11
Nodes (18): AppKitGlass, BottomRounded, FrostedBlur, .body, GlassFill, .body, .edgeLight, .k (+10 more)

### Community 199 - "Command"
Cohesion: 0.29
Nodes (6): Command, next, pause, play, previous, toggle

### Community 201 - "ControlsPanel"
Cohesion: 0.23
Nodes (8): ControlsPanel, .bluetooth, .body, .power, .wifi, .wifiIcon, PaneLink, .body

### Community 202 - "FocusLog"
Cohesion: 0.09
Nodes (12): FocusDND, FocusLog, Entry, .folder, .today, .todayMinutes, FocusRounds, .inSession (+4 more)

### Community 205 - "MiniMeeting"
Cohesion: 0.33
Nodes (4): DateBlock, .body, MiniMeeting, .body

### Community 213 - "Page"
Cohesion: 0.25
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

### Community 219 - "NoteMirror"
Cohesion: 0.33
Nodes (3): NoteMirror, .lastWrite, .url

## Knowledge Gaps
- **603 isolated node(s):** `.dockUnits`, `.body`, `.body`, `.entry`, `battery` (+598 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1326 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **48 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `DictationPlace`, `ToolsTab.swift`, `FocusLog`, `View`, `DictationWidget`, `DictationText`, `DictateTab`, `DiscordControl`, `Tab`, `NotchPanel`, `ModelStore`, `DockWidgetPopup`, `Kind`, `.report`, `Recorder`, `WidgetHeader`?**
  _High betweenness centrality (0.105) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.dockUnits`, `.body`, `.body` to the rest of the system?**
  _603 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `HotkeyChoice` be split into smaller, more focused modules?**
  _Cohesion score 0.07657657657657657 - nodes in this community are weakly interconnected._
- **Why does `AppKit` connect `AppKit` to `.format`, `Updater`, `ToolsTab.swift`, `DockView`, `MessagesReader`, `ClipboardCard`, `NookDriver.swift`, `NotchMask`, `CardLabel`, `Hotkey`, `DockWidgetPopup`, `DictationPlace`, `View`, `DockMiniWidgets.swift`, `PillModel`, `DockController`, `Flash`, `Foundation`, `MenuReader`, `DockSettings`, `NotchPanel`, `publish-look`, `.body`, `Haptics`, `.report`, `SpotifyReader`, `OtherCopies`, `GlassFill`, `NotchView.swift`, `DockView`, `FocusLog`, `DockHider`, `ClipboardHistory`, `DockMiniParts.swift`, `Dictator`, `NoteMirror`, `BrightnessKeys`, `DockOptions`, `DictationWidget`, `AppSettings`?**
  _High betweenness centrality (0.082) - this node is a cross-community bridge._
- **Should `MessagesReader` be split into smaller, more focused modules?**
  _Cohesion score 0.08246225319396051 - nodes in this community are weakly interconnected._
- **Why does `Log` connect `DockHider` to `HistoryEntry`, `ClipboardHistory`, `Engine`, `ModelStore`, `DockModel`, `String`?**
  _High betweenness centrality (0.081) - this node is a cross-community bridge._