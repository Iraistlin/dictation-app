# Graph Report - nook-discord  (2026-12-17)

## Corpus Check
- 194 files · ~167,462 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 29 file(s) not represented in the graph (top: .xml 18, (none) 6, .keystore 1)

## Summary
- 4051 nodes · 8247 edges · 225 communities (172 shown, 53 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 672 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `749aef2f`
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
- MainActivity.kt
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
- .body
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
- .missingNumbers
- dictllm.c
- SettingsScreen.kt
- .body
- rewrite-retry-eval.yml
- steps
- AppKit
- PixelGrid
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- steps
- DockOptions
- NotchPanel
- Nook for Mac
- Package.swift
- DockModel
- .shootNotch
- publish
- SpotifyReader
- runner
- cleanup_eval.py
- SettingsActivity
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
- Identifiable
- on
- Test
- .swiftlint.yml
- env
- WidgetHost
- .body
- env
- WidgetSettings
- .isRequest
- .run
- AppSettings
- DictationText
- Ear
- CameraView
- DictationScreen
- NameFixer
- WidgetBoard
- Kind
- WeatherReader
- DictationFormatterTest.kt
- NookCommand
- Updater
- NookNotes
- Mic
- Foundation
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
- .desktop
- HistoryTab
- NotchActions
- .turnOn
- ThemeArt.swift
- WidgetHeader
- CustomAccentPicker
- StatusStrip
- ThemeEdge
- TextTask
- .deliver
- State
- BarsView
- .fix
- Hotkey
- ControlCard
- Design.swift
- DiscordKeys
- API
- NowPlaying
- Motion
- WidgetSize
- Equatable
- publish-text-model.yml
- tag
- DownloadWatcher
- WidgetBoardView
- FocusLog
- ClosedNotch
- DockWidgetTile
- DockSettings
- write
- Holder
- DockView.swift
- NotchShape
- DictationFormatterTests
- AirPodsWatcher
- Pane
- Kind
- Track
- SettingsTab
- NookTheme
- Haptics
- make_vault.py
- with
- Task
- Phase
- NotchStyle
- .body
- Kind
- .offerToQuit
- make-signing-key.sh
- GlassFill
- pixel_font.py
- with
- Command
- Shape
- FocusLength
- GlowStrength
- UpdateError
- ArtDiamond
- AppKitGlass
- build-llm.sh
- bundle.sh
- .sync
- UpdateRow
- Command
- Page
- Status
- MiniTimer
- LevelEar
- .to
- .write
- VisualEffect
- FakePlayer.swift
- StatusButtonStyle
- .now

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 106 edges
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
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `House UI checklist` --references--> `Palette`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `RecordButton`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `One component system, every state` --references--> `RecordButton`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `One component system, every state` --references--> `Panel`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Components.swift

## Import Cycles
- None detected.

## Communities (225 total, 53 thin omitted)

### Community 0 - "String"
Cohesion: 0.21
Nodes (6): CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry

### Community 1 - "WidgetKind"
Cohesion: 0.09
Nodes (23): .dockUnits, .available, WidgetKind, battery, .blurb, calendar, capture, dictation (+15 more)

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
Cohesion: 0.13
Nodes (16): DockOutline, DockView, .attached, .body, .divider, .flare, .glass, .side (+8 more)

### Community 6 - "SystemControls"
Cohesion: 0.14
Nodes (7): .bluetooth, .body, SystemControls, .canSetBluetooth, Device, .id, Output

### Community 7 - "MainActivity.kt"
Cohesion: 0.09
Nodes (3): Download, Snippets, Entry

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

### Community 16 - "DictationFormatter"
Cohesion: 0.15
Nodes (13): DictationFormatter, Command, Config, Piece, dash, join, lineBreak, mark (+5 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.08
Nodes (43): DockRightClick, Catcher, KeyView, act(), alive(), all(), attr(), backdrop() (+35 more)

### Community 18 - "LLM"
Cohesion: 0.09
Nodes (14): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, LLMError, .errorDescription (+6 more)

### Community 19 - "AppDelegate"
Cohesion: 0.09
Nodes (4): AppDelegate, LoginItem, .isOn, MicWatcher

### Community 20 - "Test"
Cohesion: 0.17
Nodes (3): NameFixerTest, SnippetsTest, WordLearnerTest

### Community 21 - "CardLabel"
Cohesion: 0.13
Nodes (15): BatteryCard, .body, CardLabel, .body, ControlButton, .body, .body, MusicCard (+7 more)

### Community 22 - "NotchSettings"
Cohesion: 0.04
Nodes (57): ExtrasOptions, .body, MenuBarHider, .isHidden, NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn (+49 more)

### Community 23 - "steps"
Cohesion: 0.22
Nodes (16): steps, GH_REPO, GH_TOKEN, SIGNING_P12_BASE64, SIGNING_P12_PASSWORD, steps, steps, steps (+8 more)

### Community 24 - "Engine"
Cohesion: 0.09
Nodes (13): Engine, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed (+5 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.08
Nodes (16): CryptoKit, .lastRecordingURL, .url, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText (+8 more)

### Community 27 - "DockWidgetPopup"
Cohesion: 0.17
Nodes (7): DockWidgetList, .ordered, DockWidgetPanel, DockWidgetPopup, PopupPanel, .canBecomeKey, .canBecomeMain

### Community 29 - ".body"
Cohesion: 0.24
Nodes (7): FocusExtrasRows, HomeSizeSection, .body, NoteVaultSection, .body, WidgetOptions, .body

### Community 30 - "Recorder"
Cohesion: 0.08
Nodes (9): Recorder, .isRecording, Link, .peakLevel, RecorderError, .errorDescription, noMic, startFailed (+1 more)

### Community 31 - "String"
Cohesion: 0.13
Nodes (9): CleanupGuard, Re, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty (+1 more)

### Community 32 - "Stats"
Cohesion: 0.16
Nodes (6): .item, HistoryTools, Item, Stats, HistoryToolsTests, .cal

### Community 33 - "Recorder.kt"
Cohesion: 0.08
Nodes (11): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, Recorder (+3 more)

### Community 34 - "PillModel"
Cohesion: 0.13
Nodes (14): .body, .leftEar, PillModel, PillView, .accent, .content, .glass, .separator (+6 more)

### Community 35 - "View"
Cohesion: 0.11
Nodes (37): DateBlock, .plain, PreviewRow, .body, SymbolTile, .plain, DockMini, .body (+29 more)

### Community 36 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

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

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "SettingsScreen.kt"
Cohesion: 0.08
Nodes (3): Page, SettingsScreen, rounded()

### Community 45 - ".body"
Cohesion: 0.23
Nodes (8): PageHeader, .body, Panel, Token, .body, .body, .body, .body

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.12
Nodes (14): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, name, on (+6 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "AppKit"
Cohesion: 0.11
Nodes (10): AppKit, ApplicationServices, Combine, EventKit, ImageIO, DockMenuItem, DiscordTest, ServiceManagement (+2 more)

### Community 49 - "PixelGrid"
Cohesion: 0.18
Nodes (18): .body, ArtInk, .goldBand, FantasyBars, .body, NotePaper, .body, PixelBars (+10 more)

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
Cohesion: 0.06
Nodes (28): NotchModel, .earWidth, Flash, charging, level, lowBattery, newMessage, notice (+20 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "steps"
Cohesion: 0.07
Nodes (26): runs-on, steps, env, BUILD, GH_REPO, GH_TOKEN, RUN_ID, jobs (+18 more)

### Community 57 - "NotchPanel"
Cohesion: 0.07
Nodes (9): HomeTab, .body, NotchGeometry, .summary, FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain (+1 more)

### Community 60 - "DockModel"
Cohesion: 0.20
Nodes (3): DockModel, Item, .trashURL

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

### Community 67 - "SettingsActivity"
Cohesion: 0.13
Nodes (3): SettingsActivity, Listener, TestActions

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
Cohesion: 0.20
Nodes (9): CoverArt, .body, EarWidthKey, MeasuredWidthKey, NotchChips, OpenNotch, .body, .tabMeasures (+1 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "Leftovers"
Cohesion: 0.24
Nodes (3): Leftovers, Item, Scan

### Community 74 - "ClipboardHistory"
Cohesion: 0.06
Nodes (24): .body, .body, BluetoothGlyph, .body, ClipboardHistory, Clip, FileTray, Item (+16 more)

### Community 75 - "DockHider"
Cohesion: 0.11
Nodes (5): DockHider, .isHidden, .snapshotURL, Log, os

### Community 76 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 77 - "ModelHost"
Cohesion: 0.08
Nodes (16): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, HostedModel, LockedFlag (+8 more)

### Community 78 - "GlowView"
Cohesion: 0.15
Nodes (10): GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion, .sparkWidth (+2 more)

### Community 79 - "DockMiniParts.swift"
Cohesion: 0.11
Nodes (19): BatteryGlyph, .body, .plain, CoffeeCup, .plain, DockLook, .block, .corner (+11 more)

### Community 80 - "NookTimer"
Cohesion: 0.13
Nodes (11): NookTimer, .isActive, .isRunning, Kind, focus, .icon, rest, timer (+3 more)

### Community 81 - "NextMeeting"
Cohesion: 0.11
Nodes (8): MeetingCard, .content, NextMeeting, Access, denied, granted, unknown, Meeting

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
Cohesion: 0.13
Nodes (9): BatteryBadge, .body, ClockText, .body, .body, SystemStatus, .macOSMajor, WiFiBars (+1 more)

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
Cohesion: 0.17
Nodes (4): Dictator, PillPanel, .canBecomeKey, .canBecomeMain

### Community 92 - "SetupCard"
Cohesion: 0.13
Nodes (13): AVFoundation, Layers, .body, NotchDictationTab, .body, SetupCard, .allSet, .doneCount (+5 more)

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
Cohesion: 0.30
Nodes (4): History, Entry, HistoryActivity, dp()

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "Identifiable"
Cohesion: 0.04
Nodes (52): SettingsPage, closed, dictation, dock, extras, general, home, menuBar (+44 more)

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - "WidgetHost"
Cohesion: 0.24
Nodes (5): CoreGraphics, WidgetHost, dock, .gap, notch

### Community 106 - ".body"
Cohesion: 0.19
Nodes (6): AppWindows, Window, DiscordControl, DockBadges, .openDiscord, .body

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "WidgetSettings"
Cohesion: 0.22
Nodes (12): WidgetSettings, .calendarDots, .capture, CaptureTarget, appleNotes, .id, obsidian, .title (+4 more)

### Community 111 - "AppSettings"
Cohesion: 0.07
Nodes (26): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+18 more)

### Community 112 - "DictationText"
Cohesion: 0.24
Nodes (3): DictationText, LLMCheck, XCTest

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 116 - "CameraView"
Cohesion: 0.22
Nodes (4): CameraPreview, CameraView, MirrorCard, .body

### Community 117 - "DictationScreen"
Cohesion: 0.11
Nodes (7): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN

### Community 120 - "NameFixer"
Cohesion: 0.22
Nodes (5): CommonWords, NameFixer, Piece, WordLearner, Suggestion

### Community 122 - "WidgetBoard"
Cohesion: 0.17
Nodes (6): .slots, .body, WidgetBoard, WidgetListSection, .body, .ordered

### Community 125 - "Kind"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "WeatherReader"
Cohesion: 0.17
Nodes (7): .body, WeatherReader, .fahrenheit, Report, WeatherWidget, .body, .pickPlace

### Community 130 - "NookCommand"
Cohesion: 0.17
Nodes (8): Apps, NookCommand, focus, music, .notice, open, stopTimer, timer

### Community 131 - "Updater"
Cohesion: 0.24
Nodes (6): .body, Updater, .automatic, Build, .currentBuild, Security

### Community 132 - "NookNotes"
Cohesion: 0.14
Nodes (17): NookNotes, .note, .openCount, Saved, Todo, NoteCard, .body, NoteEditor (+9 more)

### Community 134 - "Foundation"
Cohesion: 0.10
Nodes (9): AudioToolbox, CoreAudio, CoreWLAN, Foundation, IOBluetooth, Demo, NoteMirror, .lastWrite (+1 more)

### Community 135 - ".entries"
Cohesion: 0.13
Nodes (4): LiveText, LiveTextTests, FormatterNamesTests, WordLearnerTests

### Community 137 - "HistoryTools.kt"
Cohesion: 0.21
Nodes (3): HistoryTools, Item, Stats

### Community 138 - "FeatureSettings"
Cohesion: 0.10
Nodes (16): FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder, .focusRounds (+8 more)

### Community 139 - "Palette"
Cohesion: 0.11
Nodes (10): matchSystemBars(), Palette, RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING (+2 more)

### Community 140 - "CalendarWidget"
Cohesion: 0.27
Nodes (3): CalendarWidget, .body, .calendar

### Community 141 - ".body"
Cohesion: 0.18
Nodes (4): Permissions, .micStatus, .body, .body

### Community 142 - "Accent"
Cohesion: 0.09
Nodes (22): Accent, blue, .color, custom, graphite, green, .id, orange (+14 more)

### Community 143 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 144 - "HistoryEntry"
Cohesion: 0.16
Nodes (5): History, .stats, HistoryEntry, .body, .filtered

### Community 146 - ".desktop"
Cohesion: 0.15
Nodes (7): ThemeShots, .menuBarStrip, NotchState, closed, home, tray, Shot

### Community 147 - "HistoryTab"
Cohesion: 0.14
Nodes (8): HistoryRow, .body, .meta, .split, HistoryTab, .groups, StatsRow, .body

### Community 148 - "NotchActions"
Cohesion: 0.18
Nodes (6): DictationWidget, .body, .last, .status, NotchActions, TrayWidget

### Community 149 - ".turnOn"
Cohesion: 0.16
Nodes (5): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol

### Community 150 - "ThemeArt.swift"
Cohesion: 0.18
Nodes (12): .body, .body, FantasyMug, .body, FantasyTile, .body, PixelMug, PixelTile (+4 more)

### Community 151 - "WidgetHeader"
Cohesion: 0.19
Nodes (6): .body, WidgetHeader, .body, WorldClockWidget, .addMenu, .body

### Community 153 - "StatusStrip"
Cohesion: 0.33
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 154 - "ThemeEdge"
Cohesion: 0.20
Nodes (13): .body, .body, FantasyTrim, .body, GoldDiamond, .body, PixelBands, .body (+5 more)

### Community 155 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 156 - ".deliver"
Cohesion: 0.13
Nodes (5): NookField, FocusLogWidget, .list, .question, .body

### Community 157 - "State"
Cohesion: 0.14
Nodes (7): State, available, checking, failed, idle, installing, upToDate

### Community 158 - "BarsView"
Cohesion: 0.21
Nodes (4): BreathingGlow, MusicBars, BarsView, .intrinsicContentSize

### Community 161 - "ControlCard"
Cohesion: 0.17
Nodes (13): ControlCard, ControlsPanel, .power, .sound, .wifi, .wifiIcon, DeviceRow, .body (+5 more)

### Community 162 - "Design.swift"
Cohesion: 0.12
Nodes (7): AdaptiveLabelStyle, DS, HangingQuote, .body, HoverGrow, View, .body

### Community 163 - "DiscordKeys"
Cohesion: 0.14
Nodes (7): DiscordKeys, .appURL, .running, DiscordWidget, .body, .count, DockBadge

### Community 165 - "NowPlaying"
Cohesion: 0.14
Nodes (10): NowPlaying, .available, .framework, .isPlaying, Preferred, .id, spotify, system (+2 more)

### Community 166 - "Motion"
Cohesion: 0.20
Nodes (10): Motion, bars, breathe, .detail, .glows, .id, off, pulse (+2 more)

### Community 167 - "WidgetSize"
Cohesion: 0.18
Nodes (11): .widgetSizes, .body, WidgetSize, .factor, .id, large, .letter, medium (+3 more)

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
Cohesion: 0.23
Nodes (8): EditStrip, .body, TileDrop, WidgetBoardView, .addButton, .body, .emptyBoard, WidgetTile

### Community 173 - "FocusLog"
Cohesion: 0.09
Nodes (13): .body, FocusDND, FocusLog, Entry, .folder, .today, .todayMinutes, FocusRounds (+5 more)

### Community 174 - "ClosedNotch"
Cohesion: 0.14
Nodes (14): ClosedNotch, .musicEars, .musicShared, .rightEar, .timerEars, EarView, .body, .shown (+6 more)

### Community 175 - "DockWidgetTile"
Cohesion: 0.19
Nodes (8): DiscordVoiceTile, .hoverText, DockWidgetTile, .body, .hovered, .hoverID, .open, .wide

### Community 176 - "DockSettings"
Cohesion: 0.06
Nodes (32): DockSettings, .discordVoice, .effectiveOpacity, .effectiveStyle, .enabled, .glassOpacity, .glow, .hideSystemDock (+24 more)

### Community 177 - "write"
Cohesion: 0.13
Nodes (15): jobs, judge, write, needs, runs-on, timeout-minutes, mode, flag (+7 more)

### Community 179 - "DockView.swift"
Cohesion: 0.15
Nodes (8): DockIcons, DockIcon, .body, DockNameTag, .body, DockTrash, .body, UniformTypeIdentifiers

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
Cohesion: 0.33
Nodes (3): .body, Track, trackTime()

### Community 186 - "SettingsTab"
Cohesion: 0.19
Nodes (6): TimeLeft, LevelBar, .body, SettingsTab, .textModelStatus, .modelDetail

### Community 187 - "NookTheme"
Cohesion: 0.10
Nodes (17): CoreText, Font, NookTheme, .detail, fantasy, .id, pixel, standard (+9 more)

### Community 189 - "make_vault.py"
Cohesion: 0.24
Nodes (4): rows(), area(), main(), note_names()

### Community 190 - "with"
Cohesion: 0.40
Nodes (5): with, if-no-files-found, key, name, path

### Community 191 - "Task"
Cohesion: 0.14
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 192 - "Phase"
Cohesion: 0.17
Nodes (10): .keySymbol, .body, .peek, KeyCap, .body, Phase, hidden, listening (+2 more)

### Community 193 - "NotchStyle"
Cohesion: 0.18
Nodes (10): .body, NotchStyle, .amber, .card, .cardRadius, .green, .row, .rowHover (+2 more)

### Community 194 - ".body"
Cohesion: 0.29
Nodes (5): NoteWindow, BatteryWidget, MusicWidget, WidgetView, .body

### Community 195 - "Kind"
Cohesion: 0.20
Nodes (9): Kind, dash, join, mark, newline, open, paragraph, paren (+1 more)

### Community 198 - "GlassFill"
Cohesion: 0.18
Nodes (14): BottomRounded, FrostedBlur, .body, GlassFill, .body, .edgeLight, .k, .olderGlass (+6 more)

### Community 199 - "pixel_font.py"
Cohesion: 0.38
Nodes (3): build(), draw(), rows()

### Community 200 - "with"
Cohesion: 0.21
Nodes (12): steps, if, name, run, uses, with, key, merge-multiple (+4 more)

### Community 201 - "Command"
Cohesion: 0.18
Nodes (6): Command, next, pause, play, previous, toggle

### Community 202 - "Shape"
Cohesion: 0.20
Nodes (8): CupShape, StickyShape, Shape, attached, .detail, floating, .id, .title

### Community 203 - "FocusLength"
Cohesion: 0.29
Nodes (7): FocusLength, .id, long, .rest, short, .title, .work

### Community 204 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 205 - "UpdateError"
Cohesion: 0.29
Nodes (7): UpdateError, badReply, .errorDescription, notOurs, readOnly, signature, unzip

### Community 206 - "ArtDiamond"
Cohesion: 0.14
Nodes (13): .body, .body, ArtDiamond, .body, FantasyBattery, .body, FantasyDate, .body (+5 more)

### Community 210 - ".sync"
Cohesion: 0.27
Nodes (3): Features, ScreenshotShelf, .folder

### Community 211 - "UpdateRow"
Cohesion: 0.20
Nodes (4): UpdateRow, .detail, .title, UpdateCheck

### Community 212 - "Command"
Cohesion: 0.29
Nodes (6): Command, next, pause, play, previous, toggle

### Community 213 - "Page"
Cohesion: 0.13
Nodes (13): MainView, Page, dictate, history, .icon, .id, settings, snippets (+5 more)

### Community 214 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

## Knowledge Gaps
- **633 isolated node(s):** `NORMAL`, `LIVE`, `WARN`, `GOOD`, `PHONE` (+628 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1432 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **53 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `Hotkey`, `NookNotes`, `ObservableObject`, `FocusLog`, `Phase`, `DictateTab`, `AppDelegate`, `.desktop`, `Page`, `NotchActions`, `NotchPanel`, `ModelStore`, `DockWidgetPopup`, `.deliver`, `.shootNotch`, `Recorder`?**
  _High betweenness centrality (0.094) - this node is a cross-community bridge._
- **Are the 7 inferred relationships involving `NotchSettings` (e.g. with `.body` and `.init()`) actually correct?**
  _`NotchSettings` has 7 INFERRED edges - model-reasoned connections that need verification._
- **What connects `NORMAL`, `LIVE`, `WARN` to the rest of the system?**
  _633 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `WidgetKind` be split into smaller, more focused modules?**
  _Cohesion score 0.08695652173913043 - nodes in this community are weakly interconnected._
- **Why does `AppKit` connect `AppKit` to `NookCommand`, `Updater`, `NookNotes`, `Foundation`, `Mover`, `NookDriver.swift`, `.desktop`, `NotchActions`, `CardLabel`, `NotchSettings`, `DockWidgetPopup`, `.deliver`, `Hotkey`, `Design.swift`, `View`, `PillModel`, `WidgetBoardView`, `FocusLog`, `DockSettings`, `DockView.swift`, `MenuReader`, `NotchShape`, `DockOptions`, `NotchPanel`, `NookTheme`, `Haptics`, `.shootNotch`, `SpotifyReader`, `.body`, `.offerToQuit`, `GlassFill`, `NotchView.swift`, `Leftovers`, `ClipboardHistory`, `DockHider`, `DockMiniParts.swift`, `.to`, `FakePlayer.swift`, `WidgetHost`, `.run`, `AppSettings`?**
  _High betweenness centrality (0.083) - this node is a cross-community bridge._
- **Should `MessagesReader` be split into smaller, more focused modules?**
  _Cohesion score 0.08292682926829269 - nodes in this community are weakly interconnected._
- **Why does `NotchSettings` connect `NotchSettings` to `NookNotes`, `CalendarWidget`, `Accent`, `NotchActions`, `CardLabel`, `StatusStrip`, `.deliver`, `.body`, `BarsView`, `ControlCard`, `Motion`, `ObservableObject`, `ClosedNotch`, `DockSettings`, `NotchModel`, `NotchPanel`, `NookTheme`, `.body`, `NotchView.swift`, `ClipboardHistory`, `FocusLength`, `GlowStrength`, `GlowView`, `NookTimer`, `NextMeeting`, `.body`, `Identifiable`, `Ear`, `CameraView`?**
  _High betweenness centrality (0.053) - this node is a cross-community bridge._