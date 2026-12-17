# Graph Report - nook-discord  (2026-12-17)

## Corpus Check
- 194 files · ~168,210 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 29 file(s) not represented in the graph (top: .xml 18, (none) 6, .keystore 1)

## Summary
- 4056 nodes · 8251 edges · 225 communities (177 shown, 48 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 666 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `0a8442ec`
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
- Engine
- Ui.kt
- Dictation
- How Zach actually dictates
- What the Mac version can reuse
- MainActivity
- DictationFormatter
- NookDriver.swift
- LLM
- AppDelegate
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
- FlowLayout
- graph.yml
- build-engine.sh
- FileTray
- dictllm.c
- SettingsScreen.kt
- .body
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
- LevelEar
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
- .body
- rewrite-train.yml
- gen_rewrites.py
- steps
- Dictator
- FolderWatch
- SetupCard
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
- DictationText
- Ear
- CameraView
- NotchView.swift
- NameFixer
- WidgetBoard
- Kind
- WeatherReader
- DictationFormatterTest.kt
- NookCommand
- UpdateError
- NookNotes
- Mic
- StatusItems.swift
- .entries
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
- NSView
- NotchActions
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
- write
- Design.swift
- DiscordKeys
- Foundation
- NowPlaying
- Motion
- WidgetSize
- Equatable
- publish-text-model.yml
- tag
- DownloadWatcher
- WidgetBoardView
- FocusLog
- with
- DockWidgetTile
- DockSettings
- EngineError
- RecorderError
- DockIcons
- NotchShape
- DictationFormatterTests
- AirPodsWatcher
- Preferred
- Kind
- Track
- Flash
- NookTheme
- Haptics
- make_vault.py
- with
- Task
- Kind
- NotchStyle
- .body
- .format
- .offerToQuit
- make-signing-key.sh
- GlassFill
- pixel_font.py
- KeyView
- Command
- XCTestCase
- CleanupGuardTests
- GlowStrength
- ClipboardCard
- WidgetHost
- .sync
- build-llm.sh
- bundle.sh
- PressGrow
- MusicSides
- StatusStrip
- Page
- Status
- State
- Pane
- Kind
- NoteEditor
- Snippets
- RowButtonStyle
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
7. `DictationScreen` - 38 edges
8. `MainActivity` - 38 edges
9. `LLM` - 36 edges
10. `MenuReader` - 35 edges

## Surprising Connections (you probably didn't know these)
- `Layers` --references--> `HistoryTab`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/HistoryTab.swift
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `House UI checklist` --references--> `DS`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `House UI checklist` --references--> `HangingQuote`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `The rules` --references--> `HangingQuote`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift

## Import Cycles
- None detected.

## Communities (225 total, 48 thin omitted)

### Community 0 - "String"
Cohesion: 0.12
Nodes (8): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "WidgetKind"
Cohesion: 0.09
Nodes (23): .dockUnits, WidgetKind, battery, .blurb, calendar, capture, dictation, discord (+15 more)

### Community 2 - "MessagesReader"
Cohesion: 0.06
Nodes (16): MessagesReader, Access, granted, needed, unknown, .folder, Message, MessagesWidget (+8 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.21
Nodes (12): DictationFormatter, Break, Command, Config, Dash, Join, Mark, Open (+4 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "DockView"
Cohesion: 0.12
Nodes (17): DockOutline, DockTrash, DockView, .attached, .body, .divider, .flare, .glass (+9 more)

### Community 6 - "SystemControls"
Cohesion: 0.13
Nodes (6): .body, SystemControls, .canSetBluetooth, Device, .id, Output

### Community 7 - "Engine"
Cohesion: 0.15
Nodes (3): Download, Engine, Result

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
Cohesion: 0.07
Nodes (9): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN, MainActivity (+1 more)

### Community 16 - "DictationFormatter"
Cohesion: 0.19
Nodes (11): DictationFormatter, Command, Piece, dash, join, lineBreak, mark, open (+3 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (40): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+32 more)

### Community 18 - "LLM"
Cohesion: 0.08
Nodes (15): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, LLMError, .errorDescription (+7 more)

### Community 19 - "AppDelegate"
Cohesion: 0.09
Nodes (4): AppDelegate, LoginItem, .isOn, MicWatcher

### Community 20 - "Test"
Cohesion: 0.17
Nodes (3): NameFixerTest, SnippetsTest, WordLearnerTest

### Community 21 - "CardLabel"
Cohesion: 0.17
Nodes (12): BatteryCard, .body, CardLabel, .body, ControlButton, .body, MusicCard, .body (+4 more)

### Community 22 - "NotchSettings"
Cohesion: 0.05
Nodes (34): MenuBarHider, .isHidden, NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch (+26 more)

### Community 23 - "steps"
Cohesion: 0.22
Nodes (16): steps, GH_REPO, GH_TOKEN, SIGNING_P12_BASE64, SIGNING_P12_PASSWORD, steps, steps, steps (+8 more)

### Community 24 - "Engine"
Cohesion: 0.09
Nodes (7): Engine, API, .hostName, .isLoaded, .isLoadedNow, .residentBytes, Result

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.08
Nodes (16): CryptoKit, .lastRecordingURL, .url, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText (+8 more)

### Community 27 - "DockWidgetPopup"
Cohesion: 0.18
Nodes (5): DockWidgetPanel, DockWidgetPopup, PopupPanel, .canBecomeKey, .canBecomeMain

### Community 29 - "View"
Cohesion: 0.08
Nodes (40): ExtrasOptions, .body, FocusExtrasRows, AccentSwatches, .body, ClosedOptions, .body, ClosedPreview (+32 more)

### Community 30 - "Recorder"
Cohesion: 0.12
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "String"
Cohesion: 0.20
Nodes (8): CleanupGuard, Re, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 32 - "Stats"
Cohesion: 0.17
Nodes (5): HistoryTools, Item, Stats, HistoryToolsTests, .cal

### Community 33 - "Recorder.kt"
Cohesion: 0.08
Nodes (11): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, Recorder (+3 more)

### Community 34 - "PillModel"
Cohesion: 0.07
Nodes (28): .body, .keySymbol, .body, ClosedNotch, .leftEar, .musicEars, .musicShared, .peek (+20 more)

### Community 35 - "View"
Cohesion: 0.12
Nodes (29): DockMini, .body, .preview, InfoBlock, .body, MiniBattery, .body, MiniCalendar (+21 more)

### Community 36 - "NotchMotion"
Cohesion: 0.17
Nodes (6): EasedBubble, NotchMotion, .grow, .openIn, .openOut, .body

### Community 37 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "ObservableObject"
Cohesion: 0.12
Nodes (10): DockController, .bottomGap, .screen, State, .menuOpen, DockPanel, .canBecomeKey, .canBecomeMain (+2 more)

### Community 39 - "FlowLayout"
Cohesion: 0.27
Nodes (3): FlowLayout, Row, .body

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 42 - "FileTray"
Cohesion: 0.26
Nodes (5): FileTray, Item, .body, FileTile, .body

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "SettingsScreen.kt"
Cohesion: 0.08
Nodes (3): Page, SettingsScreen, TestActions

### Community 45 - ".body"
Cohesion: 0.31
Nodes (7): PageHeader, .body, Panel, Token, .body, .body, .body

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.12
Nodes (14): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, name, on (+6 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "AppKit"
Cohesion: 0.14
Nodes (9): AppKit, ApplicationServices, Combine, EventKit, ImageIO, ServiceManagement, SQLite3, SwiftUI (+1 more)

### Community 49 - "ThemeArt.swift"
Cohesion: 0.10
Nodes (33): .body, .body, .body, .body, .body, ArtInk, .goldBand, FantasyBars (+25 more)

### Community 50 - "DictateTab"
Cohesion: 0.15
Nodes (7): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount, Tip

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.10
Nodes (12): MenuItem, MenuReader, .query, TopMenu, MenuRow, .body, MenusTab, .body (+4 more)

### Community 53 - "NotchModel"
Cohesion: 0.07
Nodes (21): NotchModel, .earWidth, .sharesMusic, .showsEars, .showsMusic, .showsPeek, .showsTimer, Tab (+13 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "steps"
Cohesion: 0.07
Nodes (26): runs-on, steps, env, BUILD, GH_REPO, GH_TOKEN, RUN_ID, jobs (+18 more)

### Community 57 - "NotchPanel"
Cohesion: 0.08
Nodes (7): HomeTab, .body, FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain, .screenFrame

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
Cohesion: 0.08
Nodes (3): SettingsActivity, Listener, matchSystemBars()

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
Cohesion: 0.33
Nodes (5): EarWidthKey, MeasuredWidthKey, OpenNotch, .body, .tabMeasures

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "Leftovers"
Cohesion: 0.19
Nodes (3): Leftovers, Item, Scan

### Community 74 - "ClipboardHistory"
Cohesion: 0.15
Nodes (4): ClipboardHistory, Clip, NookData, .folder

### Community 75 - "DockHider"
Cohesion: 0.12
Nodes (5): DockHider, .isHidden, .snapshotURL, Log, os

### Community 76 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 77 - "ModelHost"
Cohesion: 0.11
Nodes (13): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, HostedModel, LockedFlag (+5 more)

### Community 78 - "GlowView"
Cohesion: 0.15
Nodes (10): GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion, .sparkWidth (+2 more)

### Community 79 - "DockMiniParts.swift"
Cohesion: 0.07
Nodes (29): BatteryGlyph, .plain, CoffeeCup, .plain, CupShape, DockLook, .block, .corner (+21 more)

### Community 80 - "NookTimer"
Cohesion: 0.14
Nodes (7): NookTimer, .isActive, .isRunning, NoteMirror, .lastWrite, .url, .running

### Community 81 - "NextMeeting"
Cohesion: 0.13
Nodes (6): NextMeeting, Access, denied, granted, unknown, Meeting

### Community 82 - "json"
Cohesion: 0.14
Nodes (18): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request() (+10 more)

### Community 83 - "fantasy_wallpaper.py"
Cohesion: 0.12
Nodes (15): col(), down(), fbm(), fbm1d(), lerp(), ridge_mask(), smooth(), tower() (+7 more)

### Community 84 - "with"
Cohesion: 0.06
Nodes (44): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+36 more)

### Community 85 - "inputs"
Cohesion: 0.11
Nodes (18): default, description, required, default, description, required, extra_run, extra_run2 (+10 more)

### Community 86 - ".body"
Cohesion: 0.19
Nodes (7): ClockText, .body, .body, SystemStatus, .macOSMajor, WiFiBars, .body

### Community 87 - "rewrite-train.yml"
Cohesion: 0.13
Nodes (14): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, name, on (+6 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "steps"
Cohesion: 0.08
Nodes (25): concurrency, cancel-in-progress, group, GH_REPO, GH_TOKEN, jobs, shots, name (+17 more)

### Community 90 - "Dictator"
Cohesion: 0.15
Nodes (4): Dictator, PillPanel, .canBecomeKey, .canBecomeMain

### Community 91 - "FolderWatch"
Cohesion: 0.14
Nodes (4): FolderWatch, ScreenshotShelf, .folder, XAttr

### Community 92 - "SetupCard"
Cohesion: 0.15
Nodes (9): TimeLeft, .textModelStatus, SetupCard, .allSet, .doneCount, .downloadFraction, .modelDetail, StepRow (+1 more)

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
Cohesion: 0.29
Nodes (5): History, Entry, HistoryActivity, dp(), rounded()

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "CaseIterable"
Cohesion: 0.06
Nodes (30): SettingsPage, closed, dictation, dock, extras, general, home, menuBar (+22 more)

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
Cohesion: 0.23
Nodes (3): FakeModel, .isLoadedNow, ModelHostTests

### Community 106 - ".body"
Cohesion: 0.19
Nodes (6): AppWindows, Window, DiscordControl, DockBadges, .openDiscord, .body

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "WidgetSettings"
Cohesion: 0.18
Nodes (14): WidgetSettings, .calendarDots, .capture, CaptureTarget, appleNotes, .id, obsidian, .title (+6 more)

### Community 111 - "AppSettings"
Cohesion: 0.07
Nodes (26): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+18 more)

### Community 112 - "DictationText"
Cohesion: 0.09
Nodes (16): AVFoundation, DictationText, Layers, MainView, .body, SidebarFooter, .body, .dot (+8 more)

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 116 - "CameraView"
Cohesion: 0.20
Nodes (5): CameraPreview, CameraView, MirrorCard, .body, TodosCard

### Community 117 - "NotchView.swift"
Cohesion: 0.14
Nodes (13): .body, .rightEar, CoverArt, .body, EarView, .body, .shown, NotchChips (+5 more)

### Community 120 - "NameFixer"
Cohesion: 0.22
Nodes (5): CommonWords, NameFixer, Piece, WordLearner, Suggestion

### Community 122 - "WidgetBoard"
Cohesion: 0.14
Nodes (7): .slots, .body, WidgetBoard, .available, .body, TileDrop, .body

### Community 125 - "Kind"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "WeatherReader"
Cohesion: 0.17
Nodes (6): WeatherReader, .fahrenheit, Report, WeatherWidget, .body, .pickPlace

### Community 130 - "NookCommand"
Cohesion: 0.17
Nodes (8): Apps, NookCommand, focus, music, .notice, open, stopTimer, timer

### Community 131 - "UpdateError"
Cohesion: 0.09
Nodes (9): .detail, UpdateCheck, UpdateError, badReply, .errorDescription, notOurs, readOnly, signature (+1 more)

### Community 132 - "NookNotes"
Cohesion: 0.20
Nodes (12): NookNotes, .note, .openCount, Saved, Todo, NoteCard, .body, .body (+4 more)

### Community 134 - "StatusItems.swift"
Cohesion: 0.19
Nodes (7): AudioToolbox, CoreAudio, CoreWLAN, .body, BluetoothGlyph, .body, StatusButtonStyle

### Community 137 - "HistoryTools.kt"
Cohesion: 0.21
Nodes (3): HistoryTools, Item, Stats

### Community 138 - "FeatureSettings"
Cohesion: 0.10
Nodes (16): FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder, .focusRounds (+8 more)

### Community 139 - "Palette"
Cohesion: 0.07
Nodes (19): divider(), FlowRow, hangQuote(), LevelMeter, Palette, RecordButton, Mode, DISABLED (+11 more)

### Community 140 - "CalendarWidget"
Cohesion: 0.25
Nodes (3): CalendarWidget, .body, .calendar

### Community 141 - ".body"
Cohesion: 0.16
Nodes (4): Permissions, .micStatus, .body, .body

### Community 142 - "Accent"
Cohesion: 0.07
Nodes (28): Accent, blue, .color, custom, graphite, green, .id, orange (+20 more)

### Community 143 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 144 - "HistoryEntry"
Cohesion: 0.09
Nodes (12): History, .stats, HistoryEntry, .item, HistoryRow, .meta, HistoryTab, .body (+4 more)

### Community 146 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 148 - "NotchActions"
Cohesion: 0.15
Nodes (7): .body, DictationWidget, .body, .last, .status, WidgetHeader, .body

### Community 149 - ".turnOn"
Cohesion: 0.15
Nodes (5): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol

### Community 151 - "WidgetHeader"
Cohesion: 0.31
Nodes (3): WorldClockWidget, .addMenu, .body

### Community 154 - "Updater"
Cohesion: 0.22
Nodes (6): .body, Updater, .automatic, Build, .currentBuild, Security

### Community 155 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 156 - ".deliver"
Cohesion: 0.23
Nodes (3): NookField, .question, .body

### Community 157 - "DateBlock"
Cohesion: 0.12
Nodes (15): DateBlock, .body, .plain, .body, .body, ArtDiamond, .body, .body (+7 more)

### Community 158 - "BarsView"
Cohesion: 0.21
Nodes (4): BreathingGlow, MusicBars, BarsView, .intrinsicContentSize

### Community 159 - "ControlCard"
Cohesion: 0.30
Nodes (11): ControlCard, ControlsPanel, .bluetooth, .power, .sound, .wifi, .wifiIcon, DeviceRow (+3 more)

### Community 161 - "write"
Cohesion: 0.13
Nodes (15): jobs, judge, write, needs, runs-on, timeout-minutes, mode, flag (+7 more)

### Community 162 - "Design.swift"
Cohesion: 0.11
Nodes (9): AdaptiveLabelStyle, DS, HangingQuote, .body, HoverGrow, View, .body, .split (+1 more)

### Community 163 - "DiscordKeys"
Cohesion: 0.14
Nodes (8): DiscordKeys, .appURL, .running, DiscordTest, DiscordWidget, .body, .count, DockBadge

### Community 164 - "Foundation"
Cohesion: 0.17
Nodes (3): Foundation, IOBluetooth, Demo

### Community 165 - "NowPlaying"
Cohesion: 0.15
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 166 - "Motion"
Cohesion: 0.20
Nodes (10): Motion, bars, breathe, .detail, .glows, .id, off, pulse (+2 more)

### Community 167 - "WidgetSize"
Cohesion: 0.18
Nodes (11): .widgetSizes, WidgetSize, .factor, .id, large, .letter, medium, .next (+3 more)

### Community 168 - "Equatable"
Cohesion: 0.29
Nodes (3): Snippets, Entry, SnippetsTests

### Community 169 - "publish-text-model.yml"
Cohesion: 0.14
Nodes (12): env, TAG, TRAIN_RUN, jobs, publish, name, permissions, actions (+4 more)

### Community 170 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 172 - "WidgetBoardView"
Cohesion: 0.42
Nodes (6): EditStrip, WidgetBoardView, .addButton, .body, .emptyBoard, WidgetTile

### Community 173 - "FocusLog"
Cohesion: 0.09
Nodes (13): .body, FocusDND, FocusLog, Entry, .folder, .today, .todayMinutes, FocusRounds (+5 more)

### Community 174 - "with"
Cohesion: 0.21
Nodes (12): steps, if, name, run, uses, with, key, merge-multiple (+4 more)

### Community 175 - "DockWidgetTile"
Cohesion: 0.17
Nodes (9): DiscordVoiceTile, .hoverText, DockWidgetList, .ordered, DockWidgetTile, .hovered, .hoverID, .open (+1 more)

### Community 176 - "DockSettings"
Cohesion: 0.05
Nodes (34): DockOptions, .body, DockSettings, .discordVoice, .effectiveOpacity, .effectiveStyle, .enabled, .glassOpacity (+26 more)

### Community 177 - "EngineError"
Cohesion: 0.29
Nodes (7): EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed

### Community 178 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 179 - "DockIcons"
Cohesion: 0.30
Nodes (4): DockIcons, DockNameTag, .body, .body

### Community 181 - "DictationFormatterTests"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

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

### Community 189 - "make_vault.py"
Cohesion: 0.24
Nodes (4): rows(), area(), main(), note_names()

### Community 190 - "with"
Cohesion: 0.40
Nodes (5): with, if-no-files-found, key, name, path

### Community 191 - "Task"
Cohesion: 0.14
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 192 - "Kind"
Cohesion: 0.20
Nodes (9): Kind, dash, join, mark, newline, open, paragraph, paren (+1 more)

### Community 193 - "NotchStyle"
Cohesion: 0.20
Nodes (9): NotchStyle, .amber, .card, .cardRadius, .green, .row, .rowHover, .secondary (+1 more)

### Community 194 - ".body"
Cohesion: 0.28
Nodes (6): MeetingCard, .content, BatteryWidget, MusicWidget, WidgetView, .body

### Community 198 - "GlassFill"
Cohesion: 0.06
Nodes (31): .body, AppKitGlass, BottomRounded, FrostedBlur, .body, GlassFill, .body, .edgeLight (+23 more)

### Community 199 - "pixel_font.py"
Cohesion: 0.38
Nodes (3): build(), draw(), rows()

### Community 201 - "Command"
Cohesion: 0.14
Nodes (12): Command, next, pause, play, previous, toggle, Command, next (+4 more)

### Community 202 - "XCTestCase"
Cohesion: 0.20
Nodes (3): LiveText, LiveTextTests, FormatterNamesTests

### Community 204 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 205 - "ClipboardCard"
Cohesion: 0.13
Nodes (14): .body, .body, ClipboardCard, .body, ClipRow, .body, FilesCard, .dropHint (+6 more)

### Community 206 - "WidgetHost"
Cohesion: 0.43
Nodes (4): WidgetHost, dock, .gap, notch

### Community 210 - "PressGrow"
Cohesion: 0.29
Nodes (4): .body, PressGrow, TimerCard, .idle

### Community 211 - "MusicSides"
Cohesion: 0.29
Nodes (7): MusicSides, brief, .detail, .id, share, takeOver, .title

### Community 212 - "StatusStrip"
Cohesion: 0.33
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 213 - "Page"
Cohesion: 0.25
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

### Community 214 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

### Community 215 - "State"
Cohesion: 0.29
Nodes (7): State, available, checking, failed, idle, installing, upToDate

### Community 216 - "Pane"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

### Community 217 - "Kind"
Cohesion: 0.33
Nodes (6): Kind, focus, .icon, rest, timer, .title

### Community 218 - "NoteEditor"
Cohesion: 0.47
Nodes (3): NoteEditor, .body, NoteWindow

### Community 220 - "RowButtonStyle"
Cohesion: 0.40
Nodes (3): .body, .body, RowButtonStyle

### Community 222 - "NotchRoot"
Cohesion: 0.50
Nodes (3): NotchRoot, .flare, .radius

### Community 223 - ".now"
Cohesion: 0.33
Nodes (3): Darwin, MemoryRelief, WallpaperTest

## Knowledge Gaps
- **635 isolated node(s):** `CoreText`, `standard`, `pixel`, `fantasy`, `.id` (+630 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1430 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **48 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `Hotkey`, `NookNotes`, `ObservableObject`, `NookTheme`, `FocusLog`, `Phase`, `DictationText`, `DictateTab`, `AppDelegate`, `NotchActions`, `WidgetHeader`, `NotchPanel`, `ModelStore`, `DockWidgetPopup`, `.deliver`, `.shootNotch`, `Recorder`?**
  _High betweenness centrality (0.097) - this node is a cross-community bridge._
- **Are the 6 inferred relationships involving `NotchSettings` (e.g. with `.body` and `.init()`) actually correct?**
  _`NotchSettings` has 6 INFERRED edges - model-reasoned connections that need verification._
- **What connects `CoreText`, `standard`, `pixel` to the rest of the system?**
  _635 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `String` be split into smaller, more focused modules?**
  _Cohesion score 0.12121212121212122 - nodes in this community are weakly interconnected._
- **Why does `AppKit` connect `AppKit` to `NookCommand`, `StatusItems.swift`, `Mover`, `StripView`, `NookDriver.swift`, `CardLabel`, `NotchSettings`, `Updater`, `View`, `Hotkey`, `Design.swift`, `View`, `Foundation`, `PillModel`, `FocusLog`, `DockWidgetTile`, `DockSettings`, `MenuReader`, `NotchShape`, `NotchPanel`, `NookTheme`, `Haptics`, `.shootNotch`, `SpotifyReader`, `.body`, `.offerToQuit`, `GlassFill`, `KeyView`, `Leftovers`, `ClipboardHistory`, `DockHider`, `ClipboardCard`, `DockMiniParts.swift`, `NookTimer`, `Dictator`, `BrightnessKeys`, `FakePlayer.swift`, `.run`, `AppSettings`, `CameraView`, `NotchView.swift`?**
  _High betweenness centrality (0.074) - this node is a cross-community bridge._
- **Should `WidgetKind` be split into smaller, more focused modules?**
  _Cohesion score 0.08695652173913043 - nodes in this community are weakly interconnected._
- **Why does `NotchSettings` connect `NotchSettings` to `NookNotes`, `StatusItems.swift`, `CalendarWidget`, `Accent`, `OpenDelay`, `NotchActions`, `CardLabel`, `WidgetHeader`, `View`, `BarsView`, `ControlCard`, `PillModel`, `Motion`, `ObservableObject`, `FileTray`, `DockSettings`, `NotchModel`, `.body`, `NotchView.swift`, `GlowStrength`, `ClipboardCard`, `GlowView`, `PressGrow`, `MusicSides`, `StatusStrip`, `.body`, `NotchRoot`, `CaseIterable`, `Ear`, `CameraView`, `NotchView.swift`?**
  _High betweenness centrality (0.059) - this node is a cross-community bridge._