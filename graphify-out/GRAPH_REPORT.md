# Graph Report - dictation-app  (2026-12-17)

## Corpus Check
- 193 files · ~166,560 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 28 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 4006 nodes · 8107 edges · 224 communities (167 shown, 57 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 646 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `c901ab88`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- String
- WidgetKind
- MessagesReader
- DictationFormatter
- steps
- TextModel
- SystemControls
- Ui.kt
- Dictation
- House UI checklist
- What the Mac version can reuse
- MainActivity
- Token
- NookDriver.swift
- LLM
- ModelClient
- Test
- CardLabel
- NotchSettings
- steps
- Engine
- with
- ModelStore
- Tab
- ScreenshotTest.kt
- .body
- Recorder
- String
- HistoryEntry
- Recorder.kt
- PillModel
- DockMiniWidgets.swift
- NotchMotion
- Inserter
- Task
- View
- graph.yml
- build-engine.sh
- .missingNumbers
- dictllm.c
- ModelHost
- DictationText
- rewrite-retry-eval.yml
- steps
- AppKit
- ThemeArt.swift
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- OpenDelay
- DockOptions
- NotchPanel
- Dictation for Mac
- Package.swift
- CameraView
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
- AppDelegate
- ClipboardHistory
- SettingsScreen.kt
- test_helper.py
- ModelHost
- GlowView
- DockMiniParts.swift
- EdgeStrip
- NextMeeting
- json
- fantasy_wallpaper.py
- with
- inputs
- AppKit
- rewrite-train.yml
- gen_rewrites.py
- steps
- Dictator
- FolderWatch
- TextModel
- .sync
- with
- build.yml
- jobs
- PlacedGlass
- .render
- publish
- CaseIterable
- on
- Test
- .swiftlint.yml
- env
- FocusLogWidget
- teacher
- env
- Identifiable
- .isRequest
- NotchActions
- AppSettings
- SwiftUI
- Ear
- CameraView
- DictationScreen
- NameFixer
- Mics
- Kind
- WeatherReader
- DictationFormatterTest.kt
- NookCommand
- Updater
- NookNotes
- .handle
- Foundation
- .entries
- Mover
- HistoryTools.kt
- FeatureSettings
- Palette
- .sync
- .body
- Accent
- .run
- DictationFormatter
- StripView
- done
- NotchActions
- ObservableObject
- NotchTabs.swift
- OtherCopies
- BrightnessKeys
- .refresh
- ThemeEdge
- TextTask
- .deliver
- State
- .unload
- CalendarWidget
- Hotkey
- Snippets
- CGFloat
- DiscordWidget
- API
- NowPlaying
- DockIcons
- WidgetSize
- DockOptions
- publish-text-model.yml
- tag
- DownloadWatcher
- WidgetBoardView
- FocusDND
- NotchMask
- EngineError
- DockSettings
- StatusItems.swift
- PlacedGlass
- DockIcons
- NotchShape
- DictationFormatterTests
- .sync
- Pane
- Kind
- Track
- SettingsTab
- NookTheme
- done
- make_vault.py
- publish-look
- build-llm.sh
- RecorderError
- NotchStyle
- WidgetHeader
- Kind
- Flash
- Piece
- GlassFill
- pixel_font.py
- DictationPlace
- Motion
- FocusLog
- FocusLength
- MusicSides
- UpdateError
- FantasyRing
- AppKitGlass
- DockIcon
- FocusLength
- Snippets
- DockIcon
- train
- StatusStrip
- Status
- Access
- NoteMirror
- .sync
- Log
- VisualEffect
- FakePlayer.swift
- StatusButtonStyle
- .unload

## God Nodes (most connected - your core abstractions)
1. `NotchModel` - 59 edges
2. `NotchSettings` - 58 edges
3. `Dictator` - 44 edges
4. `WidgetKind` - 42 edges
5. `ModelStore` - 40 edges
6. `NowPlaying` - 39 edges
7. `DictationScreen` - 38 edges
8. `MainActivity` - 38 edges
9. `LLM` - 36 edges
10. `MenuReader` - 35 edges

## Surprising Connections (you probably didn't know these)
- `Layers` --references--> `HistoryTab`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/HistoryTab.swift
- `House UI checklist` --references--> `LevelMeter`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `One component system, every state` --references--> `LevelMeter`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `Palette`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `RecordButton`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (224 total, 57 thin omitted)

### Community 0 - "String"
Cohesion: 0.18
Nodes (7): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry

### Community 1 - "WidgetKind"
Cohesion: 0.08
Nodes (24): WidgetBoard, .available, WidgetKind, battery, .blurb, calendar, capture, dictation (+16 more)

### Community 2 - "MessagesReader"
Cohesion: 0.10
Nodes (13): MessagesReader, Access, granted, needed, unknown, .folder, Message, MessagesWidget (+5 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.20
Nodes (12): DictationFormatter, Break, Command, Config, Dash, Join, Mark, Open (+4 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "TextModel"
Cohesion: 0.11
Nodes (19): DockOutline, DockTrash, DockView, .attached, .body, .divider, .flare, .glass (+11 more)

### Community 6 - "SystemControls"
Cohesion: 0.15
Nodes (6): .sound, SystemControls, .canSetBluetooth, Device, .id, Output

### Community 8 - "Ui.kt"
Cohesion: 0.06
Nodes (8): afterTextChanged(), TextWatcher, divider(), face(), FlowRow, iconButton(), oval(), pressGrow()

### Community 9 - "Dictation"
Cohesion: 0.29
Nodes (6): Builds, Dictation, How a dictation flows, Measured, Memory and disk, Where things are

### Community 11 - "House UI checklist"
Cohesion: 0.12
Nodes (14): hangQuote(), graphify, UI, How a UI change gets made, How Zach actually dictates, Mac (MacBook M3, 8 GB), Phone (Galaxy S26 Ultra, often with Galaxy Buds), Before you ship a UI change (+6 more)

### Community 12 - "What the Mac version can reuse"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 15 - "MainActivity"
Cohesion: 0.09
Nodes (5): Download, Engine, Result, MainActivity, Listener

### Community 16 - "Token"
Cohesion: 0.21
Nodes (5): Command, Config, Token, .key, Word

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (40): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+32 more)

### Community 18 - "LLM"
Cohesion: 0.06
Nodes (28): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, LLMError, .errorDescription (+20 more)

### Community 19 - "ModelClient"
Cohesion: 0.10
Nodes (4): AppDelegate, LoginItem, .isOn, MicWatcher

### Community 20 - "Test"
Cohesion: 0.18
Nodes (3): NameFixerTest, SnippetsTest, WordLearnerTest

### Community 21 - "CardLabel"
Cohesion: 0.13
Nodes (15): BatteryCard, .body, CardLabel, .body, ControlButton, .body, MeetingCard, .body (+7 more)

### Community 22 - "NotchSettings"
Cohesion: 0.06
Nodes (28): MenuBarHider, .isHidden, NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch (+20 more)

### Community 23 - "steps"
Cohesion: 0.22
Nodes (16): steps, GH_REPO, GH_TOKEN, SIGNING_P12_BASE64, SIGNING_P12_PASSWORD, steps, steps, steps (+8 more)

### Community 24 - "Engine"
Cohesion: 0.11
Nodes (13): Engine, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed (+5 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (15): .lastRecordingURL, .url, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL (+7 more)

### Community 27 - "Tab"
Cohesion: 0.11
Nodes (15): DockWidgetList, .body, .ordered, DockWidgetPanel, DockWidgetPopup, DockWidgetTile, .body, .hovered (+7 more)

### Community 29 - ".body"
Cohesion: 0.21
Nodes (8): HomeSizeSection, .body, NoteVaultSection, .body, WidgetListSection, .ordered, WidgetOptions, .body

### Community 30 - "Recorder"
Cohesion: 0.11
Nodes (5): Recorder, .isRecording, Link, .peakLevel, Wav

### Community 31 - "String"
Cohesion: 0.20
Nodes (8): CleanupGuard, Re, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 32 - "HistoryEntry"
Cohesion: 0.06
Nodes (18): History, .stats, HistoryEntry, .item, HistoryRow, .body, .meta, HistoryTab (+10 more)

### Community 33 - "Recorder.kt"
Cohesion: 0.10
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "PillModel"
Cohesion: 0.06
Nodes (29): .body, .keySymbol, Tip, .body, LevelEar, .body, .leftEar, .peek (+21 more)

### Community 35 - "DockMiniWidgets.swift"
Cohesion: 0.08
Nodes (41): DateBlock, .plain, PreviewRow, .body, SymbolTile, .plain, DockMini, .body (+33 more)

### Community 36 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 37 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "Task"
Cohesion: 0.13
Nodes (10): DockController, .bottomGap, .screen, State, .menuOpen, DockPanel, .canBecomeKey, .canBecomeMain (+2 more)

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "ModelHost"
Cohesion: 0.22
Nodes (3): FakeModel, .isLoadedNow, ModelHostTests

### Community 45 - "DictationText"
Cohesion: 0.10
Nodes (19): Layers, One component system, every state, PageHeader, .body, Panel, Token, .body, AdaptiveLabelStyle (+11 more)

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "AppKit"
Cohesion: 0.15
Nodes (6): AppKit, ApplicationServices, Combine, EventKit, ImageIO, DockMenuItem

### Community 49 - "ThemeArt.swift"
Cohesion: 0.09
Nodes (38): .body, .body, .body, .body, .body, ArtDiamond, .body, ArtInk (+30 more)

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
Cohesion: 0.08
Nodes (16): NotchModel, .earWidth, Flash, charging, level, lowBattery, newMessage, notice (+8 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 57 - "NotchPanel"
Cohesion: 0.07
Nodes (7): NotchGeometry, .summary, FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain, .screenFrame

### Community 60 - "CameraView"
Cohesion: 0.14
Nodes (6): DockModel, Item, .openDiscord, .trashURL, DockIcon, .body

### Community 61 - ".shootNotch"
Cohesion: 0.18
Nodes (6): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens

### Community 62 - "publish"
Cohesion: 0.17
Nodes (12): publish, publish-look, permissions, contents, if, if, needs, permissions (+4 more)

### Community 63 - "SpotifyReader"
Cohesion: 0.11
Nodes (8): SpotifyReader, Command, next, pause, play, previous, toggle, .running

### Community 65 - "on"
Cohesion: 0.17
Nodes (12): runner, on, pull_request, push, workflow_dispatch, paths, branches, paths (+4 more)

### Community 66 - "cleanup_eval.py"
Cohesion: 0.18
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

### Community 70 - "look"
Cohesion: 0.25
Nodes (8): runs-on, timeout-minutes, jobs, build, look, needs, runs-on, timeout-minutes

### Community 71 - "NotchView.swift"
Cohesion: 0.11
Nodes (19): NotchDictationTab, .body, CoverArt, .body, EarView, .body, .shown, EarWidthKey (+11 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "AppDelegate"
Cohesion: 0.27
Nodes (3): Leftovers, Item, Scan

### Community 74 - "ClipboardHistory"
Cohesion: 0.07
Nodes (22): .body, .body, ClipboardHistory, Clip, FileTray, Item, NookData, .folder (+14 more)

### Community 75 - "SettingsScreen.kt"
Cohesion: 0.14
Nodes (3): DockHider, .isHidden, .snapshotURL

### Community 76 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 77 - "ModelHost"
Cohesion: 0.11
Nodes (13): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, HostedModel, LockedFlag (+5 more)

### Community 78 - "GlowView"
Cohesion: 0.09
Nodes (14): BreathingGlow, GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion (+6 more)

### Community 79 - "DockMiniParts.swift"
Cohesion: 0.09
Nodes (20): BatteryGlyph, .plain, CoffeeCup, .plain, CupShape, DockLook, .block, .corner (+12 more)

### Community 80 - "EdgeStrip"
Cohesion: 0.11
Nodes (15): TimerText, .body, NookTimer, .isActive, .isRunning, Kind, focus, .icon (+7 more)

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

### Community 86 - "AppKit"
Cohesion: 0.17
Nodes (8): .body, BluetoothGlyph, .body, .body, SystemStatus, .macOSMajor, WiFiBars, .body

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
Cohesion: 0.15
Nodes (4): Dictator, PillPanel, .canBecomeKey, .canBecomeMain

### Community 91 - "FolderWatch"
Cohesion: 0.13
Nodes (4): FolderWatch, ScreenshotShelf, .folder, XAttr

### Community 92 - "TextModel"
Cohesion: 0.19
Nodes (8): .body, SetupCard, .allSet, .body, .doneCount, .downloadFraction, StepRow, .body

### Community 93 - ".sync"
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
Cohesion: 0.10
Nodes (24): History, Entry, HistoryActivity, ButtonKind, FILLED, OUTLINED, TEXT, TONAL (+16 more)

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "CaseIterable"
Cohesion: 0.07
Nodes (28): SettingsPage, closed, dictation, dock, extras, general, home, menuBar (+20 more)

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - "FocusLogWidget"
Cohesion: 0.27
Nodes (5): WidgetHost, dock, .gap, notch, WidgetView

### Community 106 - "teacher"
Cohesion: 0.12
Nodes (18): name, runs-on, strategy, timeout-minutes, baselines, teacher, model, shard (+10 more)

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "Identifiable"
Cohesion: 0.18
Nodes (14): WidgetSettings, .calendarDots, .capture, CaptureTarget, appleNotes, .id, obsidian, .title (+6 more)

### Community 111 - "AppSettings"
Cohesion: 0.07
Nodes (27): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+19 more)

### Community 112 - "SwiftUI"
Cohesion: 0.21
Nodes (5): AVFoundation, DictationText, ServiceManagement, SwiftUI, XCTest

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 117 - "DictationScreen"
Cohesion: 0.10
Nodes (7): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN

### Community 120 - "NameFixer"
Cohesion: 0.22
Nodes (5): CommonWords, NameFixer, Piece, WordLearner, Suggestion

### Community 122 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 125 - "Kind"
Cohesion: 0.21
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "WeatherReader"
Cohesion: 0.17
Nodes (6): WeatherReader, .fahrenheit, Report, WeatherWidget, .body, .pickPlace

### Community 130 - "NookCommand"
Cohesion: 0.16
Nodes (9): Apps, NookCommand, focus, music, .notice, open, stopTimer, timer (+1 more)

### Community 131 - "Updater"
Cohesion: 0.21
Nodes (7): UpdateRow, .body, Updater, .automatic, Build, .currentBuild, Security

### Community 132 - "NookNotes"
Cohesion: 0.12
Nodes (18): NookNotes, .note, .openCount, Saved, Todo, MirrorCard, .body, NoteCard (+10 more)

### Community 134 - "Foundation"
Cohesion: 0.09
Nodes (6): CryptoKit, Foundation, LLMCheck, Demo, UpdateCheck, LiveText

### Community 135 - ".entries"
Cohesion: 0.20
Nodes (3): LiveTextTests, FormatterNamesTests, WordLearnerTests

### Community 137 - "HistoryTools.kt"
Cohesion: 0.19
Nodes (3): HistoryTools, Item, Stats

### Community 138 - "FeatureSettings"
Cohesion: 0.10
Nodes (15): FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder, .focusRounds (+7 more)

### Community 139 - "Palette"
Cohesion: 0.09
Nodes (11): LevelMeter, matchSystemBars(), Palette, RecordButton, Mode, DISABLED, IDLE, LISTENING (+3 more)

### Community 140 - ".sync"
Cohesion: 0.23
Nodes (3): CalendarWidget, .body, .calendar

### Community 142 - "Accent"
Cohesion: 0.07
Nodes (26): Accent, blue, .color, custom, graphite, green, .id, orange (+18 more)

### Community 143 - ".run"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 144 - "DictationFormatter"
Cohesion: 0.22
Nodes (8): DictationFormatter, Piece, dash, join, lineBreak, mark, open, word

### Community 146 - "done"
Cohesion: 0.29
Nodes (4): done, Capture, CaptureWidget, .status

### Community 148 - "NotchActions"
Cohesion: 0.16
Nodes (7): DictationWidget, .body, .last, .status, NotchActions, NotchSettings, TrayWidget

### Community 149 - "ObservableObject"
Cohesion: 0.15
Nodes (5): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol

### Community 150 - "NotchTabs.swift"
Cohesion: 0.10
Nodes (33): MiniNote, .body, ExtrasOptions, .body, FocusExtrasRows, AccentSwatches, .body, ClosedOptions (+25 more)

### Community 151 - "OtherCopies"
Cohesion: 0.31
Nodes (3): WorldClockWidget, .addMenu, .body

### Community 153 - ".refresh"
Cohesion: 0.22
Nodes (7): ClockText, .body, StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 154 - "ThemeEdge"
Cohesion: 0.20
Nodes (13): .body, .body, FantasyTrim, .body, GoldDiamond, .body, PixelBands, .body (+5 more)

### Community 155 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 156 - ".deliver"
Cohesion: 0.23
Nodes (3): NookField, .question, .body

### Community 157 - "State"
Cohesion: 0.11
Nodes (8): .detail, State, available, checking, failed, idle, installing, upToDate

### Community 161 - "Snippets"
Cohesion: 0.26
Nodes (6): ControlCard, DeviceRow, .body, OutputRow, .body, RowButtonStyle

### Community 162 - "CGFloat"
Cohesion: 0.17
Nodes (3): DS, HoverGrow, .split

### Community 163 - "DiscordWidget"
Cohesion: 0.18
Nodes (7): DiscordKeys, .appURL, .running, DiscordWidget, .body, .count, DockBadge

### Community 165 - "NowPlaying"
Cohesion: 0.08
Nodes (17): TrackProgress, NowPlaying, .available, Command, next, pause, play, previous (+9 more)

### Community 166 - "DockIcons"
Cohesion: 0.20
Nodes (10): Motion, bars, breathe, .detail, .glows, .id, off, pulse (+2 more)

### Community 167 - "WidgetSize"
Cohesion: 0.18
Nodes (11): .widgetSizes, WidgetSize, .factor, .id, large, .letter, medium, .next (+3 more)

### Community 168 - "DockOptions"
Cohesion: 0.31
Nodes (3): Snippets, Entry, SnippetsTests

### Community 169 - "publish-text-model.yml"
Cohesion: 0.14
Nodes (12): env, TAG, TRAIN_RUN, jobs, publish, name, permissions, actions (+4 more)

### Community 170 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 172 - "WidgetBoardView"
Cohesion: 0.18
Nodes (11): HomeTab, .body, EditStrip, .body, TileDrop, WidgetBoardView, .addButton, .body (+3 more)

### Community 173 - "FocusDND"
Cohesion: 0.19
Nodes (4): .body, FocusDND, FocusRounds, .inSession

### Community 174 - "NotchMask"
Cohesion: 0.11
Nodes (16): Tab, dictation, home, .icon, .id, menus, settings, .size (+8 more)

### Community 175 - "EngineError"
Cohesion: 0.27
Nodes (5): DockNameTag, .body, DiscordVoiceTile, .body, .hoverText

### Community 176 - "DockSettings"
Cohesion: 0.06
Nodes (32): DockSettings, .discordVoice, .effectiveOpacity, .effectiveStyle, .enabled, .glassOpacity, .glow, .hideSystemDock (+24 more)

### Community 177 - "StatusItems.swift"
Cohesion: 0.36
Nodes (4): AudioToolbox, CoreAudio, CoreWLAN, IOBluetooth

### Community 178 - "PlacedGlass"
Cohesion: 0.24
Nodes (4): PlacedGlass, .animatableData, Holder, .isFlipped

### Community 181 - "DictationFormatterTests"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 183 - "Pane"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

### Community 184 - "Kind"
Cohesion: 0.22
Nodes (9): Kind, DASH, JOIN, MARK, NEWLINE, OPEN, PARAGRAPH, PAREN (+1 more)

### Community 185 - "Track"
Cohesion: 0.31
Nodes (3): .body, Track, trackTime()

### Community 186 - "SettingsTab"
Cohesion: 0.20
Nodes (6): TimeLeft, LevelBar, .body, SettingsTab, .textModelStatus, .modelDetail

### Community 187 - "NookTheme"
Cohesion: 0.06
Nodes (28): CoreText, .title, .body, Font, NookTheme, .detail, fantasy, .id (+20 more)

### Community 189 - "make_vault.py"
Cohesion: 0.24
Nodes (4): rows(), area(), main(), note_names()

### Community 190 - "publish-look"
Cohesion: 0.40
Nodes (5): with, if-no-files-found, key, name, path

### Community 191 - "build-llm.sh"
Cohesion: 0.20
Nodes (3): FocusLogWidget, .body, .list

### Community 192 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 193 - "NotchStyle"
Cohesion: 0.22
Nodes (9): NotchStyle, .amber, .card, .cardRadius, .green, .row, .rowHover, .secondary (+1 more)

### Community 194 - "WidgetHeader"
Cohesion: 0.25
Nodes (5): .body, BatteryWidget, MusicWidget, WidgetHeader, .body

### Community 195 - "Kind"
Cohesion: 0.22
Nodes (9): Kind, dash, join, mark, newline, open, paragraph, paren (+1 more)

### Community 198 - "GlassFill"
Cohesion: 0.20
Nodes (12): BottomRounded, FrostedBlur, .body, GlassFill, .body, .edgeLight, .k, .olderGlass (+4 more)

### Community 199 - "pixel_font.py"
Cohesion: 0.38
Nodes (3): build(), draw(), rows()

### Community 200 - "DictationPlace"
Cohesion: 0.29
Nodes (7): DictationPlace, bottom, .detail, .id, notch, pointer, .title

### Community 201 - "Motion"
Cohesion: 0.21
Nodes (8): ControlsPanel, .bluetooth, .body, .power, .wifi, .wifiIcon, PaneLink, .body

### Community 202 - "FocusLog"
Cohesion: 0.32
Nodes (5): FocusLog, Entry, .folder, .today, .todayMinutes

### Community 203 - "FocusLength"
Cohesion: 0.29
Nodes (7): FocusLength, .id, long, .rest, short, .title, .work

### Community 204 - "MusicSides"
Cohesion: 0.29
Nodes (7): MusicSides, brief, .detail, .id, share, takeOver, .title

### Community 205 - "UpdateError"
Cohesion: 0.29
Nodes (7): UpdateError, badReply, .errorDescription, notOurs, readOnly, signature, unzip

### Community 206 - "FantasyRing"
Cohesion: 0.40
Nodes (5): .body, FantasyRing, .body, PixelRing, .body

### Community 212 - "train"
Cohesion: 0.40
Nodes (5): train, if, needs, runs-on, timeout-minutes

### Community 213 - "StatusStrip"
Cohesion: 0.13
Nodes (14): Page, dictate, history, .icon, .id, settings, snippets, words (+6 more)

### Community 214 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

### Community 215 - "Access"
Cohesion: 0.33
Nodes (4): Access, denied, granted, unknown

### Community 216 - "NoteMirror"
Cohesion: 0.33
Nodes (3): NoteMirror, .lastWrite, .url

## Knowledge Gaps
- **637 isolated node(s):** `.canBecomeKey`, `.canBecomeMain`, `Security`, `idle`, `checking` (+632 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1409 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **57 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `Hotkey`, `NookNotes`, `DictationText`, `NookTheme`, `.run`, `DictateTab`, `ModelClient`, `done`, `ObservableObject`, `NotchActions`, `NotchPanel`, `ModelStore`, `Tab`, `.deliver`, `.shootNotch`, `Recorder`, `build-llm.sh`?**
  _High betweenness centrality (0.106) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.canBecomeKey`, `.canBecomeMain`, `Security` to the rest of the system?**
  _637 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `WidgetKind` be split into smaller, more focused modules?**
  _Cohesion score 0.07807807807807808 - nodes in this community are weakly interconnected._
- **Why does `AppKit` connect `AppKit` to `NookCommand`, `Updater`, `NookNotes`, `TextModel`, `Foundation`, `MessagesReader`, `Mover`, `NookDriver.swift`, `done`, `NotchActions`, `CardLabel`, `NotchSettings`, `NotchTabs.swift`, `Tab`, `Hotkey`, `PillModel`, `DockMiniWidgets.swift`, `WidgetBoardView`, `DictationText`, `FocusDND`, `DockSettings`, `StatusItems.swift`, `MenuReader`, `NotchShape`, `DockOptions`, `NotchPanel`, `NookTheme`, `done`, `.shootNotch`, `SpotifyReader`, `WidgetHeader`, `Flash`, `GlassFill`, `NotchView.swift`, `ClipboardHistory`, `SettingsScreen.kt`, `DockMiniParts.swift`, `NoteMirror`, `Dictator`, `.sync`, `FakePlayer.swift`, `NotchActions`, `AppSettings`, `SwiftUI`?**
  _High betweenness centrality (0.095) - this node is a cross-community bridge._
- **Should `MessagesReader` be split into smaller, more focused modules?**
  _Cohesion score 0.09915966386554621 - nodes in this community are weakly interconnected._
- **Why does `Log` connect `Log` to `HistoryEntry`, `ClipboardHistory`, `SettingsScreen.kt`, `NotchActions`, `Engine`, `ModelStore`, `CameraView`?**
  _High betweenness centrality (0.094) - this node is a cross-community bridge._