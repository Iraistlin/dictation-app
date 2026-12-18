# Graph Report - nook-drop  (2026-12-17)

## Corpus Check
- 196 files · ~171,179 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 29 file(s) not represented in the graph (top: .xml 18, (none) 6, .keystore 1)

## Summary
- 4126 nodes · 8392 edges · 235 communities (183 shown, 52 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 677 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `8431e469`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .fix
- WidgetBoard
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
- SwiftUI
- Test
- View
- NotchSettings
- steps
- Engine
- with
- ModelStore
- DockWidgetPopup
- DictationFormatter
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
- Motion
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
- WidgetKind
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
- Shape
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
- Engine
- publish-text-model.yml
- DictationFormatterTests
- DownloadWatcher
- WidgetBoardView
- FocusLog
- .body
- NSView
- DockSettings
- DockWidgetTile
- steps
- DockIcons
- NotchShape
- GaugeRing
- .sync
- ToolsTab.swift
- Kind
- Track
- .init
- NookTheme
- VisualEffect
- make_vault.py
- with
- API
- Slot
- NotchStyle
- PageHeader
- FocusDND
- CaptureWidget
- make-signing-key.sh
- GlassFill
- pixel_font.py
- Piece
- Command
- Helper
- Foundation
- GlowStrength
- DictationScreen
- Page
- CaseIterable
- build-llm.sh
- bundle.sh
- FlowLayout
- train
- .fix
- tag
- Status
- State
- CleanupGuardTests
- Kind
- XCTestCase
- RowButtonStyle
- WidgetHost
- FakePlayer.swift
- Preferred
- Style
- StatusStrip
- .offerToQuit
- LevelEar
- TrayTab.swift
- Haptics
- .run
- Pane
- KeyView
- AppKitGlass

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 108 edges
2. `WidgetKind` - 61 edges
3. `NotchModel` - 59 edges
4. `Dictator` - 44 edges
5. `ModelStore` - 40 edges
6. `NowPlaying` - 39 edges
7. `MainActivity` - 38 edges
8. `DictationScreen` - 38 edges
9. `LLM` - 36 edges
10. `MenuReader` - 35 edges

## Surprising Connections (you probably didn't know these)
- `Known gaps` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `Layers` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `House UI checklist` --references--> `DS`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `Adding things` --references--> `Task`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/LLM.swift

## Import Cycles
- None detected.

## Communities (235 total, 52 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.18
Nodes (7): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry

### Community 1 - "WidgetBoard"
Cohesion: 0.13
Nodes (8): .slots, .body, .body, WidgetBoard, .available, .body, TileDrop, .body

### Community 2 - "MessagesReader"
Cohesion: 0.08
Nodes (14): MessagesReader, Access, granted, needed, unknown, .folder, Message, MessagesWidget (+6 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.21
Nodes (12): DictationFormatter, Break, Command, Config, Dash, Join, Mark, Open (+4 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "DockView"
Cohesion: 0.14
Nodes (11): DockIcon, DockOutline, DockTrash, DockView, .attached, .body, .divider, .flare (+3 more)

### Community 6 - "Identifiable"
Cohesion: 0.15
Nodes (6): .sound, SystemControls, .canSetBluetooth, Device, .id, Output

### Community 7 - "SettingsActivity"
Cohesion: 0.17
Nodes (3): SettingsActivity, Listener, matchSystemBars()

### Community 8 - "Ui.kt"
Cohesion: 0.04
Nodes (48): afterTextChanged(), TextWatcher, ButtonKind, FILLED, OUTLINED, TEXT, TONAL, divider() (+40 more)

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
Cohesion: 0.08
Nodes (3): MainActivity, Listener, ScreenshotTest

### Community 16 - "Equatable"
Cohesion: 0.11
Nodes (7): .content, NextMeeting, Access, denied, granted, unknown, Meeting

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (40): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+32 more)

### Community 18 - "LLM"
Cohesion: 0.08
Nodes (14): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, LLMError, .errorDescription (+6 more)

### Community 19 - "SwiftUI"
Cohesion: 0.19
Nodes (5): AVFoundation, DictationText, ServiceManagement, SwiftUI, XCTest

### Community 20 - "Test"
Cohesion: 0.17
Nodes (3): NameFixerTest, SnippetsTest, WordLearnerTest

### Community 21 - "View"
Cohesion: 0.14
Nodes (14): BatteryCard, .body, CardLabel, .body, ControlButton, .body, MeetingCard, .body (+6 more)

### Community 22 - "NotchSettings"
Cohesion: 0.05
Nodes (35): NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch, FocusLength, .id (+27 more)

### Community 23 - "steps"
Cohesion: 0.22
Nodes (16): steps, GH_REPO, GH_TOKEN, SIGNING_P12_BASE64, SIGNING_P12_PASSWORD, steps, steps, steps (+8 more)

### Community 24 - "Engine"
Cohesion: 0.16
Nodes (6): Engine, .hostName, .isLoaded, .isLoadedNow, .residentBytes, Result

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (15): CryptoKit, .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL (+7 more)

### Community 27 - "DockWidgetPopup"
Cohesion: 0.16
Nodes (7): DockWidgetPanel, .body, DockWidgetPopup, .body, PopupPanel, .canBecomeKey, .canBecomeMain

### Community 28 - "DictationFormatter"
Cohesion: 0.21
Nodes (6): DictationFormatter, Command, Config, Token, .key, Word

### Community 29 - "NotchTabs.swift"
Cohesion: 0.10
Nodes (25): ExtrasOptions, .body, ClosedOptions, .body, ClosedPreview, .body, EarPicker, .body (+17 more)

### Community 30 - "Recorder"
Cohesion: 0.07
Nodes (10): Recorder, .isRecording, Link, .peakLevel, RecorderError, .errorDescription, noMic, startFailed (+2 more)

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
Cohesion: 0.08
Nodes (24): .body, .keySymbol, Tip, .body, .peek, KeyCap, .body, PillModel (+16 more)

### Community 35 - "DockMiniWidgets.swift"
Cohesion: 0.17
Nodes (26): DockMini, .body, .preview, InfoBlock, .body, MiniBattery, MiniCalendar, MiniClock (+18 more)

### Community 36 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 37 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "ObservableObject"
Cohesion: 0.18
Nodes (5): DockController, .bottomGap, .screen, State, .menuOpen

### Community 39 - "Motion"
Cohesion: 0.12
Nodes (13): MenuBarHider, .isHidden, Motion, bars, breathe, .detail, .glows, .id (+5 more)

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
Cohesion: 0.12
Nodes (9): AppKit, ApplicationServices, Combine, EventKit, ImageIO, NoteMirror, .lastWrite, .url (+1 more)

### Community 49 - "ThemeArt.swift"
Cohesion: 0.12
Nodes (28): .body, .body, .body, ArtInk, .goldBand, FantasyBars, .body, FantasyBattery (+20 more)

### Community 50 - "DictateTab"
Cohesion: 0.19
Nodes (6): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.10
Nodes (12): MenuItem, MenuReader, .query, TopMenu, MenuRow, .body, MenusTab, .body (+4 more)

### Community 53 - "NotchModel"
Cohesion: 0.06
Nodes (28): NotchModel, .earWidth, .sharesMusic, .showsEars, .showsMusic, .showsPeek, .showsTimer, Tab (+20 more)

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
Cohesion: 0.09
Nodes (6): HomeTab, .body, FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain

### Community 60 - "DockModel"
Cohesion: 0.17
Nodes (4): DockModel, Item, .trashURL, .body

### Community 61 - ".shootNotch"
Cohesion: 0.18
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
Cohesion: 0.24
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

### Community 77 - "WidgetKind"
Cohesion: 0.09
Nodes (23): .dockUnits, WidgetKind, battery, .blurb, calendar, capture, dictation, discord (+15 more)

### Community 78 - "GlowView"
Cohesion: 0.12
Nodes (11): BreathingGlow, GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion (+3 more)

### Community 79 - "Shape"
Cohesion: 0.08
Nodes (28): BatteryGlyph, .body, .plain, CoffeeCup, .plain, CupShape, DockLook, .block (+20 more)

### Community 80 - "NookTimer"
Cohesion: 0.11
Nodes (12): FocusRounds, .inSession, NookTimer, .isActive, .isRunning, Kind, focus, .icon (+4 more)

### Community 81 - "AppDelegate"
Cohesion: 0.09
Nodes (5): AppDelegate, LoginItem, .isOn, MicWatcher, MainView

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
Cohesion: 0.16
Nodes (4): Dictator, PillPanel, .canBecomeKey, .canBecomeMain

### Community 91 - "FolderWatch"
Cohesion: 0.14
Nodes (4): FolderWatch, ScreenshotShelf, .folder, XAttr

### Community 92 - "Mics"
Cohesion: 0.26
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 93 - "BrightnessKeys"
Cohesion: 0.14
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
Cohesion: 0.28
Nodes (3): History, Entry, HistoryActivity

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
Cohesion: 0.22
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
Cohesion: 0.08
Nodes (22): Layers, TimeLeft, .body, SidebarFooter, .body, .dot, .line, NotchDictationTab (+14 more)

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
Cohesion: 0.11
Nodes (13): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, HostedModel, LockedFlag (+5 more)

### Community 125 - "Kind"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "WeatherReader"
Cohesion: 0.16
Nodes (7): .body, WeatherReader, .fahrenheit, Report, WeatherWidget, .body, .pickPlace

### Community 130 - "NookCommand"
Cohesion: 0.17
Nodes (8): Apps, NookCommand, focus, music, .notice, open, stopTimer, timer

### Community 131 - ".newest"
Cohesion: 0.14
Nodes (7): UpdateError, badReply, .errorDescription, notOurs, readOnly, signature, unzip

### Community 132 - "NookNotes"
Cohesion: 0.21
Nodes (11): NookNotes, .note, .openCount, Saved, Todo, NoteCard, .body, TodoRow (+3 more)

### Community 134 - ".body"
Cohesion: 0.15
Nodes (10): .body, BluetoothGlyph, .body, ClockText, .body, .body, SystemStatus, .macOSMajor (+2 more)

### Community 137 - "HistoryTools.kt"
Cohesion: 0.19
Nodes (3): HistoryTools, Item, Stats

### Community 138 - "FeatureSettings"
Cohesion: 0.10
Nodes (16): FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder, .focusRounds (+8 more)

### Community 139 - "Shape"
Cohesion: 0.13
Nodes (11): StickyShape, Shape, attached, .detail, floating, .id, .title, .body (+3 more)

### Community 140 - "CalendarWidget"
Cohesion: 0.25
Nodes (3): CalendarWidget, .body, .calendar

### Community 141 - "AppDelegate.swift"
Cohesion: 0.18
Nodes (4): Permissions, .micStatus, .body, .body

### Community 142 - "Accent"
Cohesion: 0.09
Nodes (22): Accent, blue, .color, custom, graphite, green, .id, orange (+14 more)

### Community 143 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 144 - "DropSend"
Cohesion: 0.11
Nodes (12): DropSend, Found, .urls, Way, airDrop, .icon, .id, mail (+4 more)

### Community 145 - "StripView"
Cohesion: 0.09
Nodes (7): DockMenuItem, DockPanel, .canBecomeKey, .canBecomeMain, EdgeStrip, .canBecomeKey, StripView

### Community 146 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 147 - "DropTarget"
Cohesion: 0.15
Nodes (14): .body, ClipboardOrSend, .body, DropTarget, .body, .done, .hint, .lit (+6 more)

### Community 148 - "NotchActions"
Cohesion: 0.13
Nodes (10): DictationWidget, .body, .last, .status, NotchActions, TrayWidget, BatteryWidget, MusicWidget (+2 more)

### Community 149 - ".turnOn"
Cohesion: 0.17
Nodes (5): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol

### Community 150 - "FocusLogWidget"
Cohesion: 0.15
Nodes (6): FocusLogWidget, .body, .list, .body, WidgetHeader, .body

### Community 151 - "WorldClockWidget"
Cohesion: 0.31
Nodes (3): WorldClockWidget, .addMenu, .body

### Community 153 - "NotchGeometry"
Cohesion: 0.29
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
Cohesion: 0.25
Nodes (7): DateBlock, .body, .plain, .body, FantasyDate, .body, PixelDate

### Community 158 - "BarsView"
Cohesion: 0.29
Nodes (3): MusicBars, BarsView, .intrinsicContentSize

### Community 159 - "ControlCard"
Cohesion: 0.22
Nodes (11): ControlCard, ControlsPanel, .bluetooth, .power, .wifi, .wifiIcon, DeviceRow, .body (+3 more)

### Community 161 - "Snippets"
Cohesion: 0.31
Nodes (3): Snippets, Entry, SnippetsTests

### Community 162 - "FlowLayout"
Cohesion: 0.12
Nodes (6): AdaptiveLabelStyle, DS, HoverGrow, View, .split, .body

### Community 163 - "DiscordKeys"
Cohesion: 0.14
Nodes (7): DiscordKeys, .appURL, .running, DiscordWidget, .body, .count, DockBadge

### Community 164 - "PlacedGlass"
Cohesion: 0.21
Nodes (4): PlacedGlass, .animatableData, Holder, .isFlipped

### Community 165 - "NowPlaying"
Cohesion: 0.16
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 166 - "Task"
Cohesion: 0.13
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 167 - "WidgetSize"
Cohesion: 0.18
Nodes (11): .widgetSizes, WidgetSize, .factor, .id, large, .letter, medium, .next (+3 more)

### Community 168 - "Engine"
Cohesion: 0.14
Nodes (3): Download, Engine, Result

### Community 169 - "publish-text-model.yml"
Cohesion: 0.14
Nodes (12): env, TAG, TRAIN_RUN, jobs, publish, name, permissions, actions (+4 more)

### Community 170 - "DictationFormatterTests"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 172 - "WidgetBoardView"
Cohesion: 0.35
Nodes (7): EditStrip, WidgetBoardView, .addButton, .body, .emptyBoard, WidgetTile, UniformTypeIdentifiers

### Community 173 - "FocusLog"
Cohesion: 0.32
Nodes (5): FocusLog, Entry, .folder, .today, .todayMinutes

### Community 174 - ".body"
Cohesion: 0.19
Nodes (9): FocusExtrasRows, HomeSizeSection, .body, NoteVaultSection, .body, WidgetListSection, .ordered, WidgetOptions (+1 more)

### Community 176 - "DockSettings"
Cohesion: 0.05
Nodes (28): DockOptions, .body, DockSettings, .discordVoice, .effectiveOpacity, .effectiveStyle, .enabled, .glassOpacity (+20 more)

### Community 177 - "DockWidgetTile"
Cohesion: 0.16
Nodes (10): app, DiscordVoiceTile, .hoverText, DockWidgetList, .ordered, DockWidgetTile, .hovered, .hoverID (+2 more)

### Community 178 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 181 - "GaugeRing"
Cohesion: 0.14
Nodes (10): GaugeRing, .body, .plain, .body, ArtDiamond, .body, FantasyRing, .body (+2 more)

### Community 183 - "ToolsTab.swift"
Cohesion: 0.18
Nodes (9): MirrorCard, .body, NoteEditor, .body, NoteWindow, TimerCard, .body, .idle (+1 more)

### Community 184 - "Kind"
Cohesion: 0.22
Nodes (9): Kind, DASH, JOIN, MARK, NEWLINE, OPEN, PARAGRAPH, PAREN (+1 more)

### Community 185 - "Track"
Cohesion: 0.25
Nodes (4): TrackProgress, .body, Track, trackTime()

### Community 186 - ".init"
Cohesion: 0.20
Nodes (8): Flash, charging, done, level, lowBattery, newMessage, notice, timerDone

### Community 187 - "NookTheme"
Cohesion: 0.05
Nodes (28): CoreText, Darwin, MemoryRelief, Font, NookTheme, .detail, fantasy, .id (+20 more)

### Community 189 - "make_vault.py"
Cohesion: 0.24
Nodes (4): rows(), area(), main(), note_names()

### Community 190 - "with"
Cohesion: 0.40
Nodes (5): with, if-no-files-found, key, name, path

### Community 191 - "API"
Cohesion: 0.11
Nodes (8): API, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed

### Community 192 - "Slot"
Cohesion: 0.17
Nodes (9): DockNameTag, .body, .body, Slot, discordVoice, divider, .id, trash (+1 more)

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

### Community 200 - "Piece"
Cohesion: 0.22
Nodes (7): Piece, dash, join, lineBreak, mark, open, word

### Community 201 - "Command"
Cohesion: 0.14
Nodes (12): Command, next, pause, play, previous, toggle, Command, next (+4 more)

### Community 203 - "Foundation"
Cohesion: 0.12
Nodes (7): AudioToolbox, CoreAudio, CoreWLAN, Foundation, IOBluetooth, LLMCheck, Demo

### Community 204 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 205 - "DictationScreen"
Cohesion: 0.11
Nodes (7): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN

### Community 206 - "Page"
Cohesion: 0.25
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

### Community 207 - "CaseIterable"
Cohesion: 0.08
Nodes (25): DictationPlace, bottom, .detail, .id, notch, pointer, .title, HapticStrength (+17 more)

### Community 210 - "FlowLayout"
Cohesion: 0.27
Nodes (3): FlowLayout, Row, .body

### Community 211 - "train"
Cohesion: 0.40
Nodes (5): train, if, needs, runs-on, timeout-minutes

### Community 213 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 214 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

### Community 215 - "State"
Cohesion: 0.29
Nodes (7): State, available, checking, failed, idle, installing, upToDate

### Community 217 - "Kind"
Cohesion: 0.22
Nodes (9): Kind, dash, join, mark, newline, open, paragraph, paren (+1 more)

### Community 218 - "XCTestCase"
Cohesion: 0.22
Nodes (3): LiveText, LiveTextTests, FormatterNamesTests

### Community 219 - "RowButtonStyle"
Cohesion: 0.25
Nodes (3): .body, RowButtonStyle, StatusButtonStyle

### Community 220 - "WidgetHost"
Cohesion: 0.43
Nodes (4): WidgetHost, dock, .gap, notch

### Community 222 - "Preferred"
Cohesion: 0.33
Nodes (5): Preferred, .id, spotify, system, .title

### Community 223 - "Style"
Cohesion: 0.33
Nodes (6): Style, black, .detail, glass, .id, .title

### Community 225 - "StatusStrip"
Cohesion: 0.33
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 228 - "TrayTab.swift"
Cohesion: 0.40
Nodes (5): FilesCard, .dropHint, TrayTab, .body, .body

### Community 231 - "Pane"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

## Knowledge Gaps
- **647 isolated node(s):** `.dropHint`, `.entry`, `closed`, `dictation`, `dock` (+642 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1463 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **52 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `Hotkey`, `NookNotes`, `CaptureWidget`, `NookTheme`, `Phase`, `NookTimer`, `AppDelegate`, `DictateTab`, `SwiftUI`, `NotchActions`, `FocusLogWidget`, `NotchPanel`, `ModelStore`, `DockWidgetPopup`, `.deliver`, `.shootNotch`, `Recorder`?**
  _High betweenness centrality (0.107) - this node is a cross-community bridge._
- **Are the 8 inferred relationships involving `NotchSettings` (e.g. with `.body` and `.body`) actually correct?**
  _`NotchSettings` has 8 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.dropHint`, `.entry`, `closed` to the rest of the system?**
  _647 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `WidgetBoard` be split into smaller, more focused modules?**
  _Cohesion score 0.12681159420289856 - nodes in this community are weakly interconnected._
- **Why does `AppKit` connect `AppKit` to `NookCommand`, `MessagesReader`, `DockView`, `Mover`, `StripView`, `NookDriver.swift`, `SwiftUI`, `DropTarget`, `View`, `NotchActions`, `Updater`, `NotchTabs.swift`, `Hotkey`, `FlowLayout`, `DockMiniWidgets.swift`, `PillModel`, `Motion`, `WidgetBoardView`, `DockSettings`, `DockWidgetTile`, `MenuReader`, `NotchShape`, `ToolsTab.swift`, `NotchView.swift`, `NotchPanel`, `NookTheme`, `.shootNotch`, `SpotifyReader`, `FocusDND`, `CaptureWidget`, `GlassFill`, `Leftovers`, `ClipboardHistory`, `DockHider`, `Foundation`, `Shape`, `Dictator`, `BrightnessKeys`, `FakePlayer.swift`, `.offerToQuit`, `TrayTab.swift`, `Haptics`, `KeyView`, `.run`, `AppSettings`?**
  _High betweenness centrality (0.067) - this node is a cross-community bridge._
- **Should `MessagesReader` be split into smaller, more focused modules?**
  _Cohesion score 0.07973421926910298 - nodes in this community are weakly interconnected._
- **Why does `NotchSettings` connect `NotchSettings` to `NookNotes`, `.body`, `CalendarWidget`, `Accent`, `OpenDelay`, `DropTarget`, `NotchActions`, `View`, `FocusLogWidget`, `NotchTabs.swift`, `ControlCard`, `Motion`, `FileTray`, `.body`, `DockSettings`, `NotchModel`, `ToolsTab.swift`, `NotchView.swift`, `NotchPanel`, `NookTheme`, `CGFloat`, `ClipboardHistory`, `GlowStrength`, `GlowView`, `CaseIterable`, `NookTimer`, `Style`, `StatusStrip`, `TrayTab.swift`, `Ear`?**
  _High betweenness centrality (0.062) - this node is a cross-community bridge._