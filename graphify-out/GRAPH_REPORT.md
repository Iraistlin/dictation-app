# Graph Report - nook-drop  (2026-12-17)

## Corpus Check
- 196 files · ~171,142 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 29 file(s) not represented in the graph (top: .xml 18, (none) 6, .keystore 1)

## Summary
- 4127 nodes · 8394 edges · 236 communities (181 shown, 55 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 679 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `f03421c6`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .fix
- WidgetKind
- MessagesReader
- DictationFormatter
- steps
- DockView
- Identifiable
- SettingsActivity
- Ui.kt
- Dictation
- How Zach actually dictates
- What the Mac version can reuse
- MainActivity
- Equatable
- NookDriver.swift
- LLM
- DictationText
- Test
- View
- NotchSettings
- steps
- Engine
- with
- ModelStore
- DockWidgetPopup
- ScreenshotTest.kt
- NotchTabs.swift
- Recorder
- String
- HistoryEntry
- Recorder.kt
- PillModel
- DockMiniWidgets.swift
- NotchMotion
- Inserter
- ObservableObject
- CaseIterable
- graph.yml
- build-engine.sh
- teacher
- dictllm.c
- SettingsScreen.kt
- FileTray
- rewrite-retry-eval.yml
- steps
- AppKit
- ThemeArt.swift
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- steps
- NotchView.swift
- NotchPanel
- Nook for Mac
- Package.swift
- DockModel
- .shootNotch
- publish
- SpotifyReader
- runner
- cleanup_eval.py
- MainActivity.kt
- re
- mac.yml
- jobs
- CGFloat
- Side by side: our app vs Wispr Flow vs Eloquent
- Leftovers
- ClipboardHistory
- DockHider
- test_helper.py
- LockedFlag
- GlowView
- Shape
- NookTimer
- AppDelegate
- json
- fantasy_wallpaper.py
- with
- inputs
- .missingNumbers
- rewrite-train.yml
- gen_rewrites.py
- steps
- Dictator
- FolderWatch
- Mics
- BrightnessKeys
- with
- build.yml
- jobs
- .report
- .render
- publish
- SettingsPage
- on
- Test
- .swiftlint.yml
- env
- FakeModel
- .body
- env
- WidgetSettings
- .isRequest
- .run
- AppSettings
- SwiftUI
- Ear
- CameraView
- ThemeEdge
- NameFixer
- ModelHost
- Kind
- WeatherReader
- DictationFormatterTest.kt
- NookCommand
- .newest
- NookNotes
- Mic
- .body
- .entries
- Mover
- HistoryTools.kt
- FeatureSettings
- Palette
- CalendarWidget
- AppDelegate.swift
- Accent
- Phase
- DropSend
- StripView
- OpenDelay
- DropTarget
- NotchActions
- .turnOn
- FocusLogWidget
- WorldClockWidget
- CustomAccentPicker
- NotchGeometry
- Updater
- TextTask
- .deliver
- DateBlock
- BarsView
- ControlCard
- Hotkey
- Snippets
- FlowLayout
- DiscordKeys
- PlacedGlass
- NowPlaying
- Task
- WidgetSize
- MenusTab
- publish-text-model.yml
- DictationFormatterTests
- DownloadWatcher
- WidgetBoardView
- FocusLog
- .body
- NSView
- DockSettings
- ThemeStore
- steps
- DockIcons
- NotchShape
- EngineError
- .sync
- Tab
- Kind
- Track
- .init
- .desktop
- VisualEffect
- make_vault.py
- with
- API
- UpdateError
- NotchStyle
- PageHeader
- FocusDND
- CaptureWidget
- make-signing-key.sh
- GlassFill
- pixel_font.py
- Theme.swift
- Command
- Helper
- StatusItems.swift
- GlowStrength
- DictationScreen
- Page
- DictationPlace
- build-llm.sh
- bundle.sh
- CardFill
- train
- FocusLength
- tag
- Status
- State
- CleanupGuardTests
- Way
- NookTheme
- FocusRounds
- FakePlayer.swift
- Command
- .now
- StatusStrip
- .offerToQuit
- LevelEar
- LLMError
- HapticStrength
- OpenStyle
- Pane
- KeyView
- AppKitGlass
- .sync

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 108 edges
2. `WidgetKind` - 61 edges
3. `NotchModel` - 59 edges
4. `Dictator` - 44 edges
5. `ModelStore` - 40 edges
6. `NowPlaying` - 39 edges
7. `DictationScreen` - 38 edges
8. `MainActivity` - 38 edges
9. `LLM` - 36 edges
10. `DockModel` - 35 edges

## Surprising Connections (you probably didn't know these)
- `Known gaps` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `House UI checklist` --references--> `Type`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `pill()`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `One component system, every state` --references--> `pill()`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (236 total, 55 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.12
Nodes (8): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "WidgetKind"
Cohesion: 0.06
Nodes (33): .dockUnits, .slots, .body, .body, .widgetSizes, WidgetBoard, .available, .body (+25 more)

### Community 2 - "MessagesReader"
Cohesion: 0.09
Nodes (13): MessagesReader, Access, granted, needed, unknown, .folder, Message, MessagesWidget (+5 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.21
Nodes (12): DictationFormatter, Break, Command, Config, Dash, Join, Mark, Open (+4 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "DockView"
Cohesion: 0.09
Nodes (21): DockNameTag, .body, DockOutline, DockTrash, .body, DockView, .attached, .body (+13 more)

### Community 6 - "Identifiable"
Cohesion: 0.13
Nodes (6): .body, SystemControls, .canSetBluetooth, Device, .id, Output

### Community 7 - "SettingsActivity"
Cohesion: 0.16
Nodes (3): SettingsActivity, Listener, matchSystemBars()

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

### Community 16 - "Equatable"
Cohesion: 0.06
Nodes (29): .content, NextMeeting, Access, denied, granted, unknown, Meeting, DictationFormatter (+21 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (40): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+32 more)

### Community 18 - "LLM"
Cohesion: 0.10
Nodes (9): .usualRewrite, LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, .modelURL (+1 more)

### Community 19 - "DictationText"
Cohesion: 0.13
Nodes (6): DictationText, LLMCheck, LiveText, LiveTextTests, FormatterNamesTests, XCTest

### Community 20 - "Test"
Cohesion: 0.17
Nodes (3): NameFixerTest, SnippetsTest, WordLearnerTest

### Community 21 - "View"
Cohesion: 0.10
Nodes (24): BatteryCard, .body, CardLabel, .body, ControlButton, HomeTab, .body, MeetingCard (+16 more)

### Community 22 - "NotchSettings"
Cohesion: 0.06
Nodes (31): MenuBarHider, .isHidden, NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch (+23 more)

### Community 23 - "steps"
Cohesion: 0.22
Nodes (16): steps, GH_REPO, GH_TOKEN, SIGNING_P12_BASE64, SIGNING_P12_PASSWORD, steps, steps, steps (+8 more)

### Community 24 - "Engine"
Cohesion: 0.15
Nodes (6): Engine, .hostName, .isLoaded, .isLoadedNow, .residentBytes, Result

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (15): CryptoKit, .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL (+7 more)

### Community 27 - "DockWidgetPopup"
Cohesion: 0.09
Nodes (16): DiscordVoiceTile, .hoverText, DockWidgetList, .ordered, DockWidgetPanel, .body, DockWidgetPopup, DockWidgetTile (+8 more)

### Community 29 - "NotchTabs.swift"
Cohesion: 0.11
Nodes (23): ExtrasOptions, .body, ClosedOptions, .body, ClosedPreview, .body, EarPicker, .body (+15 more)

### Community 30 - "Recorder"
Cohesion: 0.11
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "String"
Cohesion: 0.20
Nodes (8): CleanupGuard, Re, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 32 - "HistoryEntry"
Cohesion: 0.05
Nodes (19): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+11 more)

### Community 33 - "Recorder.kt"
Cohesion: 0.11
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "PillModel"
Cohesion: 0.07
Nodes (29): .body, .keySymbol, .body, ClosedNotch, .musicEars, .musicShared, .peek, .tapTarget (+21 more)

### Community 35 - "DockMiniWidgets.swift"
Cohesion: 0.09
Nodes (39): PreviewRow, .body, SymbolTile, .plain, DockMini, .body, .preview, InfoBlock (+31 more)

### Community 36 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 37 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "ObservableObject"
Cohesion: 0.10
Nodes (11): DockController, .bottomGap, .screen, State, .menuOpen, DockMenuItem, DockPanel, .canBecomeKey (+3 more)

### Community 39 - "CaseIterable"
Cohesion: 0.06
Nodes (34): Show, always, atBottom, .detail, .id, .title, Size, .icon (+26 more)

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 42 - "teacher"
Cohesion: 0.12
Nodes (18): name, runs-on, strategy, timeout-minutes, baselines, teacher, model, shard (+10 more)

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "SettingsScreen.kt"
Cohesion: 0.08
Nodes (3): Page, SettingsScreen, TestActions

### Community 45 - "FileTray"
Cohesion: 0.26
Nodes (5): FileTray, Item, .body, FileTile, .body

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 47 - "steps"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, GH_REPO, GH_TOKEN, jobs, shots, name (+14 more)

### Community 48 - "AppKit"
Cohesion: 0.06
Nodes (14): AppKit, ApplicationServices, Combine, EventKit, Foundation, ImageIO, IOKit.ps, Demo (+6 more)

### Community 49 - "ThemeArt.swift"
Cohesion: 0.08
Nodes (42): .body, .body, .body, .body, ArtDiamond, .body, ArtInk, .goldBand (+34 more)

### Community 50 - "DictateTab"
Cohesion: 0.16
Nodes (6): DictateTab, .askBox, .notesShown, .recording, .wordCount, Tip

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.15
Nodes (4): MenuItem, MenuReader, .query, TopMenu

### Community 53 - "NotchModel"
Cohesion: 0.10
Nodes (12): NotchModel, .earWidth, .sharesMusic, .showsEars, .showsMusic, .showsPeek, .showsTimer, .order (+4 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "steps"
Cohesion: 0.07
Nodes (26): runs-on, steps, env, BUILD, GH_REPO, GH_TOKEN, RUN_ID, jobs (+18 more)

### Community 56 - "NotchView.swift"
Cohesion: 0.18
Nodes (13): .leftEar, .rightEar, CoverArt, .body, EarView, .body, .shown, NotchChips (+5 more)

### Community 57 - "NotchPanel"
Cohesion: 0.10
Nodes (4): FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain

### Community 60 - "DockModel"
Cohesion: 0.15
Nodes (5): DockModel, Item, .trashURL, DockIcon, .body

### Community 61 - ".shootNotch"
Cohesion: 0.20
Nodes (6): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens

### Community 62 - "publish"
Cohesion: 0.17
Nodes (12): publish, publish-look, permissions, contents, if, if, needs, permissions (+4 more)

### Community 65 - "runner"
Cohesion: 0.17
Nodes (12): runner, on, pull_request, push, workflow_dispatch, paths, branches, paths (+4 more)

### Community 66 - "cleanup_eval.py"
Cohesion: 0.18
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 68 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 69 - "mac.yml"
Cohesion: 0.18
Nodes (10): concurrency, cancel-in-progress, group, env, CRISPASR_SHA, LLAMA_TAG, LLM_REPO, MODEL_URL (+2 more)

### Community 70 - "jobs"
Cohesion: 0.25
Nodes (8): runs-on, timeout-minutes, jobs, build, look, needs, runs-on, timeout-minutes

### Community 71 - "CGFloat"
Cohesion: 0.26
Nodes (6): NotchSettingsTab, EarWidthKey, MeasuredWidthKey, OpenNotch, .body, .tabMeasures

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "Leftovers"
Cohesion: 0.27
Nodes (3): Leftovers, Item, Scan

### Community 74 - "ClipboardHistory"
Cohesion: 0.12
Nodes (8): ClipboardHistory, Clip, NookData, .folder, ClipboardCard, .body, ClipRow, .body

### Community 75 - "DockHider"
Cohesion: 0.11
Nodes (5): DockHider, .isHidden, .snapshotURL, Log, os

### Community 76 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 77 - "LockedFlag"
Cohesion: 0.20
Nodes (8): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value

### Community 78 - "GlowView"
Cohesion: 0.12
Nodes (11): BreathingGlow, GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion (+3 more)

### Community 79 - "Shape"
Cohesion: 0.08
Nodes (26): BatteryGlyph, .body, .plain, CoffeeCup, .plain, CupShape, DockLook, .block (+18 more)

### Community 80 - "NookTimer"
Cohesion: 0.14
Nodes (10): NookTimer, .isActive, .isRunning, Kind, focus, .icon, rest, timer (+2 more)

### Community 82 - "json"
Cohesion: 0.14
Nodes (18): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request() (+10 more)

### Community 83 - "fantasy_wallpaper.py"
Cohesion: 0.12
Nodes (15): col(), down(), fbm(), fbm1d(), lerp(), ridge_mask(), smooth(), tower() (+7 more)

### Community 84 - "with"
Cohesion: 0.14
Nodes (20): steps, RESUME, continue-on-error, env, if, name, run, timeout-minutes (+12 more)

### Community 85 - "inputs"
Cohesion: 0.11
Nodes (18): default, description, required, default, description, required, extra_run, extra_run2 (+10 more)

### Community 87 - "rewrite-train.yml"
Cohesion: 0.12
Nodes (15): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, jobs, name (+7 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "steps"
Cohesion: 0.08
Nodes (25): concurrency, cancel-in-progress, group, GH_REPO, GH_TOKEN, jobs, shots, name (+17 more)

### Community 90 - "Dictator"
Cohesion: 0.17
Nodes (4): Dictator, PillPanel, .canBecomeKey, .canBecomeMain

### Community 91 - "FolderWatch"
Cohesion: 0.13
Nodes (4): FolderWatch, ScreenshotShelf, .folder, XAttr

### Community 92 - "Mics"
Cohesion: 0.26
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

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
Cohesion: 0.29
Nodes (5): History, Entry, HistoryActivity, dp(), rounded()

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "SettingsPage"
Cohesion: 0.15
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

### Community 105 - "FakeModel"
Cohesion: 0.21
Nodes (3): FakeModel, .isLoadedNow, ModelHostTests

### Community 106 - ".body"
Cohesion: 0.19
Nodes (6): AppWindows, Window, DiscordControl, DockBadges, .openDiscord, .body

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "WidgetSettings"
Cohesion: 0.19
Nodes (14): WidgetSettings, .calendarDots, .capture, CaptureTarget, appleNotes, .id, obsidian, .title (+6 more)

### Community 111 - "AppSettings"
Cohesion: 0.07
Nodes (26): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+18 more)

### Community 112 - "SwiftUI"
Cohesion: 0.06
Nodes (27): AVFoundation, Layers, TimeLeft, MainView, .body, SidebarFooter, .body, .dot (+19 more)

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 117 - "ThemeEdge"
Cohesion: 0.20
Nodes (12): .body, FantasyTrim, .body, GoldDiamond, .body, PixelBands, .body, ThemeEdge (+4 more)

### Community 120 - "NameFixer"
Cohesion: 0.22
Nodes (5): CommonWords, NameFixer, Piece, WordLearner, Suggestion

### Community 122 - "ModelHost"
Cohesion: 0.20
Nodes (5): HostedModel, ModelHost, Entry, .oneAtATime, NSLock

### Community 125 - "Kind"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "WeatherReader"
Cohesion: 0.17
Nodes (6): WeatherReader, .fahrenheit, Report, WeatherWidget, .body, .pickPlace

### Community 130 - "NookCommand"
Cohesion: 0.17
Nodes (8): Apps, NookCommand, focus, music, .notice, open, stopTimer, timer

### Community 132 - "NookNotes"
Cohesion: 0.10
Nodes (21): .body, .body, PressGrow, NookNotes, .note, .openCount, Saved, Todo (+13 more)

### Community 134 - ".body"
Cohesion: 0.16
Nodes (9): BluetoothGlyph, .body, ClockText, .body, .body, SystemStatus, .macOSMajor, WiFiBars (+1 more)

### Community 137 - "HistoryTools.kt"
Cohesion: 0.19
Nodes (3): HistoryTools, Item, Stats

### Community 138 - "FeatureSettings"
Cohesion: 0.10
Nodes (16): FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder, .focusRounds (+8 more)

### Community 139 - "Palette"
Cohesion: 0.07
Nodes (19): divider(), FlowRow, hangQuote(), LevelMeter, Palette, RecordButton, Mode, DISABLED (+11 more)

### Community 140 - "CalendarWidget"
Cohesion: 0.27
Nodes (3): CalendarWidget, .body, .calendar

### Community 141 - "AppDelegate.swift"
Cohesion: 0.12
Nodes (5): LoginItem, .isOn, Permissions, .micStatus, ServiceManagement

### Community 142 - "Accent"
Cohesion: 0.08
Nodes (23): Accent, blue, .color, custom, graphite, green, .id, orange (+15 more)

### Community 143 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 144 - "DropSend"
Cohesion: 0.19
Nodes (4): DropSend, Found, .urls, DropTest

### Community 146 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 147 - "DropTarget"
Cohesion: 0.16
Nodes (14): ClipboardOrSend, .body, DropTarget, .body, .done, .hint, .lit, DropTargets (+6 more)

### Community 148 - "NotchActions"
Cohesion: 0.18
Nodes (6): DictationWidget, .body, .last, .status, NotchActions, TrayWidget

### Community 149 - ".turnOn"
Cohesion: 0.18
Nodes (4): BatteryMonitor, BatteryState, .detail, .symbol

### Community 150 - "FocusLogWidget"
Cohesion: 0.22
Nodes (3): FocusLogWidget, .body, .list

### Community 151 - "WorldClockWidget"
Cohesion: 0.31
Nodes (3): WorldClockWidget, .addMenu, .body

### Community 152 - "CustomAccentPicker"
Cohesion: 0.17
Nodes (5): AccentSwatches, .body, CustomAccentPicker, .body, .body

### Community 153 - "NotchGeometry"
Cohesion: 0.24
Nodes (3): NotchGeometry, .summary, .screenFrame

### Community 154 - "Updater"
Cohesion: 0.17
Nodes (9): UpdateRow, .body, .detail, .title, Updater, .automatic, Build, .currentBuild (+1 more)

### Community 155 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 156 - ".deliver"
Cohesion: 0.23
Nodes (3): NookField, .question, .body

### Community 157 - "DateBlock"
Cohesion: 0.50
Nodes (3): DateBlock, .body, .plain

### Community 158 - "BarsView"
Cohesion: 0.29
Nodes (3): MusicBars, BarsView, .intrinsicContentSize

### Community 159 - "ControlCard"
Cohesion: 0.20
Nodes (14): ControlCard, ControlsPanel, .bluetooth, .power, .sound, .wifi, .wifiIcon, DeviceRow (+6 more)

### Community 161 - "Snippets"
Cohesion: 0.35
Nodes (3): Snippets, Entry, SnippetsTests

### Community 162 - "FlowLayout"
Cohesion: 0.09
Nodes (10): AdaptiveLabelStyle, DS, FlowLayout, Row, HangingQuote, .body, HoverGrow, View (+2 more)

### Community 163 - "DiscordKeys"
Cohesion: 0.14
Nodes (7): DiscordKeys, .appURL, .running, DiscordWidget, .body, .count, DockBadge

### Community 164 - "PlacedGlass"
Cohesion: 0.21
Nodes (4): PlacedGlass, .animatableData, Holder, .isFlipped

### Community 165 - "NowPlaying"
Cohesion: 0.14
Nodes (10): NowPlaying, .available, .framework, .isPlaying, Preferred, .id, spotify, system (+2 more)

### Community 166 - "Task"
Cohesion: 0.13
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 167 - "WidgetSize"
Cohesion: 0.12
Nodes (14): CoreGraphics, WidgetHost, dock, .gap, notch, WidgetSize, .factor, .id (+6 more)

### Community 168 - "MenusTab"
Cohesion: 0.21
Nodes (8): MenuRow, .body, MenusTab, .body, .header, .itemList, .results, .searchField

### Community 169 - "publish-text-model.yml"
Cohesion: 0.14
Nodes (12): env, TAG, TRAIN_RUN, jobs, publish, name, permissions, actions (+4 more)

### Community 170 - "DictationFormatterTests"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 172 - "WidgetBoardView"
Cohesion: 0.40
Nodes (6): EditStrip, WidgetBoardView, .addButton, .body, .emptyBoard, WidgetTile

### Community 173 - "FocusLog"
Cohesion: 0.32
Nodes (5): FocusLog, Entry, .folder, .today, .todayMinutes

### Community 174 - ".body"
Cohesion: 0.19
Nodes (9): FocusExtrasRows, HomeSizeSection, .body, NoteVaultSection, .body, WidgetListSection, .ordered, WidgetOptions (+1 more)

### Community 176 - "DockSettings"
Cohesion: 0.08
Nodes (15): DockOptions, .body, DockSettings, .discordVoice, .effectiveOpacity, .effectiveStyle, .enabled, .glassOpacity (+7 more)

### Community 177 - "ThemeStore"
Cohesion: 0.23
Nodes (6): ThemeStore, .folder, .look, .setsWallpaper, Wallpaper, .macDefault

### Community 178 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 181 - "EngineError"
Cohesion: 0.11
Nodes (12): RecorderError, .errorDescription, noMic, startFailed, timedOut, EngineError, .errorDescription, libraryMissing (+4 more)

### Community 182 - ".sync"
Cohesion: 0.18
Nodes (3): IOBluetooth, AirPodsWatcher, Features

### Community 183 - "Tab"
Cohesion: 0.17
Nodes (10): Tab, dictation, home, .icon, .id, menus, settings, .size (+2 more)

### Community 184 - "Kind"
Cohesion: 0.22
Nodes (9): Kind, DASH, JOIN, MARK, NEWLINE, OPEN, PARAGRAPH, PAREN (+1 more)

### Community 185 - "Track"
Cohesion: 0.33
Nodes (3): .body, Track, trackTime()

### Community 186 - ".init"
Cohesion: 0.13
Nodes (8): Flash, charging, done, level, lowBattery, newMessage, notice, timerDone

### Community 187 - ".desktop"
Cohesion: 0.15
Nodes (7): ThemeShots, .menuBarStrip, NotchState, closed, home, tray, Shot

### Community 189 - "make_vault.py"
Cohesion: 0.24
Nodes (4): rows(), area(), main(), note_names()

### Community 190 - "with"
Cohesion: 0.40
Nodes (5): with, if-no-files-found, key, name, path

### Community 192 - "UpdateError"
Cohesion: 0.29
Nodes (7): UpdateError, badReply, .errorDescription, notOurs, readOnly, signature, unzip

### Community 193 - "NotchStyle"
Cohesion: 0.22
Nodes (9): NotchStyle, .amber, .card, .cardRadius, .green, .row, .rowHover, .secondary (+1 more)

### Community 194 - "PageHeader"
Cohesion: 0.31
Nodes (7): PageHeader, .body, Panel, Token, .body, .body, .body

### Community 196 - "CaptureWidget"
Cohesion: 0.31
Nodes (3): Capture, CaptureWidget, .status

### Community 198 - "GlassFill"
Cohesion: 0.19
Nodes (13): BottomRounded, FrostedBlur, .body, GlassFill, .body, .edgeLight, .k, .olderGlass (+5 more)

### Community 199 - "pixel_font.py"
Cohesion: 0.38
Nodes (3): build(), draw(), rows()

### Community 200 - "Theme.swift"
Cohesion: 0.27
Nodes (4): CoreText, Font, PixelFont, ThemeLook

### Community 201 - "Command"
Cohesion: 0.18
Nodes (6): Command, next, pause, play, previous, toggle

### Community 203 - "StatusItems.swift"
Cohesion: 0.16
Nodes (6): AudioToolbox, CoreAudio, CoreWLAN, MicWatcher, Wav, StatusButtonStyle

### Community 204 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 205 - "DictationScreen"
Cohesion: 0.10
Nodes (7): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN

### Community 206 - "Page"
Cohesion: 0.25
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

### Community 207 - "DictationPlace"
Cohesion: 0.29
Nodes (7): DictationPlace, bottom, .detail, .id, notch, pointer, .title

### Community 210 - "CardFill"
Cohesion: 0.40
Nodes (5): .body, .body, .body, CardFill, .body

### Community 211 - "train"
Cohesion: 0.40
Nodes (5): train, if, needs, runs-on, timeout-minutes

### Community 212 - "FocusLength"
Cohesion: 0.29
Nodes (7): FocusLength, .id, long, .rest, short, .title, .work

### Community 213 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 214 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

### Community 215 - "State"
Cohesion: 0.29
Nodes (7): State, available, checking, failed, idle, installing, upToDate

### Community 217 - "Way"
Cohesion: 0.25
Nodes (8): Way, airDrop, .icon, .id, mail, messages, .service, .title

### Community 218 - "NookTheme"
Cohesion: 0.25
Nodes (8): NookTheme, .detail, fantasy, .id, pixel, standard, .title, .wallpaper

### Community 222 - "Command"
Cohesion: 0.29
Nodes (6): Command, next, pause, play, previous, toggle

### Community 223 - ".now"
Cohesion: 0.33
Nodes (3): Darwin, MemoryRelief, WallpaperTest

### Community 225 - "StatusStrip"
Cohesion: 0.33
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 228 - "LLMError"
Cohesion: 0.33
Nodes (6): LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

### Community 229 - "HapticStrength"
Cohesion: 0.33
Nodes (6): HapticStrength, .id, light, medium, strong, .title

### Community 230 - "OpenStyle"
Cohesion: 0.33
Nodes (6): OpenStyle, .detail, hover, .id, peek, .title

### Community 231 - "Pane"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

## Knowledge Gaps
- **646 isolated node(s):** `NORMAL`, `LIVE`, `WARN`, `GOOD`, `PHONE` (+641 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1463 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **55 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `Hotkey`, `NookNotes`, `CaptureWidget`, `ObservableObject`, `.desktop`, `Phase`, `AppKit`, `AppDelegate`, `DictateTab`, `SwiftUI`, `NotchActions`, `NotchModel`, `FocusLogWidget`, `ModelStore`, `DockWidgetPopup`, `.deliver`, `.shootNotch`, `Recorder`?**
  _High betweenness centrality (0.099) - this node is a cross-community bridge._
- **Are the 8 inferred relationships involving `NotchSettings` (e.g. with `.body` and `.body`) actually correct?**
  _`NotchSettings` has 8 INFERRED edges - model-reasoned connections that need verification._
- **What connects `NORMAL`, `LIVE`, `WARN` to the rest of the system?**
  _646 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.fix` be split into smaller, more focused modules?**
  _Cohesion score 0.12121212121212122 - nodes in this community are weakly interconnected._
- **Why does `NotchSettings` connect `NotchSettings` to `NookNotes`, `.body`, `CalendarWidget`, `Accent`, `OpenDelay`, `DropTarget`, `NotchActions`, `View`, `FocusLogWidget`, `CustomAccentPicker`, `NotchTabs.swift`, `ControlCard`, `PillModel`, `ObservableObject`, `CaseIterable`, `FileTray`, `.body`, `DockSettings`, `NotchModel`, `NotchView.swift`, `NotchPanel`, `.init`, `CGFloat`, `Theme.swift`, `ClipboardHistory`, `GlowStrength`, `GlowView`, `DictationPlace`, `CardFill`, `FocusLength`, `StatusStrip`, `HapticStrength`, `OpenStyle`, `Ear`?**
  _High betweenness centrality (0.070) - this node is a cross-community bridge._
- **Should `WidgetKind` be split into smaller, more focused modules?**
  _Cohesion score 0.0611764705882353 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `Hotkey`, `Recorder.kt`, `.render`, `MainActivity.kt`, `SettingsActivity`, `DictationScreen`, `TextTask`, `Mics`?**
  _High betweenness centrality (0.058) - this node is a cross-community bridge._