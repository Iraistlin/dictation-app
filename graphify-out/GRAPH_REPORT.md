# Graph Report - nook-ram  (2026-12-17)

## Corpus Check
- 193 files · ~167,685 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 29 file(s) not represented in the graph (top: .xml 18, (none) 6, .keystore 1)

## Summary
- 4040 nodes · 8234 edges · 224 communities (175 shown, 49 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 676 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `03a2cdd0`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .body
- WidgetKind
- MessagesReader
- DictationFormatter
- steps
- DockView
- SystemControls
- MainActivity.kt
- SettingsScreen.kt
- Dictation
- How Zach actually dictates
- What the Mac version can reuse
- DictationScreen
- Equatable
- NookDriver.swift
- LLM
- AppDelegate
- Test
- CardLabel
- steps
- steps
- Engine
- with
- ModelStore
- DockWidgetPopup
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
- ObservableObject
- FlowLayout
- graph.yml
- build-engine.sh
- .body
- dictllm.c
- FakeModel
- SwiftUI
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
- Shape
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
- Ui.kt
- publish
- SettingsPage
- on
- Test
- .swiftlint.yml
- env
- WidgetHost
- teacher
- env
- Identifiable
- .isRequest
- .run
- AppSettings
- DictationText
- WidgetBoard
- CameraView
- .desktop
- NameFixer
- BarsView
- Kind
- WeatherReader
- DictationFormatterTest.kt
- NookCommand
- Updater
- NookNotes
- Mic
- .tail
- .entries
- Mover
- FeatureSettings
- Palette
- Engine
- .body
- Accent
- Phase
- .render
- EdgeStrip
- FileTray
- Command
- DictationWidget
- BatteryState
- NotchSettings
- WorldClockWidget
- View
- StatusStrip
- ThemeEdge
- TextTask
- .deliver
- UpdateError
- Catcher
- .fix
- Hotkey
- RowButtonStyle
- Design.swift
- DiscordWidget
- Task
- NowPlaying
- Motion
- WidgetSize
- Snippets
- publish-text-model.yml
- tag
- NotchActions
- WidgetBoardView
- FocusLog
- ClosedNotch
- DockWidgetTile
- DockSettings
- StatusItems.swift
- Holder
- DockIcons
- ClipboardCard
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
- FocusLogWidget
- RecorderError
- NotchStyle
- .body
- PageHeader
- .offerToQuit
- make-signing-key.sh
- GlassFill
- pixel_font.py
- DockIcon
- ControlCard
- GlowStrength
- DockBadge
- MusicSides
- Preferred
- MiniTimer
- AppKitGlass
- build-llm.sh
- bundle.sh
- State
- .sync
- train
- Page
- Status
- NoteMirror
- HistoryTools
- PressGrow
- VisualEffect
- FakePlayer.swift
- .run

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
- `House UI checklist` --references--> `Type`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `pill()`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `One component system, every state` --references--> `pill()`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `iconButton()`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (224 total, 49 thin omitted)

### Community 0 - ".body"
Cohesion: 0.18
Nodes (7): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry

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
Nodes (16): DockOutline, DockTrash, DockView, .attached, .body, .divider, .flare, .glass (+8 more)

### Community 6 - "SystemControls"
Cohesion: 0.16
Nodes (6): .body, SystemControls, .canSetBluetooth, Device, .id, Output

### Community 8 - "SettingsScreen.kt"
Cohesion: 0.08
Nodes (3): Page, SettingsScreen, TestActions

### Community 9 - "Dictation"
Cohesion: 0.29
Nodes (6): Builds, Dictation, How a dictation flows, Measured, Memory and disk, Where things are

### Community 11 - "How Zach actually dictates"
Cohesion: 0.22
Nodes (6): graphify, UI, How a UI change gets made, How Zach actually dictates, Mac (MacBook M3, 8 GB), Phone (Galaxy S26 Ultra, often with Galaxy Buds)

### Community 12 - "What the Mac version can reuse"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 15 - "DictationScreen"
Cohesion: 0.07
Nodes (9): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN, MainActivity (+1 more)

### Community 16 - "Equatable"
Cohesion: 0.10
Nodes (22): DictationFormatter, Command, Config, Kind, dash, join, mark, newline (+14 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (40): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+32 more)

### Community 18 - "LLM"
Cohesion: 0.08
Nodes (14): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, LLMError, .errorDescription (+6 more)

### Community 19 - "AppDelegate"
Cohesion: 0.09
Nodes (4): AppDelegate, LoginItem, .isOn, MicWatcher

### Community 20 - "Test"
Cohesion: 0.17
Nodes (3): NameFixerTest, SnippetsTest, WordLearnerTest

### Community 21 - "CardLabel"
Cohesion: 0.15
Nodes (14): BatteryCard, .body, CardLabel, .body, ControlButton, MeetingCard, .body, .content (+6 more)

### Community 22 - "steps"
Cohesion: 0.07
Nodes (26): runs-on, steps, env, BUILD, GH_REPO, GH_TOKEN, RUN_ID, jobs (+18 more)

### Community 23 - "steps"
Cohesion: 0.22
Nodes (16): steps, GH_REPO, GH_TOKEN, SIGNING_P12_BASE64, SIGNING_P12_PASSWORD, steps, steps, steps (+8 more)

### Community 24 - "Engine"
Cohesion: 0.07
Nodes (16): Darwin, Engine, API, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed (+8 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (15): CryptoKit, .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL (+7 more)

### Community 27 - "DockWidgetPopup"
Cohesion: 0.16
Nodes (7): DockWidgetPanel, .body, DockWidgetPopup, .body, PopupPanel, .canBecomeKey, .canBecomeMain

### Community 29 - ".body"
Cohesion: 0.24
Nodes (8): FocusExtrasRows, HomeSizeSection, .body, NoteVaultSection, WidgetListSection, .ordered, WidgetOptions, .body

### Community 30 - "Recorder"
Cohesion: 0.12
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "String"
Cohesion: 0.13
Nodes (9): CleanupGuard, Re, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty (+1 more)

### Community 32 - "HistoryEntry"
Cohesion: 0.05
Nodes (20): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+12 more)

### Community 33 - "Recorder.kt"
Cohesion: 0.08
Nodes (11): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, Recorder (+3 more)

### Community 34 - "PillModel"
Cohesion: 0.08
Nodes (24): .body, .keySymbol, .body, .leftEar, .peek, KeyCap, .body, PillModel (+16 more)

### Community 35 - "DockMiniWidgets.swift"
Cohesion: 0.13
Nodes (28): DockMini, .body, .preview, InfoBlock, .body, MiniCalendar, .body, MiniClock (+20 more)

### Community 36 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 37 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "ObservableObject"
Cohesion: 0.20
Nodes (5): DockController, .bottomGap, .screen, State, .menuOpen

### Community 39 - "FlowLayout"
Cohesion: 0.27
Nodes (3): FlowLayout, Row, .body

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 42 - ".body"
Cohesion: 0.18
Nodes (6): AppWindows, Window, DiscordControl, DockBadges, .openDiscord, .body

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "FakeModel"
Cohesion: 0.22
Nodes (3): FakeModel, .isLoadedNow, ModelHostTests

### Community 45 - "SwiftUI"
Cohesion: 0.10
Nodes (13): AVFoundation, LevelEar, .body, MainView, .body, SidebarFooter, .body, .dot (+5 more)

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "AppKit"
Cohesion: 0.10
Nodes (10): AppKit, ApplicationServices, Combine, EventKit, Foundation, ImageIO, IOKit.ps, Demo (+2 more)

### Community 49 - "ThemeArt.swift"
Cohesion: 0.14
Nodes (25): .body, .body, .body, ArtInk, .goldBand, FantasyBars, .body, FantasyMug (+17 more)

### Community 50 - "DictateTab"
Cohesion: 0.17
Nodes (7): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount, Tip

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.10
Nodes (12): MenuItem, MenuReader, .query, TopMenu, MenuRow, .body, MenusTab, .body (+4 more)

### Community 53 - "NotchModel"
Cohesion: 0.05
Nodes (28): NotchModel, .earWidth, Flash, charging, level, lowBattery, newMessage, notice (+20 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 56 - "Shape"
Cohesion: 0.12
Nodes (12): StickyShape, Shape, attached, .detail, floating, .id, .title, .body (+4 more)

### Community 57 - "NotchPanel"
Cohesion: 0.05
Nodes (12): HomeTab, .body, NotchGeometry, .summary, NotchShape, .animatableData, FirstClickHostingView, NotchPanel (+4 more)

### Community 60 - "DockModel"
Cohesion: 0.18
Nodes (4): DockModel, Item, .trashURL, .body

### Community 61 - ".shootNotch"
Cohesion: 0.16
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
Cohesion: 0.16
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
Cohesion: 0.13
Nodes (17): NotchDictationTab, .body, .rightEar, CoverArt, .body, EarView, .body, .shown (+9 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "Leftovers"
Cohesion: 0.27
Nodes (3): Leftovers, Item, Scan

### Community 74 - "ClipboardHistory"
Cohesion: 0.13
Nodes (6): ClipboardHistory, Clip, NookData, .folder, ClipRow, .body

### Community 75 - "DockHider"
Cohesion: 0.12
Nodes (5): DockHider, .isHidden, .snapshotURL, Log, os

### Community 76 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 77 - "ModelHost"
Cohesion: 0.11
Nodes (14): Adding things, Architecture, Checks, Known gaps, Layers, Rules that keep it healthy, Training, HostedModel (+6 more)

### Community 78 - "GlowView"
Cohesion: 0.15
Nodes (10): GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion, .sparkWidth (+2 more)

### Community 79 - "DockMiniParts.swift"
Cohesion: 0.10
Nodes (24): BatteryGlyph, .body, .plain, CoffeeCup, .plain, CupShape, DockLook, .block (+16 more)

### Community 80 - "NookTimer"
Cohesion: 0.12
Nodes (12): NookTimer, .isActive, .isRunning, Kind, focus, .icon, rest, timer (+4 more)

### Community 81 - "NextMeeting"
Cohesion: 0.08
Nodes (9): NextMeeting, Access, denied, granted, unknown, Meeting, CalendarWidget, .body (+1 more)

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

### Community 86 - ".body"
Cohesion: 0.16
Nodes (9): BatteryBadge, .body, ClockText, .body, .body, SystemStatus, .macOSMajor, WiFiBars (+1 more)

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

### Community 98 - "Ui.kt"
Cohesion: 0.07
Nodes (25): afterTextChanged(), TextWatcher, ButtonKind, FILLED, OUTLINED, TEXT, TONAL, face() (+17 more)

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "SettingsPage"
Cohesion: 0.11
Nodes (17): SettingsPage, closed, dictation, dock, extras, general, home, menuBar (+9 more)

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
Cohesion: 0.43
Nodes (4): WidgetHost, dock, .gap, notch

### Community 106 - "teacher"
Cohesion: 0.12
Nodes (18): name, runs-on, strategy, timeout-minutes, baselines, teacher, model, shard (+10 more)

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "Identifiable"
Cohesion: 0.06
Nodes (39): DictationPlace, bottom, .detail, .id, notch, pointer, .title, HapticStrength (+31 more)

### Community 111 - "AppSettings"
Cohesion: 0.07
Nodes (26): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+18 more)

### Community 112 - "DictationText"
Cohesion: 0.15
Nodes (5): DictationText, LLMCheck, LiveTextTests, FormatterNamesTests, XCTest

### Community 113 - "WidgetBoard"
Cohesion: 0.16
Nodes (6): .slots, .body, .body, WidgetBoard, .available, .body

### Community 117 - ".desktop"
Cohesion: 0.15
Nodes (7): ThemeShots, .menuBarStrip, NotchState, closed, home, tray, Shot

### Community 120 - "NameFixer"
Cohesion: 0.22
Nodes (5): CommonWords, NameFixer, Piece, WordLearner, Suggestion

### Community 122 - "BarsView"
Cohesion: 0.18
Nodes (4): BreathingGlow, MusicBars, BarsView, .intrinsicContentSize

### Community 125 - "Kind"
Cohesion: 0.21
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "WeatherReader"
Cohesion: 0.16
Nodes (7): .body, WeatherReader, .fahrenheit, Report, WeatherWidget, .body, .pickPlace

### Community 130 - "NookCommand"
Cohesion: 0.17
Nodes (8): Apps, NookCommand, focus, music, .notice, open, stopTimer, timer

### Community 131 - "Updater"
Cohesion: 0.19
Nodes (8): UpdateRow, .body, .detail, .title, Updater, .automatic, Build, .currentBuild

### Community 132 - "NookNotes"
Cohesion: 0.24
Nodes (9): NookNotes, .note, .openCount, Saved, Todo, TodoRow, .body, TodosCard (+1 more)

### Community 138 - "FeatureSettings"
Cohesion: 0.10
Nodes (16): FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder, .focusRounds (+8 more)

### Community 139 - "Palette"
Cohesion: 0.07
Nodes (19): divider(), FlowRow, hangQuote(), LevelMeter, Palette, RecordButton, Mode, DISABLED (+11 more)

### Community 140 - "Engine"
Cohesion: 0.15
Nodes (3): Download, Engine, Result

### Community 141 - ".body"
Cohesion: 0.18
Nodes (4): Permissions, .micStatus, .body, .body

### Community 142 - "Accent"
Cohesion: 0.07
Nodes (27): Accent, blue, .color, custom, graphite, green, .id, orange (+19 more)

### Community 143 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 144 - ".render"
Cohesion: 0.29
Nodes (5): History, Entry, HistoryActivity, dp(), rounded()

### Community 145 - "EdgeStrip"
Cohesion: 0.09
Nodes (7): DockMenuItem, DockPanel, .canBecomeKey, .canBecomeMain, EdgeStrip, .canBecomeKey, StripView

### Community 146 - "FileTray"
Cohesion: 0.26
Nodes (5): FileTray, Item, .body, FileTile, .body

### Community 147 - "Command"
Cohesion: 0.14
Nodes (12): Command, next, pause, play, previous, toggle, Command, next (+4 more)

### Community 148 - "DictationWidget"
Cohesion: 0.17
Nodes (6): DictationWidget, .body, .last, .status, WidgetHeader, .body

### Community 149 - "BatteryState"
Cohesion: 0.17
Nodes (5): BatteryMonitor, BatteryState, .detail, .symbol, .body

### Community 150 - "NotchSettings"
Cohesion: 0.04
Nodes (59): ExtrasOptions, .body, NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch (+51 more)

### Community 151 - "WorldClockWidget"
Cohesion: 0.31
Nodes (3): WorldClockWidget, .addMenu, .body

### Community 152 - "View"
Cohesion: 0.12
Nodes (12): DateBlock, .body, .plain, CustomAccentPicker, .body, ArtDiamond, .body, FantasyBattery (+4 more)

### Community 153 - "StatusStrip"
Cohesion: 0.33
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 154 - "ThemeEdge"
Cohesion: 0.18
Nodes (11): FantasyTrim, .body, GoldDiamond, .body, PixelBands, .body, ThemeEdge, .body (+3 more)

### Community 155 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 156 - ".deliver"
Cohesion: 0.23
Nodes (3): NookField, .question, .body

### Community 157 - "UpdateError"
Cohesion: 0.14
Nodes (7): UpdateError, badReply, .errorDescription, notOurs, readOnly, signature, unzip

### Community 161 - "RowButtonStyle"
Cohesion: 0.25
Nodes (3): .body, RowButtonStyle, StatusButtonStyle

### Community 162 - "Design.swift"
Cohesion: 0.11
Nodes (7): AdaptiveLabelStyle, DS, HangingQuote, .body, HoverGrow, View, .body

### Community 163 - "DiscordWidget"
Cohesion: 0.21
Nodes (6): DiscordKeys, .appURL, .running, DiscordWidget, .body, .count

### Community 164 - "Task"
Cohesion: 0.14
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 165 - "NowPlaying"
Cohesion: 0.15
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 166 - "Motion"
Cohesion: 0.13
Nodes (13): MenuBarHider, .isHidden, Motion, bars, breathe, .detail, .glows, .id (+5 more)

### Community 167 - "WidgetSize"
Cohesion: 0.18
Nodes (11): .widgetSizes, WidgetSize, .factor, .id, large, .letter, medium, .next (+3 more)

### Community 168 - "Snippets"
Cohesion: 0.31
Nodes (3): Snippets, Entry, SnippetsTests

### Community 169 - "publish-text-model.yml"
Cohesion: 0.14
Nodes (12): env, TAG, TRAIN_RUN, jobs, publish, name, permissions, actions (+4 more)

### Community 170 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 171 - "NotchActions"
Cohesion: 0.26
Nodes (3): DownloadWatcher, NotchActions, TrayWidget

### Community 172 - "WidgetBoardView"
Cohesion: 0.22
Nodes (9): EditStrip, TileDrop, WidgetBoardView, .addButton, .body, .emptyBoard, WidgetTile, .body (+1 more)

### Community 173 - "FocusLog"
Cohesion: 0.10
Nodes (12): FocusDND, FocusLog, Entry, .folder, .today, .todayMinutes, FocusRounds, .inSession (+4 more)

### Community 174 - "ClosedNotch"
Cohesion: 0.22
Nodes (8): ClosedNotch, .musicEars, .musicShared, .timerEars, NotchRoot, .body, .flare, .radius

### Community 175 - "DockWidgetTile"
Cohesion: 0.16
Nodes (10): app, DiscordVoiceTile, .hoverText, DockWidgetList, .ordered, DockWidgetTile, .hovered, .hoverID (+2 more)

### Community 176 - "DockSettings"
Cohesion: 0.05
Nodes (28): DockOptions, .body, DockSettings, .discordVoice, .effectiveOpacity, .effectiveStyle, .enabled, .glassOpacity (+20 more)

### Community 177 - "StatusItems.swift"
Cohesion: 0.21
Nodes (7): AudioToolbox, CoreAudio, CoreWLAN, Wav, .body, BluetoothGlyph, .body

### Community 180 - "ClipboardCard"
Cohesion: 0.21
Nodes (10): .body, ClipboardCard, .body, FilesCard, .dropHint, TrayTab, .body, CardFill (+2 more)

### Community 181 - "DictationFormatterTests"
Cohesion: 0.26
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
Cohesion: 0.33
Nodes (3): LevelBar, .body, SettingsTab

### Community 187 - "NookTheme"
Cohesion: 0.10
Nodes (17): CoreText, Font, NookTheme, .detail, fantasy, .id, pixel, standard (+9 more)

### Community 189 - "make_vault.py"
Cohesion: 0.24
Nodes (4): rows(), area(), main(), note_names()

### Community 190 - "with"
Cohesion: 0.40
Nodes (5): with, if-no-files-found, key, name, path

### Community 191 - "FocusLogWidget"
Cohesion: 0.22
Nodes (3): FocusLogWidget, .body, .list

### Community 192 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 193 - "NotchStyle"
Cohesion: 0.20
Nodes (10): .body, NotchStyle, .amber, .card, .cardRadius, .green, .row, .rowHover (+2 more)

### Community 194 - ".body"
Cohesion: 0.13
Nodes (14): MirrorCard, .body, NoteCard, .body, NoteEditor, .body, NoteWindow, .body (+6 more)

### Community 195 - "PageHeader"
Cohesion: 0.31
Nodes (7): PageHeader, .body, Panel, Token, .body, .body, .body

### Community 198 - "GlassFill"
Cohesion: 0.20
Nodes (13): BottomRounded, FrostedBlur, GlassFill, .body, .edgeLight, .k, .olderGlass, NotchFill (+5 more)

### Community 199 - "pixel_font.py"
Cohesion: 0.38
Nodes (3): build(), draw(), rows()

### Community 200 - "DockIcon"
Cohesion: 0.22
Nodes (4): DockIcon, .body, DockNameTag, .body

### Community 201 - "ControlCard"
Cohesion: 0.19
Nodes (12): ControlCard, ControlsPanel, .bluetooth, .power, .sound, .wifi, .wifiIcon, DeviceRow (+4 more)

### Community 202 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 204 - "MusicSides"
Cohesion: 0.29
Nodes (7): MusicSides, brief, .detail, .id, share, takeOver, .title

### Community 205 - "Preferred"
Cohesion: 0.33
Nodes (5): Preferred, .id, spotify, system, .title

### Community 206 - "MiniTimer"
Cohesion: 0.16
Nodes (9): GaugeRing, .body, .plain, MiniTimer, .body, FantasyRing, .body, PixelRing (+1 more)

### Community 210 - "State"
Cohesion: 0.29
Nodes (7): State, available, checking, failed, idle, installing, upToDate

### Community 212 - "train"
Cohesion: 0.40
Nodes (5): train, if, needs, runs-on, timeout-minutes

### Community 213 - "Page"
Cohesion: 0.25
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

### Community 214 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

### Community 216 - "NoteMirror"
Cohesion: 0.25
Nodes (4): NoteMirror, .lastWrite, .url, .body

### Community 217 - "HistoryTools"
Cohesion: 0.60
Nodes (3): HistoryTools, Item, Stats

### Community 218 - "PressGrow"
Cohesion: 0.40
Nodes (3): .body, .body, PressGrow

### Community 220 - "VisualEffect"
Cohesion: 0.43
Nodes (3): .body, .body, VisualEffect

## Knowledge Gaps
- **633 isolated node(s):** `NORMAL`, `LIVE`, `WARN`, `GOOD`, `PHONE` (+628 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1430 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **49 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `Hotkey`, `.body`, `ObservableObject`, `SwiftUI`, `FocusLog`, `Phase`, `DictationText`, `DictateTab`, `AppDelegate`, `DictationWidget`, `.desktop`, `NotchPanel`, `ModelStore`, `DockWidgetPopup`, `.deliver`, `.shootNotch`, `Recorder`, `FocusLogWidget`?**
  _High betweenness centrality (0.094) - this node is a cross-community bridge._
- **Are the 7 inferred relationships involving `NotchSettings` (e.g. with `.body` and `.init()`) actually correct?**
  _`NotchSettings` has 7 INFERRED edges - model-reasoned connections that need verification._
- **What connects `NORMAL`, `LIVE`, `WARN` to the rest of the system?**
  _633 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `WidgetKind` be split into smaller, more focused modules?**
  _Cohesion score 0.08695652173913043 - nodes in this community are weakly interconnected._
- **Why does `AppKit` connect `AppKit` to `NookCommand`, `DockView`, `Mover`, `EdgeStrip`, `NookDriver.swift`, `CardLabel`, `NotchSettings`, `Hotkey`, `Design.swift`, `DockMiniWidgets.swift`, `PillModel`, `Motion`, `NotchActions`, `WidgetBoardView`, `SwiftUI`, `FocusLog`, `DockWidgetTile`, `DockSettings`, `StatusItems.swift`, `DockIcons`, `MenuReader`, `NotchModel`, `ClipboardCard`, `NotchPanel`, `NookTheme`, `Haptics`, `.shootNotch`, `SpotifyReader`, `.body`, `.offerToQuit`, `GlassFill`, `NotchView.swift`, `ClipboardHistory`, `DockHider`, `DockMiniParts.swift`, `BrightnessKeys`, `FakePlayer.swift`, `.run`, `AppSettings`, `DictationText`, `.desktop`?**
  _High betweenness centrality (0.073) - this node is a cross-community bridge._
- **Should `MessagesReader` be split into smaller, more focused modules?**
  _Cohesion score 0.059887005649717516 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `DictationScreen` to `Hotkey`, `Recorder.kt`, `SettingsActivity`, `MainActivity.kt`, `Engine`, `.render`, `TextTask`?**
  _High betweenness centrality (0.054) - this node is a cross-community bridge._