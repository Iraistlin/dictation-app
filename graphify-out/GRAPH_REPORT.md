# Graph Report - dictation-app  (2026-12-16)

## Corpus Check
- 180 files · ~148,586 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 3714 nodes · 7479 edges · 205 communities (154 shown, 51 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 579 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `71086d27`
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
- MiniRow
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
- SettingsScreen.kt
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
- .body
- rewrite-train.yml
- gen_rewrites.py
- json
- Dictator
- Leftovers
- ClosedNotch
- BrightnessKeys
- with
- build.yml
- jobs
- .report
- .render
- publish
- CaseIterable
- on
- teacher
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
- SwiftUI
- Type
- ClipboardCard
- View
- ClipboardCard
- Palette
- CalendarWidget
- .body
- Accent
- DictationText
- TextTask
- RecorderError
- GlassFill
- CleanupGuard
- Tab
- Hotkey
- WorldClockWidget
- CustomAccentPicker
- StatusStrip
- GlowStrength
- TextModel
- Kind
- DictationPlace
- Catcher
- .fix
- DictationPlace
- TextTasksTest
- Preferred
- Command
- RewriteCheck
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
- FocusLength
- Foundation
- Style
- DockIcons
- XCTestCase
- LevelEar
- Snippets
- Pane
- OpenStyle
- publish-look
- Style
- .close
- .load
- Preferred
- train
- NoteEditor
- VisualEffect
- NotchGeometry
- Haptics
- OtherCopies
- StatusButtonStyle
- .sync
- Command
- ControlCard
- FakePlayer.swift
- publish-look
- build-llm.sh
- bundle.sh

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 65 edges
2. `NotchModel` - 58 edges
3. `WidgetKind` - 43 edges
4. `Dictator` - 43 edges
5. `NowPlaying` - 40 edges
6. `DictationScreen` - 38 edges
7. `MainActivity` - 38 edges
8. `ModelStore` - 38 edges
9. `LLM` - 36 edges
10. `MenuReader` - 35 edges

## Surprising Connections (you probably didn't know these)
- `Known gaps` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `Layers` --references--> `SettingsTab`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/SettingsTab.swift
- `House UI checklist` --references--> `Palette`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `RecordButton`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `One component system, every state` --references--> `RecordButton`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (205 total, 51 thin omitted)

### Community 0 - "String"
Cohesion: 0.18
Nodes (7): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry

### Community 1 - "HotkeyChoice"
Cohesion: 0.08
Nodes (23): WidgetBoard, .available, WidgetKind, battery, .blurb, calendar, capture, dictation (+15 more)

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
Cohesion: 0.12
Nodes (17): DockOutline, DockTrash, DockView, .attached, .body, .divider, .flare, .glass (+9 more)

### Community 6 - "SystemControls"
Cohesion: 0.15
Nodes (6): .sound, SystemControls, .canSetBluetooth, Device, .id, Output

### Community 8 - "Ui.kt"
Cohesion: 0.05
Nodes (37): afterTextChanged(), TextWatcher, ButtonKind, FILLED, OUTLINED, TEXT, TONAL, divider() (+29 more)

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
Cohesion: 0.12
Nodes (4): Engine, Result, MainActivity, Listener

### Community 16 - "DictationFormatter"
Cohesion: 0.07
Nodes (30): Status, loading, noAccess, noMenus, ready, DictationFormatter, Command, Config (+22 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (40): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+32 more)

### Community 18 - "LLM"
Cohesion: 0.06
Nodes (29): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, LLMError, .errorDescription (+21 more)

### Community 19 - "DiscordControl"
Cohesion: 0.11
Nodes (3): AppDelegate, LoginItem, .isOn

### Community 20 - "Test"
Cohesion: 0.06
Nodes (15): HistoryTools, Item, Stats, Snippets, Entry, CommonWords, NameFixer, Piece (+7 more)

### Community 21 - "View"
Cohesion: 0.09
Nodes (20): BatteryCard, .body, CardLabel, .body, ControlButton, .body, MeetingCard, .body (+12 more)

### Community 22 - "NotchSettings"
Cohesion: 0.06
Nodes (28): MenuBarHider, .isHidden, NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch (+20 more)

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
Cohesion: 0.10
Nodes (13): ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress, State (+5 more)

### Community 27 - "DockWidgetPopup"
Cohesion: 0.12
Nodes (16): DockWidgetList, .body, .ordered, DockWidgetPanel, .body, DockWidgetPopup, DockWidgetTile, .body (+8 more)

### Community 29 - "DockController"
Cohesion: 0.16
Nodes (8): FocusExtrasRows, HomeSizeSection, .body, NoteVaultSection, .body, WidgetListSection, .ordered, .body

### Community 30 - "Recorder"
Cohesion: 0.08
Nodes (10): Recorder, .isRecording, Link, .peakLevel, RecorderError, .errorDescription, noMic, startFailed (+2 more)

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
Cohesion: 0.08
Nodes (24): .body, .keySymbol, .leftEar, .peek, KeyCap, .body, PillModel, Phase (+16 more)

### Community 35 - "MiniRow"
Cohesion: 0.09
Nodes (38): dockMinutes(), MiniBadge, .body, MiniIcon, .body, MiniRing, .body, MiniRow (+30 more)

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
Cohesion: 0.18
Nodes (3): FlowLayout, Row, HoverGrow

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "ModelHost"
Cohesion: 0.12
Nodes (8): HostedModel, ModelHost, Entry, .oneAtATime, NSLock, FakeModel, .isLoadedNow, ModelHostTests

### Community 45 - "View"
Cohesion: 0.10
Nodes (20): Layers, MainView, .body, Page, dictate, history, .icon, .id (+12 more)

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "AppKit"
Cohesion: 0.12
Nodes (9): AppKit, ApplicationServices, Combine, EventKit, ImageIO, NoteMirror, .lastWrite, .url (+1 more)

### Community 49 - "BarsView"
Cohesion: 0.27
Nodes (3): MusicBars, BarsView, .intrinsicContentSize

### Community 50 - "DictateTab"
Cohesion: 0.16
Nodes (8): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount, Tip, .body

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.10
Nodes (12): MenuItem, MenuReader, .query, TopMenu, MenuRow, .body, MenusTab, .body (+4 more)

### Community 53 - "NotchModel"
Cohesion: 0.10
Nodes (14): NotchModel, .earWidth, .sharesMusic, .showsEars, .showsMusic, .showsPeek, .showsTimer, .order (+6 more)

### Community 54 - "train.py"
Cohesion: 0.15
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
Cohesion: 0.15
Nodes (6): DockModel, Item, .openDiscord, .trashURL, DockIcon, .body

### Community 61 - ".report"
Cohesion: 0.16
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
Cohesion: 0.16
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
Cohesion: 0.18
Nodes (10): CoverArt, .body, EarWidthKey, MeasuredWidthKey, NotchChips, NotchStyle, OpenNotch, .body (+2 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "DockView"
Cohesion: 0.15
Nodes (5): Leftovers, Item, Scan, Mover, .realBundleURL

### Community 74 - "ClipboardHistory"
Cohesion: 0.17
Nodes (4): ClipboardHistory, Clip, ClipRow, .body

### Community 76 - "os"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

### Community 77 - "Layers"
Cohesion: 0.20
Nodes (8): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value

### Community 78 - "GlowView"
Cohesion: 0.13
Nodes (11): BreathingGlow, GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion (+3 more)

### Community 80 - "NookTimer"
Cohesion: 0.05
Nodes (25): .body, FocusDND, FocusLog, Entry, .folder, .today, .todayMinutes, FocusRounds (+17 more)

### Community 81 - "NextMeeting"
Cohesion: 0.11
Nodes (7): .content, NextMeeting, Access, denied, granted, unknown, Meeting

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "DockController"
Cohesion: 0.25
Nodes (6): Command, next, pause, play, previous, toggle

### Community 84 - "with"
Cohesion: 0.14
Nodes (20): steps, RESUME, continue-on-error, env, if, name, run, timeout-minutes (+12 more)

### Community 85 - "inputs"
Cohesion: 0.11
Nodes (18): default, description, required, default, description, required, extra_run, extra_run2 (+10 more)

### Community 86 - ".body"
Cohesion: 0.19
Nodes (7): ClockText, .body, .body, SystemStatus, .macOSMajor, WiFiBars, .body

### Community 87 - "rewrite-train.yml"
Cohesion: 0.12
Nodes (15): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, jobs, name (+7 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "json"
Cohesion: 0.26
Nodes (8): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request()

### Community 90 - "Dictator"
Cohesion: 0.11
Nodes (5): Dictator, .lastRecordingURL, PillPanel, .canBecomeKey, .canBecomeMain

### Community 91 - "Leftovers"
Cohesion: 0.13
Nodes (4): FolderWatch, ScreenshotShelf, .folder, XAttr

### Community 92 - "ClosedNotch"
Cohesion: 0.11
Nodes (15): LevelEar, .body, .body, ClosedNotch, .musicEars, .musicShared, .rightEar, .timerEars (+7 more)

### Community 93 - "BrightnessKeys"
Cohesion: 0.18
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
Cohesion: 0.28
Nodes (3): History, Entry, HistoryActivity

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "CaseIterable"
Cohesion: 0.06
Nodes (33): SettingsPage, closed, dictation, dock, extras, general, home, menuBar (+25 more)

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 102 - "teacher"
Cohesion: 0.12
Nodes (18): name, runs-on, strategy, timeout-minutes, baselines, teacher, model, shard (+10 more)

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - "WidgetHost"
Cohesion: 0.29
Nodes (6): .body, WidgetHost, dock, .gap, notch, WidgetView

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
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 116 - "CameraView"
Cohesion: 0.22
Nodes (4): CameraPreview, CameraView, MirrorCard, .body

### Community 117 - "DictationScreen"
Cohesion: 0.11
Nodes (7): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN

### Community 120 - "Flash"
Cohesion: 0.14
Nodes (7): Flash, charging, level, lowBattery, newMessage, notice, timerDone

### Community 122 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 125 - "ToolsTab.swift"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "StripView"
Cohesion: 0.17
Nodes (7): WeatherReader, .fahrenheit, Report, WeatherWidget, .body, .pickPlace, .body

### Community 127 - "WidgetSettings"
Cohesion: 0.18
Nodes (14): WidgetSettings, .calendarDots, .capture, CaptureTarget, appleNotes, .id, obsidian, .title (+6 more)

### Community 130 - ".format"
Cohesion: 0.16
Nodes (9): Apps, NookCommand, focus, music, .notice, open, stopTimer, timer (+1 more)

### Community 131 - "Updater"
Cohesion: 0.06
Nodes (23): .body, .detail, .body, UpdateCheck, Updater, .automatic, Build, .currentBuild (+15 more)

### Community 132 - "ToolsTab.swift"
Cohesion: 0.15
Nodes (15): NookNotes, .note, .openCount, Saved, Todo, NoteCard, .body, .body (+7 more)

### Community 134 - "SwiftUI"
Cohesion: 0.17
Nodes (5): AVFoundation, DictationText, ServiceManagement, SwiftUI, XCTest

### Community 136 - "ClipboardCard"
Cohesion: 0.31
Nodes (7): ClipboardCard, .body, FilesCard, .dropHint, TrayTab, .body, .body

### Community 137 - "View"
Cohesion: 0.15
Nodes (8): AdaptiveLabelStyle, HangingQuote, .body, View, SidebarFooter, .body, .dot, .line

### Community 138 - "ClipboardCard"
Cohesion: 0.10
Nodes (15): FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder, .focusRounds (+7 more)

### Community 139 - "Palette"
Cohesion: 0.13
Nodes (9): Palette, RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING (+1 more)

### Community 140 - "CalendarWidget"
Cohesion: 0.25
Nodes (3): CalendarWidget, .body, .calendar

### Community 141 - ".body"
Cohesion: 0.11
Nodes (7): Permissions, .micStatus, LevelBar, .body, SettingsTab, .body, .body

### Community 142 - "Accent"
Cohesion: 0.09
Nodes (22): Accent, blue, .color, custom, graphite, green, .id, orange (+14 more)

### Community 143 - "DictationText"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 144 - "TextTask"
Cohesion: 0.15
Nodes (11): TextTask, CASUAL, CLEANUP, FORMAL, FRIENDLY, INSTRUCT, KEYPOINTS, LONG (+3 more)

### Community 146 - "GlassFill"
Cohesion: 0.08
Nodes (19): NotchShape, .animatableData, AppKitGlass, BottomRounded, FrostedBlur, .body, GlassFill, .body (+11 more)

### Community 148 - "CleanupGuard"
Cohesion: 0.22
Nodes (7): CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL, EMPTY

### Community 149 - "Tab"
Cohesion: 0.15
Nodes (5): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol

### Community 150 - "Hotkey"
Cohesion: 0.12
Nodes (32): ExtrasOptions, .body, AccentSwatches, .body, ClosedOptions, .body, ClosedPreview, EarPicker (+24 more)

### Community 151 - "WorldClockWidget"
Cohesion: 0.31
Nodes (3): WorldClockWidget, .addMenu, .body

### Community 153 - "StatusStrip"
Cohesion: 0.33
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 154 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 156 - "Kind"
Cohesion: 0.18
Nodes (6): NookField, FocusLogWidget, .body, .list, .question, .body

### Community 157 - "DictationPlace"
Cohesion: 0.29
Nodes (7): DictationPlace, bottom, .detail, .id, notch, pointer, .title

### Community 162 - "Preferred"
Cohesion: 0.18
Nodes (5): DS, TimeLeft, .body, .textModelStatus, .modelDetail

### Community 163 - "Command"
Cohesion: 0.17
Nodes (7): DiscordKeys, .appURL, .running, DiscordWidget, .body, .count, DockBadge

### Community 165 - "NowPlaying"
Cohesion: 0.15
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 167 - "WidgetSize"
Cohesion: 0.14
Nodes (12): CoreGraphics, .widgetSizes, WidgetSize, .factor, .id, large, .letter, medium (+4 more)

### Community 168 - ".tail"
Cohesion: 0.22
Nodes (8): ControlsPanel, .bluetooth, .body, .power, .wifi, .wifiIcon, PaneLink, .body

### Community 169 - "Pane"
Cohesion: 0.14
Nodes (12): env, TAG, TRAIN_RUN, jobs, publish, name, permissions, actions (+4 more)

### Community 170 - "Kind"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 172 - "Flash"
Cohesion: 0.20
Nodes (9): EditStrip, .body, TileDrop, WidgetBoardView, .addButton, .body, .emptyBoard, WidgetTile (+1 more)

### Community 173 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 174 - "Tab"
Cohesion: 0.17
Nodes (10): Tab, dictation, home, .icon, .id, menus, settings, .size (+2 more)

### Community 175 - "DiscordVoiceTile"
Cohesion: 0.27
Nodes (5): DockNameTag, .body, DiscordVoiceTile, .body, .hoverText

### Community 176 - "FocusLength"
Cohesion: 0.29
Nodes (7): FocusLength, .id, long, .rest, short, .title, .work

### Community 177 - "Foundation"
Cohesion: 0.11
Nodes (7): AudioToolbox, CoreAudio, CoreWLAN, Foundation, IOBluetooth, MicWatcher, Demo

### Community 178 - "Style"
Cohesion: 0.33
Nodes (6): Style, black, .detail, glass, .id, .title

### Community 180 - "XCTestCase"
Cohesion: 0.20
Nodes (3): LiveText, LiveTextTests, FormatterNamesTests

### Community 181 - "LevelEar"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 183 - "Pane"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

### Community 184 - "OpenStyle"
Cohesion: 0.33
Nodes (6): OpenStyle, .detail, hover, .id, peek, .title

### Community 185 - "publish-look"
Cohesion: 0.31
Nodes (3): .body, Track, trackTime()

### Community 186 - "Style"
Cohesion: 0.27
Nodes (7): PageHeader, .body, Panel, Token, .body, .body, .body

### Community 189 - "Preferred"
Cohesion: 0.33
Nodes (5): Preferred, .id, spotify, system, .title

### Community 190 - "train"
Cohesion: 0.40
Nodes (5): train, if, needs, runs-on, timeout-minutes

### Community 191 - "NoteEditor"
Cohesion: 0.47
Nodes (3): NoteEditor, .body, NoteWindow

### Community 193 - "NotchGeometry"
Cohesion: 0.21
Nodes (3): NotchGeometry, .summary, .screenFrame

### Community 199 - "Command"
Cohesion: 0.33
Nodes (6): Command, next, pause, play, previous, toggle

### Community 201 - "ControlCard"
Cohesion: 0.21
Nodes (9): ControlCard, .body, DeviceRow, .body, OutputRow, .body, RowButtonStyle, BluetoothGlyph (+1 more)

### Community 207 - "publish-look"
Cohesion: 0.50
Nodes (4): publish-look, if, needs, runs-on

## Knowledge Gaps
- **596 isolated node(s):** `.bottomGap`, `.screen`, `.canBecomeKey`, `.canBecomeMain`, `.canBecomeKey` (+591 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1302 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **51 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `DictationPlace`, `NotchGeometry`, `ToolsTab.swift`, `View`, `DictationWidget`, `DictationText`, `NookTimer`, `DictateTab`, `DiscordControl`, `Tab`, `DockWidgetPopup`, `Kind`, `.report`, `Recorder`?**
  _High betweenness centrality (0.103) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.bottomGap`, `.screen`, `.canBecomeKey` to the rest of the system?**
  _596 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `HotkeyChoice` be split into smaller, more focused modules?**
  _Cohesion score 0.08235294117647059 - nodes in this community are weakly interconnected._
- **Why does `AppKit` connect `AppKit` to `.format`, `Updater`, `DockView`, `SwiftUI`, `ClipboardCard`, `View`, `NookDriver.swift`, `GlassFill`, `View`, `NotchSettings`, `Hotkey`, `DockWidgetPopup`, `DictationPlace`, `PillModel`, `MiniRow`, `Command`, `DockController`, `WidgetSize`, `Flash`, `Foundation`, `MenuReader`, `DockSettings`, `NotchPanel`, `.load`, `.report`, `SpotifyReader`, `NotchGeometry`, `Haptics`, `OtherCopies`, `NotchView.swift`, `DockView`, `FakePlayer.swift`, `NookTimer`, `Dictator`, `DockOptions`, `DictationWidget`, `AppSettings`?**
  _High betweenness centrality (0.079) - this node is a cross-community bridge._
- **Should `MessagesReader` be split into smaller, more focused modules?**
  _Cohesion score 0.10084033613445378 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `DictationPlace`, `Recorder.kt`, `.render`, `MainActivity.kt`, `DictationScreen`, `Mics`, `TextModel`?**
  _High betweenness centrality (0.062) - this node is a cross-community bridge._