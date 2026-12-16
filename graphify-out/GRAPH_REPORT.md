# Graph Report - dictation-app  (2026-12-16)

## Corpus Check
- 178 files · ~146,012 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 3647 nodes · 7317 edges · 205 communities (155 shown, 50 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 545 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `ccde946b`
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
- DockWidgetPopup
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
- DockController
- View
- graph.yml
- build-engine.sh
- .missingNumbers
- dictllm.c
- ModelHost
- FocusDND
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
- Equatable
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
- TextTask
- os
- Layers
- GlowView
- Download.kt
- NookTimer
- NextMeeting
- like_eval.py
- DockController
- with
- inputs
- StatusItems.swift
- rewrite-train.yml
- gen_rewrites.py
- json
- Dictator
- Leftovers
- Task
- BrightnessKeys
- with
- build.yml
- jobs
- .report
- .render
- publish
- House UI checklist
- on
- TextModel
- .swiftlint.yml
- env
- .body
- write
- env
- SwiftUI
- .isRequest
- DictationWidget
- AppSettings
- test_helper.py
- Ear
- SettingsScreen.kt
- DictationScreen
- Meeting
- Mics
- ToolsTab.swift
- StripView
- WidgetSettings
- .format
- Updater
- ToolsTab.swift
- ClosedNotch
- DictationText
- Type
- CleanupGuard
- Catcher
- ClipboardCard
- Palette
- FocusLog
- .body
- Accent
- DictationText
- Haptics
- DictationFormatterTests
- GlassFill
- with
- Tab
- Hotkey
- CleanupGuardTests
- done
- ControlCard
- GlowStrength
- TextTask
- Kind
- DictationPlace
- StripView
- WidgetHost
- DictationPlace
- Palette
- Preferred
- Command
- Track
- NowPlaying
- API
- WidgetSize
- .tail
- Pane
- Kind
- Mode
- Flash
- env
- Tab
- DiscordVoiceTile
- PillPanel
- .body
- DockSettings
- DockIcons
- MusicSides
- .rows
- Snippets
- Pane
- StatusStrip
- publish-look
- .sync
- build-llm.sh
- ButtonKind
- Preferred
- FocusRounds
- Snippets
- Identifiable
- LLMError
- CameraView
- HistoryTools.kt
- .now
- Command
- RowButtonStyle
- Status
- FakePlayer.swift
- publish-look
- build-llm.sh
- bundle.sh

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 65 edges
2. `NotchModel` - 58 edges
3. `WidgetKind` - 57 edges
4. `Dictator` - 43 edges
5. `DictationScreen` - 38 edges
6. `MainActivity` - 38 edges
7. `NowPlaying` - 38 edges
8. `ModelStore` - 38 edges
9. `LLM` - 36 edges
10. `MenuReader` - 35 edges

## Surprising Connections (you probably didn't know these)
- `Known gaps` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `One component system, every state` --references--> `Panel`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Components.swift
- `Layers` --references--> `SetupCard`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/SetupCard.swift
- `Layers` --references--> `WordsTab`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/WordsTab.swift
- `Adding things` --references--> `HostedModel`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift

## Import Cycles
- None detected.

## Communities (205 total, 50 thin omitted)

### Community 0 - "String"
Cohesion: 0.12
Nodes (8): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "HotkeyChoice"
Cohesion: 0.09
Nodes (22): WidgetKind, battery, .blurb, calendar, capture, dictation, discord, focusLog (+14 more)

### Community 2 - "MessagesReader"
Cohesion: 0.10
Nodes (13): MessagesReader, Access, granted, needed, unknown, .folder, Message, MessagesWidget (+5 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "DockView"
Cohesion: 0.11
Nodes (20): DockIcon, .body, DockNameTag, .body, DockOutline, DockTrash, DockView, .attached (+12 more)

### Community 6 - "SystemControls"
Cohesion: 0.14
Nodes (6): .body, SystemControls, .canSetBluetooth, Device, .id, Output

### Community 8 - "Ui.kt"
Cohesion: 0.11
Nodes (12): afterTextChanged(), TextWatcher, dp(), face(), iconButton(), label(), oval(), pill() (+4 more)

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
Cohesion: 0.13
Nodes (4): Engine, Result, MainActivity, Listener

### Community 16 - "DictationFormatter"
Cohesion: 0.08
Nodes (25): DictationFormatter, Command, Config, Kind, dash, join, mark, newline (+17 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (40): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+32 more)

### Community 18 - "LLM"
Cohesion: 0.10
Nodes (9): .usualRewrite, LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, .modelURL (+1 more)

### Community 20 - "Test"
Cohesion: 0.07
Nodes (10): CommonWords, NameFixer, Piece, WordLearner, Suggestion, CleanupGuardTest, HistoryToolsTest, NameFixerTest (+2 more)

### Community 21 - "View"
Cohesion: 0.13
Nodes (17): BatteryCard, .body, CardLabel, .body, ControlButton, .body, HomeTab, MeetingCard (+9 more)

### Community 22 - "NotchSettings"
Cohesion: 0.06
Nodes (28): MenuBarHider, .isHidden, NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch (+20 more)

### Community 23 - "steps"
Cohesion: 0.23
Nodes (16): steps, steps, steps, steps, continue-on-error, id, if, name (+8 more)

### Community 24 - "Engine"
Cohesion: 0.10
Nodes (13): Engine, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed (+5 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (14): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+6 more)

### Community 27 - "DockWidgetPopup"
Cohesion: 0.11
Nodes (21): BatteryGlance, .body, DockGlance, .body, DockWidgetPanel, .body, DockWidgetPopup, DockWidgetTile (+13 more)

### Community 29 - "DockController"
Cohesion: 0.16
Nodes (9): NoteMirror, .lastWrite, .url, HomeSizeSection, .body, NoteVaultSection, .body, WidgetOptions (+1 more)

### Community 30 - "Recorder"
Cohesion: 0.09
Nodes (9): Recorder, .isRecording, Link, .peakLevel, RecorderError, .errorDescription, noMic, startFailed (+1 more)

### Community 31 - "String"
Cohesion: 0.14
Nodes (8): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty, CleanupGuardTests

### Community 32 - "HistoryEntry"
Cohesion: 0.05
Nodes (20): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+12 more)

### Community 33 - "Recorder.kt"
Cohesion: 0.10
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "PillModel"
Cohesion: 0.09
Nodes (23): .body, .keySymbol, .leftEar, .peek, KeyCap, .body, PillModel, Phase (+15 more)

### Community 36 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 37 - "steps"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "DockController"
Cohesion: 0.10
Nodes (11): DockController, .bottomGap, .screen, State, .menuOpen, DockPanel, .canBecomeKey, .canBecomeMain (+3 more)

### Community 39 - "View"
Cohesion: 0.09
Nodes (14): PageHeader, .body, Panel, Token, .body, AdaptiveLabelStyle, DS, HangingQuote (+6 more)

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "ModelHost"
Cohesion: 0.10
Nodes (11): Rules that keep it healthy, HostedModel, LockedFlag, .value, ModelHost, Entry, .oneAtATime, NSLock (+3 more)

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.12
Nodes (14): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, name, on (+6 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "AppKit"
Cohesion: 0.09
Nodes (11): AppKit, Combine, EventKit, Foundation, ImageIO, IOKit.ps, LLMCheck, Demo (+3 more)

### Community 49 - "BarsView"
Cohesion: 0.13
Nodes (10): BreathingGlow, .rightEar, EarView, .shown, MusicBars, BarsView, .intrinsicContentSize, TimerText (+2 more)

### Community 50 - "DictateTab"
Cohesion: 0.15
Nodes (7): DictateTab, .askBox, .notesShown, .recording, .wordCount, Tip, .body

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.09
Nodes (12): MenuItem, MenuReader, .query, TopMenu, MenuRow, .body, MenusTab, .body (+4 more)

### Community 53 - "NotchModel"
Cohesion: 0.08
Nodes (16): NotchModel, .earWidth, Flash, charging, level, lowBattery, newMessage, notice (+8 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 56 - "Equatable"
Cohesion: 0.20
Nodes (10): Motion, bars, breathe, .detail, .glows, .id, off, pulse (+2 more)

### Community 57 - "NotchPanel"
Cohesion: 0.07
Nodes (7): NotchGeometry, .summary, FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain, .screenFrame

### Community 60 - "DockModel"
Cohesion: 0.17
Nodes (5): DockModel, Item, .openDiscord, .trashURL, .body

### Community 61 - ".report"
Cohesion: 0.20
Nodes (6): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens

### Community 62 - "publish"
Cohesion: 0.25
Nodes (8): publish, permissions, contents, if, permissions, needs, permissions, runs-on

### Community 65 - "on"
Cohesion: 0.17
Nodes (12): runner, on, pull_request, push, workflow_dispatch, paths, branches, paths (+4 more)

### Community 66 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 67 - "SettingsActivity"
Cohesion: 0.13
Nodes (3): SettingsActivity, Listener, TestActions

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
Cohesion: 0.15
Nodes (12): NotchDictationTab, .body, CoverArt, .body, EarWidthKey, MeasuredWidthKey, NotchChips, .body (+4 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "DockView"
Cohesion: 0.15
Nodes (5): Leftovers, Item, Scan, Mover, .realBundleURL

### Community 74 - "ClipboardHistory"
Cohesion: 0.08
Nodes (18): ClipboardHistory, Clip, FileTray, Item, NookData, .folder, ClipboardCard, .body (+10 more)

### Community 76 - "os"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

### Community 77 - "Layers"
Cohesion: 0.22
Nodes (7): Adding things, Architecture, Checks, Known gaps, Layers, Training, SnippetsTab

### Community 78 - "GlowView"
Cohesion: 0.15
Nodes (10): GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion, .sparkWidth (+2 more)

### Community 80 - "NookTimer"
Cohesion: 0.14
Nodes (11): NookTimer, .isActive, .isRunning, Kind, focus, .icon, timer, .title (+3 more)

### Community 81 - "NextMeeting"
Cohesion: 0.17
Nodes (5): NextMeeting, Access, denied, granted, unknown

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "DockController"
Cohesion: 0.25
Nodes (6): Command, next, pause, play, previous, toggle

### Community 84 - "with"
Cohesion: 0.06
Nodes (44): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+36 more)

### Community 85 - "inputs"
Cohesion: 0.11
Nodes (18): default, description, required, default, description, required, extra_run, extra_run2 (+10 more)

### Community 86 - "StatusItems.swift"
Cohesion: 0.21
Nodes (9): AudioToolbox, CoreAudio, CoreWLAN, MicWatcher, .body, BatteryBadge, .body, ClockText (+1 more)

### Community 87 - "rewrite-train.yml"
Cohesion: 0.13
Nodes (14): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, name, on (+6 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "json"
Cohesion: 0.26
Nodes (8): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request()

### Community 92 - "Task"
Cohesion: 0.13
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 93 - "BrightnessKeys"
Cohesion: 0.17
Nodes (3): BrightnessKeys, Screen, .builtIn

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
Cohesion: 0.35
Nodes (3): History, Entry, HistoryActivity

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "House UI checklist"
Cohesion: 0.17
Nodes (12): SettingsPage, closed, dictation, dock, extras, general, home, menuBar (+4 more)

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - ".body"
Cohesion: 0.10
Nodes (11): FocusLogWidget, .body, .list, NoteWindow, .body, BatteryWidget, MusicWidget, WidgetHeader (+3 more)

### Community 106 - "write"
Cohesion: 0.13
Nodes (15): jobs, judge, write, needs, runs-on, timeout-minutes, mode, flag (+7 more)

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "SwiftUI"
Cohesion: 0.09
Nodes (7): DockOptions, ExtrasOptions, .body, FocusExtrasRows, LevelEar, .body, SwiftUI

### Community 110 - "DictationWidget"
Cohesion: 0.15
Nodes (7): DictationWidget, .body, .last, .status, NotchActions, NotchSettings, TrayWidget

### Community 111 - "AppSettings"
Cohesion: 0.07
Nodes (27): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+19 more)

### Community 112 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 116 - "SettingsScreen.kt"
Cohesion: 0.27
Nodes (3): CalendarWidget, .body, .calendar

### Community 117 - "DictationScreen"
Cohesion: 0.09
Nodes (7): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN

### Community 122 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 125 - "ToolsTab.swift"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "StripView"
Cohesion: 0.18
Nodes (6): WeatherReader, .fahrenheit, Report, WeatherWidget, .body, .pickPlace

### Community 127 - "WidgetSettings"
Cohesion: 0.15
Nodes (12): WidgetSettings, .calendarDots, .capture, .cities, City, .id, .obsidianFolder, Place (+4 more)

### Community 130 - ".format"
Cohesion: 0.18
Nodes (9): Apps, NookCommand, focus, music, .notice, open, stopTimer, timer (+1 more)

### Community 131 - "Updater"
Cohesion: 0.07
Nodes (22): UpdateRow, .body, .detail, .title, Updater, .automatic, Build, .currentBuild (+14 more)

### Community 132 - "ToolsTab.swift"
Cohesion: 0.14
Nodes (16): NookNotes, .note, .openCount, Saved, Todo, NoteCard, .body, NoteEditor (+8 more)

### Community 133 - "ClosedNotch"
Cohesion: 0.16
Nodes (9): ClosedNotch, .body, .musicEars, .musicShared, .timerEars, NotchRoot, .body, .flare (+1 more)

### Community 134 - "DictationText"
Cohesion: 0.12
Nodes (10): AVFoundation, DictationText, MainView, .body, SidebarFooter, .body, .dot, .line (+2 more)

### Community 135 - "Type"
Cohesion: 0.16
Nodes (3): LiveTextTests, FormatterNamesTests, WordLearnerTests

### Community 136 - "CleanupGuard"
Cohesion: 0.22
Nodes (7): CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL, EMPTY

### Community 138 - "ClipboardCard"
Cohesion: 0.10
Nodes (15): FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder, .focusRounds (+7 more)

### Community 139 - "Palette"
Cohesion: 0.16
Nodes (8): RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING, Spring

### Community 140 - "FocusLog"
Cohesion: 0.32
Nodes (5): FocusLog, Entry, .folder, .today, .todayMinutes

### Community 141 - ".body"
Cohesion: 0.13
Nodes (7): LoginItem, .isOn, Permissions, .micStatus, .body, .body, ServiceManagement

### Community 142 - "Accent"
Cohesion: 0.08
Nodes (23): Accent, blue, .color, custom, graphite, green, .id, orange (+15 more)

### Community 143 - "DictationText"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 145 - "DictationFormatterTests"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 146 - "GlassFill"
Cohesion: 0.07
Nodes (21): NotchShape, .animatableData, AppKitGlass, BottomRounded, FrostedBlur, .body, GlassFill, .body (+13 more)

### Community 148 - "with"
Cohesion: 0.21
Nodes (12): steps, if, name, run, uses, with, key, merge-multiple (+4 more)

### Community 149 - "Tab"
Cohesion: 0.18
Nodes (4): BatteryMonitor, BatteryState, .detail, .symbol

### Community 150 - "Hotkey"
Cohesion: 0.11
Nodes (27): AccentSwatches, .body, ClosedOptions, .body, ClosedPreview, .body, EarPicker, .body (+19 more)

### Community 152 - "done"
Cohesion: 0.29
Nodes (4): done, Capture, CaptureWidget, .status

### Community 153 - "ControlCard"
Cohesion: 0.17
Nodes (8): .body, BluetoothGlyph, .body, .body, SystemStatus, .macOSMajor, WiFiBars, .body

### Community 154 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 155 - "TextTask"
Cohesion: 0.10
Nodes (13): RewriteCheck, TextTask, CASUAL, CLEANUP, FORMAL, FRIENDLY, INSTRUCT, KEYPOINTS (+5 more)

### Community 156 - "Kind"
Cohesion: 0.21
Nodes (3): NookField, .question, .body

### Community 157 - "DictationPlace"
Cohesion: 0.29
Nodes (7): DictationPlace, bottom, .detail, .id, notch, pointer, .title

### Community 159 - "WidgetHost"
Cohesion: 0.27
Nodes (5): CoreGraphics, WidgetHost, dock, .gap, notch

### Community 161 - "Palette"
Cohesion: 0.11
Nodes (12): divider(), FlowRow, hangQuote(), LevelMeter, matchSystemBars(), Palette, Before you ship a UI change, House UI checklist (+4 more)

### Community 162 - "Preferred"
Cohesion: 0.11
Nodes (12): TimeLeft, LevelBar, .body, SettingsTab, .textModelStatus, SetupCard, .allSet, .doneCount (+4 more)

### Community 163 - "Command"
Cohesion: 0.15
Nodes (8): ApplicationServices, DiscordKeys, .appURL, .running, DiscordWidget, .body, .count, DockBadge

### Community 164 - "Track"
Cohesion: 0.26
Nodes (3): WidgetBoard, .available, .body

### Community 165 - "NowPlaying"
Cohesion: 0.15
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 167 - "WidgetSize"
Cohesion: 0.15
Nodes (13): .widgetSizes, WidgetSize, .factor, .id, large, .letter, medium, .next (+5 more)

### Community 168 - ".tail"
Cohesion: 0.30
Nodes (11): ControlCard, ControlsPanel, .bluetooth, .power, .sound, .wifi, .wifiIcon, DeviceRow (+3 more)

### Community 169 - "Pane"
Cohesion: 0.14
Nodes (12): env, TAG, TRAIN_RUN, jobs, publish, name, permissions, actions (+4 more)

### Community 170 - "Kind"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 172 - "Flash"
Cohesion: 0.30
Nodes (8): .body, EditStrip, WidgetBoardView, .addButton, .body, .emptyBoard, WidgetTile, UniformTypeIdentifiers

### Community 173 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 174 - "Tab"
Cohesion: 0.18
Nodes (10): Tab, dictation, home, .icon, .id, menus, settings, .size (+2 more)

### Community 175 - "DiscordVoiceTile"
Cohesion: 0.27
Nodes (5): app, DiscordVoiceTile, .body, .hoverText, NotchStyle

### Community 176 - "PillPanel"
Cohesion: 0.31
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

### Community 178 - "DockSettings"
Cohesion: 0.05
Nodes (36): .body, DockSettings, .discordVoice, .effectiveOpacity, .effectiveStyle, .enabled, .glassOpacity, .glow (+28 more)

### Community 180 - "MusicSides"
Cohesion: 0.29
Nodes (7): MusicSides, brief, .detail, .id, share, takeOver, .title

### Community 183 - "Pane"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

### Community 184 - "StatusStrip"
Cohesion: 0.33
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 185 - "publish-look"
Cohesion: 0.31
Nodes (3): .body, Track, trackTime()

### Community 186 - ".sync"
Cohesion: 0.27
Nodes (3): Features, ScreenshotShelf, .folder

### Community 187 - "build-llm.sh"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 188 - "ButtonKind"
Cohesion: 0.40
Nodes (5): ButtonKind, FILLED, OUTLINED, TEXT, TONAL

### Community 189 - "Preferred"
Cohesion: 0.33
Nodes (5): Preferred, .id, spotify, system, .title

### Community 192 - "Identifiable"
Cohesion: 0.06
Nodes (35): Page, dictate, history, .icon, .id, settings, snippets, words (+27 more)

### Community 193 - "LLMError"
Cohesion: 0.33
Nodes (6): LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

### Community 194 - "CameraView"
Cohesion: 0.22
Nodes (4): CameraPreview, CameraView, MirrorCard, .body

### Community 195 - "HistoryTools.kt"
Cohesion: 0.21
Nodes (3): HistoryTools, Item, Stats

### Community 199 - "Command"
Cohesion: 0.33
Nodes (6): Command, next, pause, play, previous, toggle

### Community 201 - "RowButtonStyle"
Cohesion: 0.22
Nodes (4): .body, .body, RowButtonStyle, StatusButtonStyle

### Community 205 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

### Community 207 - "publish-look"
Cohesion: 0.50
Nodes (4): publish-look, if, needs, runs-on

## Knowledge Gaps
- **586 isolated node(s):** `.bottomGap`, `.screen`, `.canBecomeKey`, `.canBecomeMain`, `.canBecomeKey` (+581 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1282 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **50 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `DictationPlace`, `ToolsTab.swift`, `DockController`, `DictationText`, `.body`, `DictationWidget`, `DictationText`, `PillPanel`, `DictateTab`, `DiscordControl`, `done`, `NotchPanel`, `ModelStore`, `DockWidgetPopup`, `Kind`, `.report`, `Recorder`?**
  _High betweenness centrality (0.114) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.bottomGap`, `.screen`, `.canBecomeKey` to the rest of the system?**
  _586 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `String` be split into smaller, more focused modules?**
  _Cohesion score 0.12121212121212122 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `DictationPlace`, `Recorder.kt`, `.render`, `TextModel`, `MainActivity.kt`, `DictationScreen`, `Mics`?**
  _High betweenness centrality (0.071) - this node is a cross-community bridge._
- **Should `HotkeyChoice` be split into smaller, more focused modules?**
  _Cohesion score 0.09090909090909091 - nodes in this community are weakly interconnected._
- **Why does `AppKit` connect `AppKit` to `.format`, `MessagesReader`, `ToolsTab.swift`, `DockView`, `.body`, `Haptics`, `NookDriver.swift`, `GlassFill`, `View`, `NotchSettings`, `Hotkey`, `CleanupGuardTests`, `done`, `DockWidgetPopup`, `Kind`, `WidgetHost`, `DictationPlace`, `PillModel`, `Command`, `DockController`, `View`, `Flash`, `DockSettings`, `DockIcons`, `MenuReader`, `NotchPanel`, `.report`, `SpotifyReader`, `NotchView.swift`, `DockView`, `ClipboardHistory`, `FakePlayer.swift`, `StatusItems.swift`, `.body`, `SwiftUI`, `DictationWidget`, `AppSettings`?**
  _High betweenness centrality (0.068) - this node is a cross-community bridge._