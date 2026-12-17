# Graph Report - nook-discord  (2026-12-17)

## Corpus Check
- 194 files · ~169,537 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 29 file(s) not represented in the graph (top: .xml 18, (none) 6, .keystore 1)

## Summary
- 4059 nodes · 8274 edges · 221 communities (179 shown, 42 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 669 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `b830e231`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- String
- WidgetKind
- MessagesReader
- DictationFormatter
- steps
- DockView
- SystemControls
- SettingsScreen
- Ui.kt
- Dictation
- How Zach actually dictates
- What the Mac version can reuse
- MainActivity
- Equatable
- NookDriver.swift
- LLM
- Foundation
- Test
- CardLabel
- NotchSettings
- steps
- Engine
- with
- ModelStore
- DockWidgetPopup
- ScreenshotTest.kt
- View
- Recorder
- String
- Stats
- Recorder.kt
- PillModel
- View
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
- HistoryTab
- AppKit
- ThemeArt.swift
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- steps
- EarView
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
- NotchView.swift
- Side by side: our app vs Wispr Flow vs Eloquent
- Leftovers
- ClipboardHistory
- DockHider
- test_helper.py
- ModelHost
- GlowView
- DockMiniParts.swift
- NookTimer
- NextMeeting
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
- Shape
- BrightnessKeys
- with
- build.yml
- jobs
- .report
- .render
- publish
- CaseIterable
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
- AVFoundation
- Ear
- CameraView
- ThemeEdge
- NameFixer
- WidgetBoard
- Kind
- WeatherReader
- DictationFormatterTest.kt
- NookCommand
- UpdateError
- NookNotes
- Mic
- StatusStrip
- DictationText
- Mover
- HistoryTools.kt
- FeatureSettings
- Palette
- CalendarWidget
- .body
- Accent
- Phase
- HistoryEntry
- StripView
- OpenDelay
- write
- .body
- .turnOn
- WidgetHeader
- WidgetHeader
- CustomAccentPicker
- NotchGeometry
- Updater
- TextTask
- .deliver
- DateBlock
- BarsView
- ControlCard
- Hotkey
- Equatable
- Design.swift
- AppDelegate
- MiniTimer
- NowPlaying
- Task
- WidgetSize
- MenusTab
- publish-text-model.yml
- DictationFormatterTests
- DownloadWatcher
- WidgetBoardView
- FocusLog
- NoteMirror
- DockWidgetTile
- DockSettings
- EngineError
- with
- DockIcons
- NotchShape
- RecorderError
- AirPodsWatcher
- Preferred
- Kind
- Track
- Flash
- NookTheme
- VisualEffect
- make_vault.py
- with
- SetupCard
- UpdateError
- NotchStyle
- SettingsTab
- .fix
- PillPanel
- make-signing-key.sh
- GlassFill
- pixel_font.py
- Kind
- Command
- XCTestCase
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
- Haptics
- Status
- State
- .make
- FakePlayer.swift
- NotchRoot
- .now

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 90 edges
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
- `Adding things` --references--> `Task`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/LLM.swift
- `Layers` --references--> `SettingsTab`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/SettingsTab.swift
- `Layers` --references--> `SetupCard`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/SetupCard.swift
- `House UI checklist` --references--> `Palette`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `RecordButton`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (221 total, 42 thin omitted)

### Community 0 - "String"
Cohesion: 0.17
Nodes (7): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry

### Community 1 - "WidgetKind"
Cohesion: 0.08
Nodes (24): .dockUnits, .available, WidgetKind, battery, .blurb, calendar, capture, dictation (+16 more)

### Community 2 - "MessagesReader"
Cohesion: 0.08
Nodes (13): MessagesReader, Access, granted, needed, unknown, .folder, Message, MessagesWidget (+5 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.21
Nodes (12): DictationFormatter, Break, Command, Config, Dash, Join, Mark, Open (+4 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "DockView"
Cohesion: 0.11
Nodes (17): DockOutline, DockTrash, DockView, .attached, .body, .divider, .flare, .glass (+9 more)

### Community 6 - "SystemControls"
Cohesion: 0.10
Nodes (12): .body, SystemControls, .canSetBluetooth, Device, .id, Output, Pane, battery (+4 more)

### Community 7 - "SettingsScreen"
Cohesion: 0.13
Nodes (3): SettingsActivity, Listener, TestActions

### Community 8 - "Ui.kt"
Cohesion: 0.05
Nodes (35): afterTextChanged(), TextWatcher, ButtonKind, FILLED, OUTLINED, TEXT, TONAL, divider() (+27 more)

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
Nodes (4): Engine, Result, MainActivity, Listener

### Community 16 - "Equatable"
Cohesion: 0.14
Nodes (13): DictationFormatter, Command, Config, Piece, dash, join, lineBreak, mark (+5 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.08
Nodes (43): DockRightClick, Catcher, KeyView, act(), alive(), all(), attr(), backdrop() (+35 more)

### Community 18 - "LLM"
Cohesion: 0.08
Nodes (14): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, LLMError, .errorDescription (+6 more)

### Community 19 - "Foundation"
Cohesion: 0.14
Nodes (5): DictationText, Foundation, LLMCheck, Demo, XCTest

### Community 20 - "Test"
Cohesion: 0.17
Nodes (3): NameFixerTest, SnippetsTest, WordLearnerTest

### Community 21 - "CardLabel"
Cohesion: 0.12
Nodes (17): BatteryCard, .body, CardLabel, .body, ControlButton, .body, MeetingCard, .body (+9 more)

### Community 22 - "NotchSettings"
Cohesion: 0.05
Nodes (37): MenuBarHider, .isHidden, NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch (+29 more)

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
Cohesion: 0.08
Nodes (16): CryptoKit, .lastRecordingURL, .url, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText (+8 more)

### Community 27 - "DockWidgetPopup"
Cohesion: 0.17
Nodes (7): DockWidgetList, .ordered, DockWidgetPanel, DockWidgetPopup, PopupPanel, .canBecomeKey, .canBecomeMain

### Community 29 - "View"
Cohesion: 0.09
Nodes (36): ExtrasOptions, .body, FocusExtrasRows, AccentSwatches, .body, ClosedOptions, .body, ClosedPreview (+28 more)

### Community 30 - "Recorder"
Cohesion: 0.10
Nodes (5): Recorder, .isRecording, Link, .peakLevel, Wav

### Community 31 - "String"
Cohesion: 0.13
Nodes (9): CleanupGuard, Re, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty (+1 more)

### Community 32 - "Stats"
Cohesion: 0.14
Nodes (6): .item, HistoryTools, Item, Stats, HistoryToolsTests, .cal

### Community 33 - "Recorder.kt"
Cohesion: 0.08
Nodes (11): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, Recorder (+3 more)

### Community 34 - "PillModel"
Cohesion: 0.07
Nodes (28): .body, .keySymbol, ClosedNotch, .leftEar, .musicEars, .musicShared, .peek, .timerEars (+20 more)

### Community 35 - "View"
Cohesion: 0.12
Nodes (29): DockMini, .body, .preview, InfoBlock, .body, MiniBattery, .body, MiniCalendar (+21 more)

### Community 36 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 37 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "ObservableObject"
Cohesion: 0.17
Nodes (5): DockController, .bottomGap, .screen, State, .menuOpen

### Community 39 - "CaseIterable"
Cohesion: 0.06
Nodes (30): Show, always, atBottom, .detail, .id, .title, Size, .icon (+22 more)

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
Nodes (3): Page, SettingsScreen, rounded()

### Community 45 - "FileTray"
Cohesion: 0.21
Nodes (8): FileTray, Item, FilesCard, .body, .dropHint, FileTile, .body, .body

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.12
Nodes (14): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, name, on (+6 more)

### Community 47 - "HistoryTab"
Cohesion: 0.15
Nodes (7): HistoryRow, .body, .meta, HistoryTab, .groups, StatsRow, .body

### Community 48 - "AppKit"
Cohesion: 0.12
Nodes (9): AppKit, ApplicationServices, Combine, EventKit, ImageIO, DiscordTest, ServiceManagement, SQLite3 (+1 more)

### Community 49 - "ThemeArt.swift"
Cohesion: 0.12
Nodes (29): .body, .body, .body, .body, ArtInk, .goldBand, FantasyBars, .body (+21 more)

### Community 50 - "DictateTab"
Cohesion: 0.14
Nodes (8): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount, Tip, .body

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.14
Nodes (5): MenuItem, MenuReader, .query, TopMenu, .body

### Community 53 - "NotchModel"
Cohesion: 0.07
Nodes (21): NotchModel, .earWidth, .sharesMusic, .showsEars, .showsMusic, .showsPeek, .showsTimer, Tab (+13 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "steps"
Cohesion: 0.07
Nodes (26): runs-on, steps, env, BUILD, GH_REPO, GH_TOKEN, RUN_ID, jobs (+18 more)

### Community 56 - "EarView"
Cohesion: 0.14
Nodes (11): LevelEar, .body, .body, .rightEar, EarView, .body, .shown, TimerText (+3 more)

### Community 57 - "NotchPanel"
Cohesion: 0.08
Nodes (6): HomeTab, .body, FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain

### Community 60 - "DockModel"
Cohesion: 0.15
Nodes (5): DockModel, Item, .trashURL, DockIcon, .body

### Community 61 - ".shootNotch"
Cohesion: 0.17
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

### Community 67 - "MainActivity.kt"
Cohesion: 0.09
Nodes (3): Download, Snippets, Entry

### Community 68 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 69 - "mac.yml"
Cohesion: 0.18
Nodes (10): concurrency, cancel-in-progress, group, env, CRISPASR_SHA, LLAMA_TAG, LLM_REPO, MODEL_URL (+2 more)

### Community 70 - "jobs"
Cohesion: 0.25
Nodes (8): runs-on, timeout-minutes, jobs, build, look, needs, runs-on, timeout-minutes

### Community 71 - "NotchView.swift"
Cohesion: 0.18
Nodes (11): NotchDictationTab, .body, CoverArt, .body, EarWidthKey, MeasuredWidthKey, NotchChips, OpenNotch (+3 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "Leftovers"
Cohesion: 0.27
Nodes (3): Leftovers, Item, Scan

### Community 74 - "ClipboardHistory"
Cohesion: 0.10
Nodes (11): ClipboardHistory, Clip, NookData, .folder, ClipboardCard, .body, ClipRow, .body (+3 more)

### Community 75 - "DockHider"
Cohesion: 0.13
Nodes (5): DockHider, .isHidden, .snapshotURL, Log, os

### Community 76 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 77 - "ModelHost"
Cohesion: 0.12
Nodes (11): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value (+3 more)

### Community 78 - "GlowView"
Cohesion: 0.15
Nodes (10): GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion, .sparkWidth (+2 more)

### Community 79 - "DockMiniParts.swift"
Cohesion: 0.09
Nodes (26): BatteryGlyph, .plain, CoffeeCup, .plain, CupShape, DockLook, .block, .corner (+18 more)

### Community 80 - "NookTimer"
Cohesion: 0.13
Nodes (11): NookTimer, .isActive, .isRunning, Kind, focus, .icon, rest, timer (+3 more)

### Community 81 - "NextMeeting"
Cohesion: 0.11
Nodes (6): NextMeeting, Access, denied, granted, unknown, Meeting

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

### Community 91 - "FolderWatch"
Cohesion: 0.14
Nodes (4): FolderWatch, ScreenshotShelf, .folder, XAttr

### Community 92 - "Shape"
Cohesion: 0.13
Nodes (10): StickyShape, Shape, attached, .detail, floating, .id, .title, .body (+2 more)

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
Cohesion: 0.30
Nodes (4): History, Entry, HistoryActivity, dp()

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "CaseIterable"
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

### Community 105 - "FakeModel"
Cohesion: 0.16
Nodes (5): HostedModel, Entry, FakeModel, .isLoadedNow, ModelHostTests

### Community 106 - ".body"
Cohesion: 0.19
Nodes (6): AppWindows, Window, DiscordControl, DockBadges, .openDiscord, .body

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "WidgetSettings"
Cohesion: 0.17
Nodes (14): WidgetSettings, .calendarDots, .capture, CaptureTarget, appleNotes, .id, obsidian, .title (+6 more)

### Community 111 - "AppSettings"
Cohesion: 0.06
Nodes (27): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+19 more)

### Community 112 - "AVFoundation"
Cohesion: 0.15
Nodes (10): AVFoundation, Layers, MainView, .body, SidebarFooter, .body, .dot, .line (+2 more)

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 116 - "CameraView"
Cohesion: 0.22
Nodes (4): CameraPreview, CameraView, MirrorCard, .body

### Community 117 - "ThemeEdge"
Cohesion: 0.20
Nodes (13): .body, .body, FantasyTrim, .body, GoldDiamond, .body, PixelBands, .body (+5 more)

### Community 120 - "NameFixer"
Cohesion: 0.22
Nodes (5): CommonWords, NameFixer, Piece, WordLearner, Suggestion

### Community 122 - "WidgetBoard"
Cohesion: 0.20
Nodes (4): .slots, .body, WidgetBoard, .body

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
Cohesion: 0.17
Nodes (15): NookNotes, .note, .openCount, Saved, Todo, NoteCard, .body, NoteEditor (+7 more)

### Community 134 - "StatusStrip"
Cohesion: 0.09
Nodes (16): .body, BluetoothGlyph, .body, ClockText, .body, StatusButtonStyle, StatusStrip, .bluetooth (+8 more)

### Community 135 - "DictationText"
Cohesion: 0.20
Nodes (3): LiveTextTests, FormatterNamesTests, WordLearnerTests

### Community 137 - "HistoryTools.kt"
Cohesion: 0.21
Nodes (3): HistoryTools, Item, Stats

### Community 138 - "FeatureSettings"
Cohesion: 0.11
Nodes (15): FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder, .focusRounds (+7 more)

### Community 139 - "Palette"
Cohesion: 0.11
Nodes (10): matchSystemBars(), Palette, RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING (+2 more)

### Community 140 - "CalendarWidget"
Cohesion: 0.27
Nodes (3): CalendarWidget, .body, .calendar

### Community 141 - ".body"
Cohesion: 0.20
Nodes (3): Permissions, .micStatus, .body

### Community 142 - "Accent"
Cohesion: 0.07
Nodes (29): Accent, blue, .color, custom, graphite, green, .id, orange (+21 more)

### Community 143 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 144 - "HistoryEntry"
Cohesion: 0.16
Nodes (5): History, .stats, HistoryEntry, .body, .filtered

### Community 145 - "StripView"
Cohesion: 0.10
Nodes (7): DockMenuItem, DockPanel, .canBecomeKey, .canBecomeMain, EdgeStrip, .canBecomeKey, StripView

### Community 146 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 147 - "write"
Cohesion: 0.13
Nodes (15): jobs, judge, write, needs, runs-on, timeout-minutes, mode, flag (+7 more)

### Community 148 - ".body"
Cohesion: 0.11
Nodes (12): .body, DictationWidget, .body, .last, .status, TrayWidget, BatteryWidget, MusicWidget (+4 more)

### Community 149 - ".turnOn"
Cohesion: 0.17
Nodes (5): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol

### Community 150 - "WidgetHeader"
Cohesion: 0.22
Nodes (3): FocusLogWidget, .body, .list

### Community 151 - "WidgetHeader"
Cohesion: 0.31
Nodes (3): WorldClockWidget, .addMenu, .body

### Community 153 - "NotchGeometry"
Cohesion: 0.29
Nodes (3): NotchGeometry, .summary, .screenFrame

### Community 154 - "Updater"
Cohesion: 0.20
Nodes (8): UpdateRow, .body, .title, Updater, .automatic, Build, .currentBuild, Security

### Community 155 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 156 - ".deliver"
Cohesion: 0.23
Nodes (3): NookField, .question, .body

### Community 157 - "DateBlock"
Cohesion: 0.18
Nodes (10): DateBlock, .body, .plain, .body, ArtDiamond, .body, .body, FantasyDate (+2 more)

### Community 158 - "BarsView"
Cohesion: 0.20
Nodes (4): BreathingGlow, MusicBars, BarsView, .intrinsicContentSize

### Community 159 - "ControlCard"
Cohesion: 0.20
Nodes (14): ControlCard, ControlsPanel, .bluetooth, .power, .sound, .wifi, .wifiIcon, DeviceRow (+6 more)

### Community 161 - "Equatable"
Cohesion: 0.29
Nodes (3): Snippets, Entry, SnippetsTests

### Community 162 - "Design.swift"
Cohesion: 0.06
Nodes (20): PageHeader, .body, Panel, Token, .body, AdaptiveLabelStyle, DS, FlowLayout (+12 more)

### Community 163 - "AppDelegate"
Cohesion: 0.05
Nodes (12): AppDelegate, LoginItem, .isOn, MicWatcher, OtherCopies, DiscordKeys, .appURL, .running (+4 more)

### Community 164 - "MiniTimer"
Cohesion: 0.25
Nodes (7): GaugeRing, .body, .plain, FantasyRing, .body, PixelRing, .body

### Community 165 - "NowPlaying"
Cohesion: 0.15
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 166 - "Task"
Cohesion: 0.14
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 167 - "WidgetSize"
Cohesion: 0.14
Nodes (15): .widgetSizes, .body, WidgetHost, dock, .gap, notch, WidgetSize, .factor (+7 more)

### Community 168 - "MenusTab"
Cohesion: 0.22
Nodes (7): MenuRow, .body, MenusTab, .header, .itemList, .results, .searchField

### Community 169 - "publish-text-model.yml"
Cohesion: 0.06
Nodes (33): env, GH_TOKEN, TAG, TRAIN_RUN, tag, train_run, jobs, publish (+25 more)

### Community 170 - "DictationFormatterTests"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 172 - "WidgetBoardView"
Cohesion: 0.23
Nodes (8): EditStrip, .body, TileDrop, WidgetBoardView, .addButton, .body, .emptyBoard, WidgetTile

### Community 173 - "FocusLog"
Cohesion: 0.09
Nodes (13): .body, FocusDND, FocusLog, Entry, .folder, .today, .todayMinutes, FocusRounds (+5 more)

### Community 174 - "NoteMirror"
Cohesion: 0.22
Nodes (4): NoteMirror, .lastWrite, .url, .body

### Community 175 - "DockWidgetTile"
Cohesion: 0.19
Nodes (8): DiscordVoiceTile, .hoverText, DockWidgetTile, .body, .hovered, .hoverID, .open, .wide

### Community 176 - "DockSettings"
Cohesion: 0.08
Nodes (15): DockOptions, .body, DockSettings, .discordVoice, .effectiveOpacity, .effectiveStyle, .enabled, .glassOpacity (+7 more)

### Community 177 - "EngineError"
Cohesion: 0.29
Nodes (7): EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed

### Community 178 - "with"
Cohesion: 0.21
Nodes (12): steps, if, name, run, uses, with, key, merge-multiple (+4 more)

### Community 179 - "DockIcons"
Cohesion: 0.27
Nodes (4): DockIcons, DockNameTag, .body, .body

### Community 181 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 183 - "Preferred"
Cohesion: 0.33
Nodes (5): Preferred, .id, spotify, system, .title

### Community 184 - "Kind"
Cohesion: 0.22
Nodes (9): Kind, DASH, JOIN, MARK, NEWLINE, OPEN, PARAGRAPH, PAREN (+1 more)

### Community 185 - "Track"
Cohesion: 0.33
Nodes (3): .body, Track, trackTime()

### Community 186 - "Flash"
Cohesion: 0.22
Nodes (7): Flash, charging, level, lowBattery, newMessage, notice, timerDone

### Community 187 - "NookTheme"
Cohesion: 0.06
Nodes (27): CoreText, Font, NookTheme, .detail, fantasy, .id, pixel, standard (+19 more)

### Community 188 - "VisualEffect"
Cohesion: 0.36
Nodes (3): .body, .body, VisualEffect

### Community 189 - "make_vault.py"
Cohesion: 0.24
Nodes (4): rows(), area(), main(), note_names()

### Community 190 - "with"
Cohesion: 0.40
Nodes (5): with, if-no-files-found, key, name, path

### Community 191 - "SetupCard"
Cohesion: 0.24
Nodes (6): SetupCard, .allSet, .doneCount, .downloadFraction, StepRow, .body

### Community 192 - "UpdateError"
Cohesion: 0.29
Nodes (7): UpdateError, badReply, .errorDescription, notOurs, readOnly, signature, unzip

### Community 193 - "NotchStyle"
Cohesion: 0.22
Nodes (9): NotchStyle, .amber, .card, .cardRadius, .green, .row, .rowHover, .secondary (+1 more)

### Community 194 - "SettingsTab"
Cohesion: 0.24
Nodes (4): LevelBar, .body, SettingsTab, .body

### Community 196 - "PillPanel"
Cohesion: 0.31
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

### Community 198 - "GlassFill"
Cohesion: 0.11
Nodes (16): AppKitGlass, BottomRounded, FrostedBlur, GlassFill, .body, .edgeLight, .k, .olderGlass (+8 more)

### Community 199 - "pixel_font.py"
Cohesion: 0.38
Nodes (3): build(), draw(), rows()

### Community 200 - "Kind"
Cohesion: 0.22
Nodes (9): Kind, dash, join, mark, newline, open, paragraph, paren (+1 more)

### Community 201 - "Command"
Cohesion: 0.14
Nodes (12): Command, next, pause, play, previous, toggle, Command, next (+4 more)

### Community 203 - "StatusItems.swift"
Cohesion: 0.36
Nodes (4): AudioToolbox, CoreAudio, CoreWLAN, IOBluetooth

### Community 204 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 205 - "DictationScreen"
Cohesion: 0.11
Nodes (7): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN

### Community 206 - "Page"
Cohesion: 0.25
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

### Community 207 - "DictationPlace"
Cohesion: 0.29
Nodes (7): DictationPlace, bottom, .detail, .id, notch, pointer, .title

### Community 210 - "CardFill"
Cohesion: 0.50
Nodes (4): .body, .body, CardFill, .body

### Community 211 - "train"
Cohesion: 0.40
Nodes (5): train, if, needs, runs-on, timeout-minutes

### Community 212 - "FocusLength"
Cohesion: 0.29
Nodes (7): FocusLength, .id, long, .rest, short, .title, .work

### Community 214 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

### Community 215 - "State"
Cohesion: 0.29
Nodes (7): State, available, checking, failed, idle, installing, upToDate

### Community 222 - "NotchRoot"
Cohesion: 0.50
Nodes (3): NotchRoot, .flare, .radius

### Community 223 - ".now"
Cohesion: 0.33
Nodes (3): Darwin, MemoryRelief, WallpaperTest

## Knowledge Gaps
- **635 isolated node(s):** `libraryMissing`, `symbolMissing`, `modelMissing`, `openFailed`, `transcribeFailed` (+630 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1429 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **42 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `NookNotes`, `Phase`, `.body`, `WidgetHeader`, `ModelStore`, `DockWidgetPopup`, `.deliver`, `Recorder`, `Hotkey`, `AppDelegate`, `ObservableObject`, `FocusLog`, `AppKit`, `DictateTab`, `NotchPanel`, `NookTheme`, `.shootNotch`, `PillPanel`, `AVFoundation`?**
  _High betweenness centrality (0.122) - this node is a cross-community bridge._
- **Are the 6 inferred relationships involving `NotchSettings` (e.g. with `.body` and `.init()`) actually correct?**
  _`NotchSettings` has 6 INFERRED edges - model-reasoned connections that need verification._
- **What connects `libraryMissing`, `symbolMissing`, `modelMissing` to the rest of the system?**
  _635 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `WidgetKind` be split into smaller, more focused modules?**
  _Cohesion score 0.08333333333333333 - nodes in this community are weakly interconnected._
- **Why does `AppKit` connect `AppKit` to `NookCommand`, `NookNotes`, `DockView`, `Mover`, `StripView`, `NookDriver.swift`, `Foundation`, `.body`, `CardLabel`, `NotchSettings`, `Updater`, `DockWidgetPopup`, `View`, `Hotkey`, `Design.swift`, `View`, `AppDelegate`, `PillModel`, `MenusTab`, `WidgetBoardView`, `FocusLog`, `NoteMirror`, `DockSettings`, `MenuReader`, `NotchShape`, `NotchPanel`, `NookTheme`, `.shootNotch`, `SpotifyReader`, `GlassFill`, `NotchView.swift`, `ClipboardHistory`, `DockHider`, `StatusItems.swift`, `DockMiniParts.swift`, `Haptics`, `BrightnessKeys`, `FakePlayer.swift`, `.run`, `AppSettings`?**
  _High betweenness centrality (0.078) - this node is a cross-community bridge._
- **Should `MessagesReader` be split into smaller, more focused modules?**
  _Cohesion score 0.08414634146341464 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `Hotkey`, `Recorder.kt`, `.render`, `MainActivity.kt`, `Palette`, `DictationScreen`, `TextTask`?**
  _High betweenness centrality (0.074) - this node is a cross-community bridge._