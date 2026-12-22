# Graph Report - nook-volume  (2026-12-22)

## Corpus Check
- 204 files · ~190,582 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 29 file(s) not represented in the graph (top: .xml 18, (none) 6, .keystore 1)

## Summary
- 4352 nodes · 8910 edges · 259 communities (198 shown, 61 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 732 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `98acc025`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- String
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
- DictationText
- Test
- CardLabel
- NotchSettings
- steps
- Engine
- with
- ModelStore
- DockWidgetPopup
- DictationFormatter
- ThemeArtNight.swift
- Recorder
- String
- HistoryEntry
- Recorder.kt
- PillModel
- DockMiniWidgets.swift
- NotchMotion
- Inserter
- DockController
- Motion
- graph.yml
- build-engine.sh
- Palette
- dictllm.c
- FileTray
- rewrite-retry-eval.yml
- steps
- NoteMirror
- PixelGrid
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- steps
- ArtInk
- NotchPanel
- Nook for Mac
- Package.swift
- DockModel
- .shootNotch
- publish
- SpotifyReader
- runner
- cleanup_eval.py
- re
- mac.yml
- jobs
- NotchView.swift
- Side by side: our app vs Wispr Flow vs Eloquent
- Leftovers
- ClipboardHistory
- DockHider
- json
- WidgetKind
- GlowView
- DockMiniParts.swift
- NookTimer
- PillPanel
- like_eval.py
- numpy
- with
- inputs
- .missingNumbers
- rewrite-train.yml
- gen_rewrites.py
- steps
- Dictator
- .sync
- Mics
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
- ModelHost
- .body
- env
- WidgetSettings
- .isRequest
- .run
- AppSettings
- SetupCard
- Ear
- CameraView
- ThemeViews.swift
- NameFixer
- LockedFlag
- Kind
- WeatherReader
- DictationFormatterTest.kt
- NookCommand
- NookNotes
- Mic
- .body
- .entries
- Mover
- HistoryTools.kt
- FeatureSettings
- Shape
- CalendarWidget
- Permissions
- Accent
- Phase
- DropSend
- EdgeStrip
- OpenDelay
- ScreenshotTest.kt
- NotchActions
- .turnOn
- WidgetHeader
- WorldClockWidget
- CustomAccentPicker
- NotchGeometry
- Updater
- TextTask
- .deliver
- japan_wallpaper.py
- Stats
- SystemControls
- Hotkey
- Snippets
- Design.swift
- AppDelegate
- Holder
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
- DockIcon
- NotchShape
- View
- AirPodsWatcher
- .body
- Kind
- Track
- VolumeKeys
- ThemeShots
- VisualEffect
- christmas_wallpaper.py
- with
- SettingsScreen
- scriptorium_wallpaper.py
- cyberpunk_wallpaper.py
- .body
- House UI checklist
- CaptureWidget
- make-signing-key.sh
- GlassFill
- pixel_font.py
- Piece
- Command
- Helper
- AppKit
- GlowStrength
- DictationScreen
- Page
- DictationPlace
- build-llm.sh
- bundle.sh
- FlowLayout
- TextModel
- .fix
- tag
- Status
- State
- CleanupGuardTests
- Kind
- write
- rewrite_eval.py
- WidgetHost
- FakePlayer.swift
- Preferred
- Style
- StatusStrip
- MenusTab
- EarView
- TrayTab.swift
- Haptics
- UpdateRow
- CleanupGuard
- KeyView
- AppKitGlass
- DS
- ThemeStore
- with
- NookTheme
- RecorderError
- Tab
- pixel_wallpaper.py
- Type
- Theme.swift
- DockOptions
- SettingsTab
- Way
- Bool
- .load
- FocusLength
- MusicSides
- UpdateError
- .now
- ObservableObject
- Command
- .sync
- Snippets
- Tone
- .write

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 108 edges
2. `WidgetKind` - 61 edges
3. `NotchModel` - 59 edges
4. `Dictator` - 44 edges
5. `ArtInk` - 42 edges
6. `ModelStore` - 40 edges
7. `NowPlaying` - 39 edges
8. `DictationScreen` - 38 edges
9. `MainActivity` - 38 edges
10. `LLM` - 36 edges

## Surprising Connections (you probably didn't know these)
- `Known gaps` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `House UI checklist` --references--> `Palette`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `Type`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `pill()`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (259 total, 61 thin omitted)

### Community 0 - "String"
Cohesion: 0.22
Nodes (6): CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry

### Community 1 - "WidgetBoard"
Cohesion: 0.16
Nodes (5): .body, WidgetBoard, .available, .body, .body

### Community 2 - "MessagesReader"
Cohesion: 0.10
Nodes (12): MessagesReader, Access, granted, needed, unknown, .folder, Message, MessagesWidget (+4 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.20
Nodes (12): DictationFormatter, Break, Command, Config, Dash, Join, Mark, Open (+4 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "DockView"
Cohesion: 0.11
Nodes (18): DockOutline, DockTrash, DockView, .attached, .body, .divider, .flare, .glass (+10 more)

### Community 6 - "Identifiable"
Cohesion: 0.11
Nodes (15): OpenStyle, .detail, hover, .id, peek, .title, Device, .id (+7 more)

### Community 8 - "Ui.kt"
Cohesion: 0.09
Nodes (15): afterTextChanged(), TextWatcher, ButtonKind, FILLED, OUTLINED, TEXT, TONAL, face() (+7 more)

### Community 9 - "Dictation"
Cohesion: 0.29
Nodes (6): Builds, Dictation, How a dictation flows, Measured, Memory and disk, Where things are

### Community 11 - "How Zach actually dictates"
Cohesion: 0.22
Nodes (6): graphify, UI, How a UI change gets made, How Zach actually dictates, Mac (MacBook M3, 8 GB), Phone (Galaxy S26 Ultra, often with Galaxy Buds)

### Community 12 - "What the Mac version can reuse"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 16 - "Equatable"
Cohesion: 0.11
Nodes (7): .content, NextMeeting, Access, denied, granted, unknown, Meeting

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (40): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+32 more)

### Community 18 - "LLM"
Cohesion: 0.08
Nodes (14): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, LLMError, .errorDescription (+6 more)

### Community 19 - "DictationText"
Cohesion: 0.27
Nodes (3): DictationText, LLMCheck, XCTest

### Community 20 - "Test"
Cohesion: 0.18
Nodes (3): NameFixerTest, SnippetsTest, WordLearnerTest

### Community 21 - "CardLabel"
Cohesion: 0.12
Nodes (17): .body, BatteryCard, .body, CardLabel, .body, ControlButton, .body, MeetingCard (+9 more)

### Community 22 - "NotchSettings"
Cohesion: 0.05
Nodes (52): ExtrasOptions, .body, NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch (+44 more)

### Community 23 - "steps"
Cohesion: 0.22
Nodes (16): steps, GH_REPO, GH_TOKEN, SIGNING_P12_BASE64, SIGNING_P12_PASSWORD, steps, steps, steps (+8 more)

### Community 24 - "Engine"
Cohesion: 0.08
Nodes (14): Engine, API, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing (+6 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.08
Nodes (16): CryptoKit, .lastRecordingURL, .url, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText (+8 more)

### Community 27 - "DockWidgetPopup"
Cohesion: 0.18
Nodes (7): DockWidgetPanel, .body, DockWidgetPopup, .body, PopupPanel, .canBecomeKey, .canBecomeMain

### Community 28 - "DictationFormatter"
Cohesion: 0.21
Nodes (6): DictationFormatter, Command, Config, Token, .key, Word

### Community 29 - "ThemeArtNight.swift"
Cohesion: 0.15
Nodes (22): CandleBattery, .body, CyberBars, CyberBattery, CyberDate, CyberMug, CyberNote, CyberRing (+14 more)

### Community 30 - "Recorder"
Cohesion: 0.12
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "String"
Cohesion: 0.20
Nodes (8): CleanupGuard, Re, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 32 - "HistoryEntry"
Cohesion: 0.09
Nodes (12): History, .stats, HistoryEntry, HistoryRow, .body, .meta, HistoryTab, .body (+4 more)

### Community 33 - "Recorder.kt"
Cohesion: 0.10
Nodes (3): Recorder, AudioRecordingCallback, Take

### Community 34 - "PillModel"
Cohesion: 0.08
Nodes (24): .body, .keySymbol, .body, .leftEar, .peek, KeyCap, .body, PillModel (+16 more)

### Community 35 - "DockMiniWidgets.swift"
Cohesion: 0.08
Nodes (38): DateBlock, .plain, PreviewRow, .body, DockMini, .body, .preview, InfoBlock (+30 more)

### Community 36 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 37 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "DockController"
Cohesion: 0.13
Nodes (8): DockController, .bottomGap, .screen, State, .menuOpen, DockPanel, .canBecomeKey, .canBecomeMain

### Community 39 - "Motion"
Cohesion: 0.20
Nodes (10): Motion, bars, breathe, .detail, .glows, .id, off, pulse (+2 more)

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 42 - "Palette"
Cohesion: 0.11
Nodes (10): matchSystemBars(), Palette, RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING (+2 more)

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 45 - "FileTray"
Cohesion: 0.18
Nodes (9): .body, .body, FileTray, Item, .body, FileTile, .body, CardFill (+1 more)

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.12
Nodes (14): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, name, on (+6 more)

### Community 47 - "steps"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, GH_REPO, GH_TOKEN, jobs, shots, name (+14 more)

### Community 48 - "NoteMirror"
Cohesion: 0.25
Nodes (4): NoteMirror, .lastWrite, .url, .body

### Community 49 - "PixelGrid"
Cohesion: 0.19
Nodes (11): .body, .body, .body, pixelBox(), .body, PixelGrid, PixelLayout, .body (+3 more)

### Community 50 - "DictateTab"
Cohesion: 0.17
Nodes (7): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount, Tip

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.14
Nodes (4): MenuItem, MenuReader, .query, TopMenu

### Community 53 - "NotchModel"
Cohesion: 0.06
Nodes (27): NotchModel, .earWidth, Flash, charging, done, level, lowBattery, newMessage (+19 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "steps"
Cohesion: 0.07
Nodes (26): runs-on, steps, env, BUILD, GH_REPO, GH_TOKEN, RUN_ID, jobs (+18 more)

### Community 56 - "ArtInk"
Cohesion: 0.06
Nodes (41): .shown, ArtDiamond, .body, ArtInk, .goldBand, .body, .body, .body (+33 more)

### Community 57 - "NotchPanel"
Cohesion: 0.09
Nodes (6): HomeTab, .body, FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain

### Community 60 - "DockModel"
Cohesion: 0.20
Nodes (3): DockModel, Item, .trashURL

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
Cohesion: 0.17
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

### Community 71 - "NotchView.swift"
Cohesion: 0.11
Nodes (19): NotchSettingsTab, CoverArt, .body, EarWidthKey, MeasuredWidthKey, NotchChips, NotchStyle, .amber (+11 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "Leftovers"
Cohesion: 0.27
Nodes (3): Leftovers, Item, Scan

### Community 74 - "ClipboardHistory"
Cohesion: 0.16
Nodes (6): ClipboardHistory, Clip, ClipboardCard, .body, ClipRow, .body

### Community 75 - "DockHider"
Cohesion: 0.11
Nodes (5): DockHider, .isHidden, .snapshotURL, Log, os

### Community 76 - "json"
Cohesion: 0.10
Nodes (7): ask(), prompt(), read_line(), rows(), area(), main(), note_names()

### Community 77 - "WidgetKind"
Cohesion: 0.09
Nodes (23): .dockUnits, WidgetKind, battery, .blurb, calendar, capture, dictation, discord (+15 more)

### Community 78 - "GlowView"
Cohesion: 0.09
Nodes (14): BreathingGlow, GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion (+6 more)

### Community 79 - "DockMiniParts.swift"
Cohesion: 0.09
Nodes (23): BatteryGlyph, .plain, CoffeeCup, .plain, CupShape, DockLook, .block, .corner (+15 more)

### Community 80 - "NookTimer"
Cohesion: 0.14
Nodes (10): NookTimer, .isActive, .isRunning, Kind, focus, .icon, rest, timer (+2 more)

### Community 81 - "PillPanel"
Cohesion: 0.18
Nodes (4): Demo, PillPanel, .canBecomeKey, .canBecomeMain

### Community 82 - "like_eval.py"
Cohesion: 0.27
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "numpy"
Cohesion: 0.23
Nodes (9): col(), down(), fbm(), fbm1d(), lerp(), ridge_mask(), smooth(), tower() (+1 more)

### Community 84 - "with"
Cohesion: 0.06
Nodes (44): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+36 more)

### Community 85 - "inputs"
Cohesion: 0.11
Nodes (18): default, description, required, default, description, required, extra_run, extra_run2 (+10 more)

### Community 87 - "rewrite-train.yml"
Cohesion: 0.13
Nodes (14): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, name, on (+6 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "steps"
Cohesion: 0.08
Nodes (25): concurrency, cancel-in-progress, group, GH_REPO, GH_TOKEN, jobs, shots, name (+17 more)

### Community 91 - ".sync"
Cohesion: 0.11
Nodes (5): Features, FolderWatch, ScreenshotShelf, .folder, XAttr

### Community 92 - "Mics"
Cohesion: 0.22
Nodes (8): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, Listener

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

### Community 100 - "CaseIterable"
Cohesion: 0.08
Nodes (23): SettingsPage, closed, dictation, dock, extras, general, home, menuBar (+15 more)

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - "ModelHost"
Cohesion: 0.12
Nodes (8): HostedModel, ModelHost, Entry, .oneAtATime, NSLock, FakeModel, .isLoadedNow, ModelHostTests

### Community 106 - ".body"
Cohesion: 0.17
Nodes (7): ApplicationServices, AppWindows, Window, DiscordControl, DockBadges, .openDiscord, .body

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "WidgetSettings"
Cohesion: 0.20
Nodes (14): WidgetSettings, .calendarDots, .capture, CaptureTarget, appleNotes, .id, obsidian, .title (+6 more)

### Community 111 - "AppSettings"
Cohesion: 0.07
Nodes (26): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+18 more)

### Community 112 - "SetupCard"
Cohesion: 0.09
Nodes (17): Layers, MainView, .body, SidebarFooter, .body, .dot, .line, NotchDictationTab (+9 more)

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 117 - "ThemeViews.swift"
Cohesion: 0.16
Nodes (15): .body, FantasyTrim, .body, GoldDiamond, .body, PixelBands, .body, ThemeCrest (+7 more)

### Community 120 - "NameFixer"
Cohesion: 0.22
Nodes (5): CommonWords, NameFixer, Piece, WordLearner, Suggestion

### Community 122 - "LockedFlag"
Cohesion: 0.20
Nodes (8): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value

### Community 125 - "Kind"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "WeatherReader"
Cohesion: 0.16
Nodes (7): .body, WeatherReader, .fahrenheit, Report, WeatherWidget, .body, .pickPlace

### Community 130 - "NookCommand"
Cohesion: 0.17
Nodes (8): Apps, NookCommand, focus, music, .notice, open, stopTimer, timer

### Community 132 - "NookNotes"
Cohesion: 0.24
Nodes (10): .body, NookNotes, .note, .openCount, Saved, Todo, TodoRow, .body (+2 more)

### Community 134 - ".body"
Cohesion: 0.10
Nodes (13): .body, BatteryBadge, .body, BluetoothGlyph, .body, ClockText, .body, StatusButtonStyle (+5 more)

### Community 135 - ".entries"
Cohesion: 0.14
Nodes (4): LiveText, LiveTextTests, FormatterNamesTests, WordLearnerTests

### Community 137 - "HistoryTools.kt"
Cohesion: 0.21
Nodes (3): HistoryTools, Item, Stats

### Community 138 - "FeatureSettings"
Cohesion: 0.09
Nodes (17): FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder, .focusRounds (+9 more)

### Community 139 - "Shape"
Cohesion: 0.13
Nodes (10): Shape, attached, .detail, floating, .id, .title, BowlShape, .body (+2 more)

### Community 140 - "CalendarWidget"
Cohesion: 0.25
Nodes (3): CalendarWidget, .body, .calendar

### Community 141 - "Permissions"
Cohesion: 0.20
Nodes (3): Permissions, .micStatus, .body

### Community 142 - "Accent"
Cohesion: 0.12
Nodes (16): Accent, blue, .color, custom, graphite, green, .id, orange (+8 more)

### Community 143 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 144 - "DropSend"
Cohesion: 0.13
Nodes (11): DropSend, Found, .urls, DropTarget, .body, .done, .hint, .lit (+3 more)

### Community 145 - "EdgeStrip"
Cohesion: 0.13
Nodes (3): EdgeStrip, .canBecomeKey, StripView

### Community 146 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 148 - "NotchActions"
Cohesion: 0.18
Nodes (6): DictationWidget, .body, .last, .status, NotchActions, TrayWidget

### Community 149 - ".turnOn"
Cohesion: 0.18
Nodes (3): BatteryState, .detail, .symbol

### Community 150 - "WidgetHeader"
Cohesion: 0.17
Nodes (6): FocusLogWidget, .body, .list, .body, WidgetHeader, .body

### Community 151 - "WorldClockWidget"
Cohesion: 0.31
Nodes (3): WorldClockWidget, .addMenu, .body

### Community 153 - "NotchGeometry"
Cohesion: 0.22
Nodes (3): NotchGeometry, .summary, .screenFrame

### Community 154 - "Updater"
Cohesion: 0.18
Nodes (6): Relaunch, Updater, .automatic, Build, .currentBuild, Security

### Community 155 - "TextTask"
Cohesion: 0.10
Nodes (13): RewriteCheck, TextTask, CASUAL, CLEANUP, FORMAL, FRIENDLY, INSTRUCT, KEYPOINTS (+5 more)

### Community 156 - ".deliver"
Cohesion: 0.23
Nodes (3): NookField, .question, .body

### Community 157 - "japan_wallpaper.py"
Cohesion: 0.11
Nodes (17): add(), col(), fbm(), glow(), hill(), keep(), lerp(), limb() (+9 more)

### Community 158 - "Stats"
Cohesion: 0.15
Nodes (6): .item, HistoryTools, Item, Stats, HistoryToolsTests, .cal

### Community 159 - "SystemControls"
Cohesion: 0.11
Nodes (17): ControlCard, ControlsPanel, .bluetooth, .body, .power, .sound, .wifi, .wifiIcon (+9 more)

### Community 161 - "Snippets"
Cohesion: 0.35
Nodes (3): Snippets, Entry, SnippetsTests

### Community 162 - "Design.swift"
Cohesion: 0.15
Nodes (5): AdaptiveLabelStyle, HangingQuote, .body, HoverGrow, View

### Community 163 - "AppDelegate"
Cohesion: 0.05
Nodes (13): AppDelegate, LoginItem, .isOn, MicWatcher, OtherCopies, DiscordKeys, .appURL, .running (+5 more)

### Community 165 - "NowPlaying"
Cohesion: 0.17
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 166 - "Task"
Cohesion: 0.14
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 167 - "WidgetSize"
Cohesion: 0.18
Nodes (11): .widgetSizes, .body, WidgetSize, .factor, .id, large, .letter, medium (+3 more)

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
Cohesion: 0.25
Nodes (7): EditStrip, TileDrop, WidgetBoardView, .addButton, .body, .emptyBoard, WidgetTile

### Community 173 - "FocusLog"
Cohesion: 0.13
Nodes (9): .body, FocusDND, FocusLog, Entry, .folder, .today, .todayMinutes, FocusRounds (+1 more)

### Community 174 - ".body"
Cohesion: 0.24
Nodes (8): FocusExtrasRows, HomeSizeSection, .body, NoteVaultSection, WidgetListSection, .ordered, WidgetOptions, .body

### Community 176 - "DockSettings"
Cohesion: 0.07
Nodes (26): DockSettings, .discordVoice, .effectiveOpacity, .effectiveStyle, .enabled, .glassOpacity, .glow, .hideSystemDock (+18 more)

### Community 177 - "DockWidgetTile"
Cohesion: 0.16
Nodes (10): app, DiscordVoiceTile, .hoverText, DockWidgetList, .ordered, DockWidgetTile, .hovered, .hoverID (+2 more)

### Community 178 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 179 - "DockIcon"
Cohesion: 0.17
Nodes (6): DockIcons, DockIcon, .body, DockNameTag, .body, .body

### Community 180 - "NotchShape"
Cohesion: 0.18
Nodes (3): NotchShape, .animatableData, .body

### Community 181 - "View"
Cohesion: 0.09
Nodes (40): .body, .body, .body, .body, .body, .body, FantasyBars, FantasyBattery (+32 more)

### Community 183 - ".body"
Cohesion: 0.13
Nodes (14): MirrorCard, .body, NoteCard, .body, NoteEditor, .body, NoteWindow, TimerCard (+6 more)

### Community 184 - "Kind"
Cohesion: 0.22
Nodes (9): Kind, DASH, JOIN, MARK, NEWLINE, OPEN, PARAGRAPH, PAREN (+1 more)

### Community 185 - "Track"
Cohesion: 0.25
Nodes (4): ImageIO, .body, Track, trackTime()

### Community 187 - "ThemeShots"
Cohesion: 0.15
Nodes (7): ThemeShots, .menuBarStrip, NotchState, closed, home, tray, Shot

### Community 189 - "christmas_wallpaper.py"
Cohesion: 0.14
Nodes (14): add(), cabin(), col(), fbm(), fir(), glow(), hill(), lerp() (+6 more)

### Community 190 - "with"
Cohesion: 0.40
Nodes (5): with, if-no-files-found, key, name, path

### Community 191 - "SettingsScreen"
Cohesion: 0.16
Nodes (3): Page, SettingsScreen, TestActions

### Community 192 - "scriptorium_wallpaper.py"
Cohesion: 0.11
Nodes (11): col(), F(), fbm(), over(), P(), perspective_coeffs(), pointed_arch(), script_line() (+3 more)

### Community 193 - "cyberpunk_wallpaper.py"
Cohesion: 0.12
Nodes (12): add(), col(), fbm(), glow(), glyph(), lerp(), over(), sign() (+4 more)

### Community 194 - ".body"
Cohesion: 0.23
Nodes (8): PageHeader, .body, Panel, Token, .body, .body, .body, .body

### Community 195 - "House UI checklist"
Cohesion: 0.15
Nodes (10): divider(), FlowRow, hangQuote(), LevelMeter, Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched) (+2 more)

### Community 196 - "CaptureWidget"
Cohesion: 0.31
Nodes (3): Capture, CaptureWidget, .status

### Community 198 - "GlassFill"
Cohesion: 0.18
Nodes (13): BottomRounded, FrostedBlur, .body, GlassFill, .body, .edgeLight, .k, .olderGlass (+5 more)

### Community 199 - "pixel_font.py"
Cohesion: 0.38
Nodes (3): build(), draw(), rows()

### Community 200 - "Piece"
Cohesion: 0.22
Nodes (7): Piece, dash, join, lineBreak, mark, open, word

### Community 201 - "Command"
Cohesion: 0.25
Nodes (6): Command, next, pause, play, previous, toggle

### Community 203 - "AppKit"
Cohesion: 0.08
Nodes (15): AppKit, AudioToolbox, AVFoundation, Combine, CoreAudio, CoreWLAN, EventKit, Foundation (+7 more)

### Community 204 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 206 - "Page"
Cohesion: 0.25
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

### Community 207 - "DictationPlace"
Cohesion: 0.29
Nodes (7): DictationPlace, bottom, .detail, .id, notch, pointer, .title

### Community 210 - "FlowLayout"
Cohesion: 0.22
Nodes (4): FlowLayout, Row, .body, .body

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

### Community 218 - "write"
Cohesion: 0.13
Nodes (15): jobs, judge, write, needs, runs-on, timeout-minutes, mode, flag (+7 more)

### Community 219 - "rewrite_eval.py"
Cohesion: 0.25
Nodes (8): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request()

### Community 220 - "WidgetHost"
Cohesion: 0.24
Nodes (5): CoreGraphics, WidgetHost, dock, .gap, notch

### Community 222 - "Preferred"
Cohesion: 0.33
Nodes (5): Preferred, .id, spotify, system, .title

### Community 223 - "Style"
Cohesion: 0.33
Nodes (6): Style, black, .detail, glass, .id, .title

### Community 225 - "StatusStrip"
Cohesion: 0.33
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 226 - "MenusTab"
Cohesion: 0.21
Nodes (8): MenuRow, .body, MenusTab, .body, .header, .itemList, .results, .searchField

### Community 227 - "EarView"
Cohesion: 0.20
Nodes (7): LevelEar, .body, .rightEar, EarView, .body, TimerText, .body

### Community 228 - "TrayTab.swift"
Cohesion: 0.32
Nodes (7): ClipboardOrSend, .body, FilesCard, .dropHint, TrayTab, .body, .body

### Community 230 - "UpdateRow"
Cohesion: 0.18
Nodes (5): UpdateRow, .body, .detail, .title, UpdateCheck

### Community 231 - "CleanupGuard"
Cohesion: 0.22
Nodes (7): CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL, EMPTY

### Community 235 - "DS"
Cohesion: 0.19
Nodes (5): DS, TimeLeft, .split, .textModelStatus, .modelDetail

### Community 236 - "ThemeStore"
Cohesion: 0.23
Nodes (6): ThemeStore, .folder, .look, .setsWallpaper, Wallpaper, .macDefault

### Community 237 - "with"
Cohesion: 0.21
Nodes (12): steps, if, name, run, uses, with, key, merge-multiple (+4 more)

### Community 238 - "NookTheme"
Cohesion: 0.17
Nodes (12): NookTheme, christmas, cyberpunk, .detail, fantasy, .id, japan, pixel (+4 more)

### Community 239 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 240 - "Tab"
Cohesion: 0.18
Nodes (10): Tab, dictation, home, .icon, .id, menus, settings, .size (+2 more)

### Community 241 - "pixel_wallpaper.py"
Cohesion: 0.25
Nodes (6): cloud(), pine(), put(), rect(), ridge(), shade()

### Community 242 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 243 - "Theme.swift"
Cohesion: 0.29
Nodes (4): CoreText, Font, PixelFont, ThemeLook

### Community 245 - "SettingsTab"
Cohesion: 0.29
Nodes (4): LevelBar, .body, SettingsTab, .body

### Community 246 - "Way"
Cohesion: 0.25
Nodes (8): Way, airDrop, .icon, .id, mail, messages, .service, .title

### Community 247 - "Bool"
Cohesion: 0.36
Nodes (3): MenuBarHider, .isHidden, .body

### Community 249 - "FocusLength"
Cohesion: 0.29
Nodes (7): FocusLength, .id, long, .rest, short, .title, .work

### Community 250 - "MusicSides"
Cohesion: 0.29
Nodes (7): MusicSides, brief, .detail, .id, share, takeOver, .title

### Community 251 - "UpdateError"
Cohesion: 0.29
Nodes (7): UpdateError, badReply, .errorDescription, notOurs, readOnly, signature, unzip

### Community 252 - ".now"
Cohesion: 0.33
Nodes (3): Darwin, MemoryRelief, WallpaperTest

### Community 254 - "Command"
Cohesion: 0.33
Nodes (6): Command, next, pause, play, previous, toggle

### Community 257 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

## Knowledge Gaps
- **654 isolated node(s):** `NORMAL`, `LIVE`, `WARN`, `GOOD`, `PHONE` (+649 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1508 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **61 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppKit` connect `AppKit` to `NookCommand`, `DockView`, `Mover`, `DropSend`, `NookDriver.swift`, `NotchActions`, `CardLabel`, `NotchSettings`, `NotchGeometry`, `Updater`, `Hotkey`, `Design.swift`, `DockMiniWidgets.swift`, `AppDelegate`, `PillModel`, `WidgetBoardView`, `DockSettings`, `DockWidgetTile`, `DockIcon`, `MenuReader`, `.body`, `NotchPanel`, `Track`, `ThemeShots`, `.shootNotch`, `SpotifyReader`, `CaptureWidget`, `GlassFill`, `NotchView.swift`, `DockHider`, `DockMiniParts.swift`, `PillPanel`, `Dictator`, `WidgetHost`, `FakePlayer.swift`, `MenusTab`, `TrayTab.swift`, `Haptics`, `KeyView`, `.body`, `.run`, `AppSettings`, `Theme.swift`, `DockOptions`, `Bool`, `.load`?**
  _High betweenness centrality (0.088) - this node is a cross-community bridge._
- **Are the 8 inferred relationships involving `NotchSettings` (e.g. with `.body` and `.body`) actually correct?**
  _`NotchSettings` has 8 INFERRED edges - model-reasoned connections that need verification._
- **What connects `NORMAL`, `LIVE`, `WARN` to the rest of the system?**
  _654 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `MessagesReader` be split into smaller, more focused modules?**
  _Cohesion score 0.10160427807486631 - nodes in this community are weakly interconnected._
- **Why does `Dictator` connect `Dictator` to `Hotkey`, `AppDelegate`, `CaptureWidget`, `ThemeShots`, `Phase`, `SetupCard`, `PillPanel`, `DictateTab`, `.shootNotch`, `NotchActions`, `WidgetHeader`, `.body`, `NotchPanel`, `ModelStore`, `DockWidgetPopup`, `.deliver`, `ObservableObject`, `Recorder`?**
  _High betweenness centrality (0.079) - this node is a cross-community bridge._
- **Should `DockView` be split into smaller, more focused modules?**
  _Cohesion score 0.11051693404634581 - nodes in this community are weakly interconnected._
- **Why does `NotchSettings` connect `NotchSettings` to `NookNotes`, `.body`, `Identifiable`, `CalendarWidget`, `Accent`, `DropSend`, `OpenDelay`, `NotchActions`, `CardLabel`, `WidgetHeader`, `.turnOn`, `SystemControls`, `Motion`, `FileTray`, `.body`, `DockSettings`, `NotchModel`, `.body`, `NotchPanel`, `NotchView.swift`, `ClipboardHistory`, `GlowStrength`, `GlowView`, `DictationPlace`, `Style`, `StatusStrip`, `EarView`, `CaseIterable`, `TrayTab.swift`, `Ear`, `Theme.swift`, `Bool`, `FocusLength`, `MusicSides`, `ObservableObject`?**
  _High betweenness centrality (0.064) - this node is a cross-community bridge._