# Graph Report - nook-fs  (2026-12-23)

## Corpus Check
- 214 files · ~219,198 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 29 file(s) not represented in the graph (top: .xml 18, (none) 6, .keystore 1)

## Summary
- 4659 nodes · 9647 edges · 245 communities (190 shown, 55 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 747 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `368c1503`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .fix
- WidgetBoard
- MessagesReader
- DictationFormatter
- steps
- DockView
- SystemControls
- AmbientEffect
- Ui.kt
- Dictation
- NotchTabs.swift
- What the Mac version can reuse
- MainActivity
- NextMeeting
- NookDriver.swift
- LLM
- SwiftUI
- Test
- CardLabel
- NotchSettings
- steps
- Engine
- with
- ModelStore
- DockWidgetPopup
- Equatable
- ThemeArtNight.swift
- Recorder
- String
- HistoryEntry
- Recorder.kt
- PillModel
- View
- NotchMotion
- Inserter
- DockController
- Motion
- graph.yml
- build-engine.sh
- steps
- dictllm.c
- SettingsScreen.kt
- FileTray
- rewrite-retry-eval.yml
- steps
- Palette
- ThemeArt.swift
- DictateTab
- gen_data.py
- Identifiable
- NotchModel
- train.py
- steps
- DictationScreen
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
- env
- jobs
- Shape
- Side by side: our app vs Wispr Flow vs Eloquent
- Leftovers
- ClipboardHistory
- DockHider
- sys
- WidgetKind
- GlowView
- DockMiniParts.swift
- FocusRounds
- TextModel
- json
- numpy
- with
- inputs
- RewriteCheck
- rewrite-train.yml
- gen_rewrites.py
- steps
- Dictator
- FolderWatch
- AmbientLayerView
- ControlCard
- with
- build.yml
- jobs
- .report
- BarsView
- publish
- SettingsPage
- on
- Test
- .swiftlint.yml
- env
- Stats
- .body
- env
- WidgetSettings
- .isRequest
- .run
- AppSettings
- SetupCard
- Ear
- CameraView
- ArtInk
- NameFixer
- ModelHost
- Kind
- WeatherReader
- DictationFormatterTest.kt
- NookCommand
- ThemeViews.swift
- NookNotes
- Audio.swift
- .volume
- .entries
- Mover
- HistoryTools.kt
- FeatureSettings
- strict_guard.py
- AmbientSpot
- .body
- CaseIterable
- Phase
- DropSend
- StripView
- OpenDelay
- ScreenshotTest.kt
- .body
- .turnOn
- FocusLogWidget
- WidgetHeader
- CustomAccentPicker
- NotchGeometry
- Updater
- TextTask
- RealWordCheck
- japan_wallpaper.py
- CalendarWidget
- DiscordKeys
- Hotkey
- Snippets
- House UI checklist
- AppDelegate
- with
- NowPlaying
- Task
- WidgetSize
- AppKit
- publish-text-model.yml
- NotchView.swift
- NotchActions
- WidgetBoardView
- .render
- TextTasksTest
- CleanupGuard
- DockSettings
- file
- steps
- RealWordCheck
- NotchShape
- ThemeArtSeasons.swift
- .sync
- XCTestCase
- Kind
- Track
- VolumeKeys
- .desktop
- Ambience
- christmas_wallpaper.py
- with
- StatusItems.swift
- scriptorium_wallpaper.py
- cyberpunk_wallpaper.py
- RewriteCheck
- How Zach actually dictates
- CaptureWidget
- make-signing-key.sh
- GlassFill
- pixel_font.py
- DockView.swift
- Command
- Helper
- Foundation
- GlowStrength
- write
- FocusLog
- MenusTab
- build-llm.sh
- bundle.sh
- AmbientWallpaper
- DropSend.swift
- Tab
- inputs
- BrightnessKeys
- State
- CleanupGuardTests
- Flash
- NotchStyle
- Way
- WidgetHost
- FakePlayer.swift
- Preferred
- VisualEffect
- ClosedNotch
- FocusLength
- NookTimer
- StatusStrip
- Haptics
- .tail
- make_vault.py
- Download.kt
- ObservableObject
- Pane
- Kind
- NookTheme
- Status
- on
- .make
- pixel_wallpaper.py
- .now
- Command
- Snippets

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 108 edges
2. `WidgetKind` - 61 edges
3. `NotchModel` - 60 edges
4. `Dictator` - 45 edges
5. `ArtInk` - 42 edges
6. `NookTheme` - 41 edges
7. `ModelStore` - 40 edges
8. `NowPlaying` - 39 edges
9. `DictationScreen` - 38 edges
10. `MainActivity` - 38 edges

## Surprising Connections (you probably didn't know these)
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `House UI checklist` --references--> `Palette`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `Type`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `pill()`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `One component system, every state` --references--> `pill()`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (245 total, 55 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.09
Nodes (15): PageHeader, .body, Panel, Token, .body, .body, .body, .body (+7 more)

### Community 1 - "WidgetBoard"
Cohesion: 0.14
Nodes (8): .slots, .body, WidgetBoard, TileDrop, .body, WidgetListSection, .body, .ordered

### Community 2 - "MessagesReader"
Cohesion: 0.08
Nodes (15): MessagesReader, Access, granted, needed, unknown, .folder, Message, MessagesWidget (+7 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.18
Nodes (12): DictationFormatter, Break, Command, Config, Dash, Join, Mark, Open (+4 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "DockView"
Cohesion: 0.13
Nodes (16): DockOutline, DockView, .attached, .body, .divider, .flare, .glass, .side (+8 more)

### Community 6 - "SystemControls"
Cohesion: 0.15
Nodes (6): .sound, SystemControls, .canSetBluetooth, Device, .id, Output

### Community 7 - "AmbientEffect"
Cohesion: 0.07
Nodes (24): AmbientEffect, bats, cloud, dust, embers, flicker, flyingLights, glint (+16 more)

### Community 8 - "Ui.kt"
Cohesion: 0.07
Nodes (25): afterTextChanged(), TextWatcher, ButtonKind, FILLED, OUTLINED, TEXT, TONAL, face() (+17 more)

### Community 9 - "Dictation"
Cohesion: 0.29
Nodes (6): Builds, Dictation, How a dictation flows, Measured, Memory and disk, Where things are

### Community 11 - "NotchTabs.swift"
Cohesion: 0.09
Nodes (27): ExtrasOptions, .body, AccentSwatches, .body, ClosedOptions, .body, ClosedPreview, .body (+19 more)

### Community 12 - "What the Mac version can reuse"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 15 - "MainActivity"
Cohesion: 0.11
Nodes (4): Engine, Result, MainActivity, Listener

### Community 16 - "NextMeeting"
Cohesion: 0.13
Nodes (6): NextMeeting, Access, denied, granted, unknown, Meeting

### Community 17 - "NookDriver.swift"
Cohesion: 0.07
Nodes (43): DockRightClick, Catcher, KeyView, act(), alive(), all(), attr(), backdrop() (+35 more)

### Community 18 - "LLM"
Cohesion: 0.08
Nodes (15): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, LLMError, .errorDescription (+7 more)

### Community 19 - "SwiftUI"
Cohesion: 0.17
Nodes (5): AVFoundation, DictationText, ServiceManagement, SwiftUI, XCTest

### Community 20 - "Test"
Cohesion: 0.18
Nodes (3): NameFixerTest, SnippetsTest, WordLearnerTest

### Community 21 - "CardLabel"
Cohesion: 0.11
Nodes (18): BatteryCard, .body, CardLabel, .body, ControlButton, .body, MeetingCard, .body (+10 more)

### Community 22 - "NotchSettings"
Cohesion: 0.06
Nodes (31): MenuBarHider, .isHidden, NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch (+23 more)

### Community 23 - "steps"
Cohesion: 0.22
Nodes (16): steps, GH_REPO, GH_TOKEN, SIGNING_P12_BASE64, SIGNING_P12_PASSWORD, steps, steps, steps (+8 more)

### Community 24 - "Engine"
Cohesion: 0.07
Nodes (14): Engine, API, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing (+6 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (14): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+6 more)

### Community 27 - "DockWidgetPopup"
Cohesion: 0.11
Nodes (14): DiscordVoiceTile, .hoverText, DockWidgetList, .ordered, DockWidgetPopup, DockWidgetTile, .body, .hovered (+6 more)

### Community 28 - "Equatable"
Cohesion: 0.08
Nodes (22): DictationFormatter, Command, Config, Kind, dash, join, mark, newline (+14 more)

### Community 29 - "ThemeArtNight.swift"
Cohesion: 0.14
Nodes (25): .art, .body, .art, CandleBattery, .body, CyberBars, CyberBattery, CyberDate (+17 more)

### Community 30 - "Recorder"
Cohesion: 0.08
Nodes (9): Recorder, .isRecording, Link, .peakLevel, RecorderError, .errorDescription, noMic, startFailed (+1 more)

### Community 31 - "String"
Cohesion: 0.17
Nodes (8): CleanupGuard, Re, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 32 - "HistoryEntry"
Cohesion: 0.08
Nodes (15): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+7 more)

### Community 33 - "Recorder.kt"
Cohesion: 0.08
Nodes (11): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, Recorder (+3 more)

### Community 34 - "PillModel"
Cohesion: 0.08
Nodes (24): .body, .keySymbol, .body, .leftEar, .peek, KeyCap, .body, PillModel (+16 more)

### Community 35 - "View"
Cohesion: 0.13
Nodes (31): SymbolTile, .plain, DockMini, .body, .preview, InfoBlock, .body, MiniBattery (+23 more)

### Community 36 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 37 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "DockController"
Cohesion: 0.13
Nodes (10): DockController, .bottomGap, .screen, State, .menuOpen, DockPanel, .canBecomeKey, .canBecomeMain (+2 more)

### Community 39 - "Motion"
Cohesion: 0.20
Nodes (10): Motion, bars, breathe, .detail, .glows, .id, off, pulse (+2 more)

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 42 - "steps"
Cohesion: 0.07
Nodes (29): concurrency, cancel-in-progress, group, env, GH_REPO, GH_TOKEN, MODES, REST_MODES (+21 more)

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "SettingsScreen.kt"
Cohesion: 0.07
Nodes (4): Page, SettingsScreen, TestActions, rounded()

### Community 45 - "FileTray"
Cohesion: 0.26
Nodes (5): FileTray, Item, .body, FileTile, .body

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.14
Nodes (13): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, name, on (+5 more)

### Community 47 - "steps"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, GH_REPO, GH_TOKEN, jobs, shots, name (+14 more)

### Community 48 - "Palette"
Cohesion: 0.10
Nodes (11): divider(), LevelMeter, Palette, RecordButton, Mode, DISABLED, IDLE, LISTENING (+3 more)

### Community 49 - "ThemeArt.swift"
Cohesion: 0.09
Nodes (36): .body, ArtDiamond, .body, FantasyBars, FantasyBattery, .body, FantasyDate, .body (+28 more)

### Community 50 - "DictateTab"
Cohesion: 0.15
Nodes (7): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount, Tip

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "Identifiable"
Cohesion: 0.14
Nodes (5): MenuItem, MenuReader, .query, TopMenu, .searchField

### Community 53 - "NotchModel"
Cohesion: 0.09
Nodes (12): HomeTab, .body, NotchModel, .earWidth, .sharesMusic, .showsEars, .showsMusic, .showsPeek (+4 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "steps"
Cohesion: 0.07
Nodes (26): runs-on, steps, env, BUILD, GH_REPO, GH_TOKEN, RUN_ID, jobs (+18 more)

### Community 56 - "DictationScreen"
Cohesion: 0.11
Nodes (7): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN

### Community 57 - "NotchPanel"
Cohesion: 0.09
Nodes (5): FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain, .screenFrame

### Community 60 - "DockModel"
Cohesion: 0.20
Nodes (3): DockModel, Item, .trashURL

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
Cohesion: 0.15
Nodes (13): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+5 more)

### Community 67 - "MainActivity.kt"
Cohesion: 0.09
Nodes (3): SettingsActivity, Listener, matchSystemBars()

### Community 68 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 69 - "env"
Cohesion: 0.17
Nodes (11): concurrency, cancel-in-progress, group, env, CRISPASR_SHA, LLAMA_TAG, LLM_REPO, MODEL_URL (+3 more)

### Community 70 - "jobs"
Cohesion: 0.25
Nodes (8): runs-on, timeout-minutes, jobs, build, look, needs, runs-on, timeout-minutes

### Community 71 - "Shape"
Cohesion: 0.11
Nodes (15): .plain, CupShape, Steam, .body, StickyShape, Shape, attached, .detail (+7 more)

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
Cohesion: 0.13
Nodes (5): DockHider, .isHidden, .snapshotURL, Log, os

### Community 76 - "sys"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 77 - "WidgetKind"
Cohesion: 0.08
Nodes (24): .dockUnits, .available, WidgetKind, battery, .blurb, calendar, capture, dictation (+16 more)

### Community 78 - "GlowView"
Cohesion: 0.15
Nodes (10): GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion, .sparkWidth (+2 more)

### Community 79 - "DockMiniParts.swift"
Cohesion: 0.08
Nodes (26): BatteryGlyph, .body, .plain, CoffeeCup, .body, DateBlock, .plain, DockLook (+18 more)

### Community 80 - "FocusRounds"
Cohesion: 0.21
Nodes (4): .body, FocusDND, FocusRounds, .inSession

### Community 82 - "json"
Cohesion: 0.12
Nodes (19): rows(), app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations() (+11 more)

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
Nodes (12): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, name, permissions (+4 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "steps"
Cohesion: 0.08
Nodes (25): concurrency, cancel-in-progress, group, GH_REPO, GH_TOKEN, jobs, shots, name (+17 more)

### Community 90 - "Dictator"
Cohesion: 0.10
Nodes (7): Dictator, NookField, .question, PillPanel, .canBecomeKey, .canBecomeMain, .body

### Community 91 - "FolderWatch"
Cohesion: 0.13
Nodes (4): FolderWatch, ScreenshotShelf, .folder, XAttr

### Community 92 - "AmbientLayerView"
Cohesion: 0.12
Nodes (10): AmbientLayerView, .isFlipped, .picture, .seen, .spots, .steady, AmbientOverlay, .body (+2 more)

### Community 93 - "ControlCard"
Cohesion: 0.17
Nodes (13): ControlCard, ControlsPanel, .bluetooth, .power, .wifi, .wifiIcon, DeviceRow, .body (+5 more)

### Community 94 - "with"
Cohesion: 0.25
Nodes (8): with, distribution, gradle-version, if-no-files-found, java-version, key, name, path

### Community 95 - "build.yml"
Cohesion: 0.29
Nodes (5): concurrency, cancel-in-progress, group, name, build-android.sh script

### Community 96 - "jobs"
Cohesion: 0.29
Nodes (7): runs-on, timeout-minutes, jobs, build, text-helper, runs-on, timeout-minutes

### Community 98 - "BarsView"
Cohesion: 0.19
Nodes (4): BreathingGlow, MusicBars, BarsView, .intrinsicContentSize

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

### Community 105 - "Stats"
Cohesion: 0.17
Nodes (5): HistoryTools, Item, Stats, HistoryToolsTests, .cal

### Community 106 - ".body"
Cohesion: 0.19
Nodes (6): AppWindows, Window, DiscordControl, DockBadges, .openDiscord, .body

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "WidgetSettings"
Cohesion: 0.13
Nodes (16): FocusExtrasRows, HomeSizeSection, .body, NoteVaultSection, .body, WidgetOptions, .body, WidgetSettings (+8 more)

### Community 111 - "AppSettings"
Cohesion: 0.07
Nodes (26): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+18 more)

### Community 112 - "SetupCard"
Cohesion: 0.06
Nodes (30): Layers, TimeLeft, MainView, .body, Page, dictate, history, .icon (+22 more)

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 116 - "CameraView"
Cohesion: 0.22
Nodes (4): CameraPreview, CameraView, MirrorCard, .body

### Community 117 - "ArtInk"
Cohesion: 0.06
Nodes (37): .body, EarView, .shown, ArtInk, .goldBand, .body, .body, .body (+29 more)

### Community 120 - "NameFixer"
Cohesion: 0.22
Nodes (5): CommonWords, NameFixer, Piece, WordLearner, Suggestion

### Community 122 - "ModelHost"
Cohesion: 0.08
Nodes (16): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, HostedModel, LockedFlag (+8 more)

### Community 125 - "Kind"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "WeatherReader"
Cohesion: 0.17
Nodes (7): .body, WeatherReader, .fahrenheit, Report, WeatherWidget, .body, .pickPlace

### Community 130 - "NookCommand"
Cohesion: 0.17
Nodes (8): Apps, NookCommand, focus, music, .notice, open, stopTimer, timer

### Community 131 - "ThemeViews.swift"
Cohesion: 0.12
Nodes (18): DockWidgetPanel, .body, .body, .body, CardFill, .body, FantasyTrim, .body (+10 more)

### Community 132 - "NookNotes"
Cohesion: 0.12
Nodes (17): NookNotes, .note, .openCount, Saved, Todo, NoteMirror, .lastWrite, .url (+9 more)

### Community 133 - "Audio.swift"
Cohesion: 0.18
Nodes (3): Mic, Mics, Wav

### Community 134 - ".volume"
Cohesion: 0.22
Nodes (3): .body, SystemStatus, .macOSMajor

### Community 137 - "HistoryTools.kt"
Cohesion: 0.19
Nodes (3): HistoryTools, Item, Stats

### Community 138 - "FeatureSettings"
Cohesion: 0.09
Nodes (17): FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder, .focusRounds (+9 more)

### Community 139 - "strict_guard.py"
Cohesion: 0.17
Nodes (11): align(), all_filler(), apply(), check(), false_start(), paused(), restore(), span_ok() (+3 more)

### Community 140 - "AmbientSpot"
Cohesion: 0.24
Nodes (9): AmbientSpot, AmbientSlot, battery, cup, note, panel, ring, steam (+1 more)

### Community 141 - ".body"
Cohesion: 0.16
Nodes (4): Permissions, .micStatus, .body, .body

### Community 142 - "CaseIterable"
Cohesion: 0.04
Nodes (53): Accent, blue, .color, custom, graphite, green, .id, orange (+45 more)

### Community 143 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 144 - "DropSend"
Cohesion: 0.15
Nodes (9): DropSend, Found, .urls, DropTarget, .body, .done, .hint, .lit (+1 more)

### Community 146 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 148 - ".body"
Cohesion: 0.14
Nodes (8): DictationWidget, .last, .status, TrayWidget, BatteryWidget, .body, WidgetView, .body

### Community 149 - ".turnOn"
Cohesion: 0.19
Nodes (3): BatteryState, .detail, .symbol

### Community 150 - "FocusLogWidget"
Cohesion: 0.22
Nodes (3): FocusLogWidget, .body, .list

### Community 151 - "WidgetHeader"
Cohesion: 0.23
Nodes (4): WidgetHeader, WorldClockWidget, .addMenu, .body

### Community 154 - "Updater"
Cohesion: 0.09
Nodes (15): UpdateRow, .body, .detail, .title, Updater, .automatic, Build, .currentBuild (+7 more)

### Community 155 - "TextTask"
Cohesion: 0.14
Nodes (11): TextTask, CASUAL, CLEANUP, FORMAL, FRIENDLY, INSTRUCT, KEYPOINTS, LONG (+3 more)

### Community 157 - "japan_wallpaper.py"
Cohesion: 0.11
Nodes (17): add(), col(), fbm(), glow(), hill(), keep(), lerp(), limb() (+9 more)

### Community 158 - "CalendarWidget"
Cohesion: 0.19
Nodes (3): CalendarWidget, .body, .calendar

### Community 159 - "DiscordKeys"
Cohesion: 0.14
Nodes (7): DiscordKeys, .appURL, .running, DiscordWidget, .body, .count, DockBadge

### Community 161 - "Snippets"
Cohesion: 0.31
Nodes (3): Snippets, Entry, SnippetsTests

### Community 162 - "House UI checklist"
Cohesion: 0.07
Nodes (18): FlowRow, hangQuote(), Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched), One component system, every state, The rules (+10 more)

### Community 163 - "AppDelegate"
Cohesion: 0.09
Nodes (4): AppDelegate, LoginItem, .isOn, MicWatcher

### Community 164 - "with"
Cohesion: 0.21
Nodes (12): steps, if, name, run, uses, with, key, merge-multiple (+4 more)

### Community 165 - "NowPlaying"
Cohesion: 0.16
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 166 - "Task"
Cohesion: 0.14
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 167 - "WidgetSize"
Cohesion: 0.15
Nodes (10): .widgetSizes, WidgetSize, .factor, .id, large, .letter, medium, .next (+2 more)

### Community 168 - "AppKit"
Cohesion: 0.18
Nodes (5): AppKit, ApplicationServices, Relaunch, DiscordTest, Security

### Community 169 - "publish-text-model.yml"
Cohesion: 0.13
Nodes (14): env, BLEND_FILE, BLEND_RUN, TAG, TRAIN_RUN, jobs, publish, name (+6 more)

### Community 170 - "NotchView.swift"
Cohesion: 0.14
Nodes (15): CoverArt, .body, EarWidthKey, MeasuredWidthKey, NotchChips, NotchRoot, .body, .flare (+7 more)

### Community 172 - "WidgetBoardView"
Cohesion: 0.35
Nodes (7): EditStrip, .body, WidgetBoardView, .addButton, .body, .emptyBoard, WidgetTile

### Community 173 - ".render"
Cohesion: 0.23
Nodes (4): History, Entry, HistoryActivity, dp()

### Community 175 - "CleanupGuard"
Cohesion: 0.22
Nodes (7): CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL, EMPTY

### Community 176 - "DockSettings"
Cohesion: 0.05
Nodes (28): DockOptions, .body, DockSettings, .discordVoice, .effectiveOpacity, .effectiveStyle, .enabled, .glassOpacity (+20 more)

### Community 178 - "steps"
Cohesion: 0.15
Nodes (13): GH_TOKEN, steps, env, if, name, run, uses, with (+5 more)

### Community 181 - "ThemeArtSeasons.swift"
Cohesion: 0.11
Nodes (24): .art, .body, .body, BambooBattery, BannerBars, BrushRing, CandyCaneBattery, ChristmasDate (+16 more)

### Community 183 - "XCTestCase"
Cohesion: 0.18
Nodes (6): .line, DictationFormatterTests, Case, ParseError, RealWordCheckTests, FormatterNamesTests

### Community 184 - "Kind"
Cohesion: 0.22
Nodes (9): Kind, DASH, JOIN, MARK, NEWLINE, OPEN, PARAGRAPH, PAREN (+1 more)

### Community 185 - "Track"
Cohesion: 0.25
Nodes (4): ImageIO, .body, Track, trackTime()

### Community 187 - ".desktop"
Cohesion: 0.14
Nodes (7): ThemeShots, .menuBarStrip, NotchState, closed, home, tray, Shot

### Community 188 - "Ambience"
Cohesion: 0.33
Nodes (3): Ambience, .alive, .liveWallpaper

### Community 189 - "christmas_wallpaper.py"
Cohesion: 0.14
Nodes (14): add(), cabin(), col(), fbm(), fir(), glow(), hill(), lerp() (+6 more)

### Community 190 - "with"
Cohesion: 0.40
Nodes (5): with, if-no-files-found, key, name, path

### Community 191 - "StatusItems.swift"
Cohesion: 0.13
Nodes (15): AudioToolbox, CoreAudio, CoreWLAN, .body, .body, BatteryBadge, .body, BluetoothGlyph (+7 more)

### Community 192 - "scriptorium_wallpaper.py"
Cohesion: 0.11
Nodes (11): col(), F(), fbm(), over(), P(), perspective_coeffs(), pointed_arch(), script_line() (+3 more)

### Community 193 - "cyberpunk_wallpaper.py"
Cohesion: 0.12
Nodes (12): add(), col(), fbm(), glow(), glyph(), lerp(), over(), sign() (+4 more)

### Community 195 - "How Zach actually dictates"
Cohesion: 0.22
Nodes (6): graphify, UI, How a UI change gets made, How Zach actually dictates, Mac (MacBook M3, 8 GB), Phone (Galaxy S26 Ultra, often with Galaxy Buds)

### Community 196 - "CaptureWidget"
Cohesion: 0.31
Nodes (3): Capture, CaptureWidget, .status

### Community 198 - "GlassFill"
Cohesion: 0.11
Nodes (16): AppKitGlass, BottomRounded, FrostedBlur, GlassFill, .body, .edgeLight, .k, .olderGlass (+8 more)

### Community 199 - "pixel_font.py"
Cohesion: 0.38
Nodes (3): build(), draw(), rows()

### Community 200 - "DockView.swift"
Cohesion: 0.16
Nodes (7): DockIcons, DockIcon, .body, DockNameTag, .body, DockTrash, .body

### Community 201 - "Command"
Cohesion: 0.25
Nodes (6): Command, next, pause, play, previous, toggle

### Community 203 - "Foundation"
Cohesion: 0.08
Nodes (8): Combine, CryptoKit, EventKit, Foundation, IOBluetooth, IOKit.ps, Demo, UpdateCheck

### Community 204 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 205 - "write"
Cohesion: 0.13
Nodes (15): jobs, judge, write, needs, runs-on, timeout-minutes, mode, flag (+7 more)

### Community 206 - "FocusLog"
Cohesion: 0.32
Nodes (5): FocusLog, Entry, .folder, .today, .todayMinutes

### Community 207 - "MenusTab"
Cohesion: 0.23
Nodes (7): MenuRow, .body, MenusTab, .body, .header, .itemList, .results

### Community 211 - "DropSend.swift"
Cohesion: 0.23
Nodes (10): ClipboardOrSend, .body, DropTargets, .body, FilesCard, .dropHint, TrayTab, .body (+2 more)

### Community 212 - "Tab"
Cohesion: 0.17
Nodes (10): Tab, dictation, home, .icon, .id, menus, settings, .size (+2 more)

### Community 213 - "inputs"
Cohesion: 0.14
Nodes (14): description, required, description, required, blend_file, blend_run, tag, train_run (+6 more)

### Community 214 - "BrightnessKeys"
Cohesion: 0.14
Nodes (4): CoreGraphics, BrightnessKeys, Screen, .builtIn

### Community 215 - "State"
Cohesion: 0.29
Nodes (7): State, available, checking, failed, idle, installing, upToDate

### Community 217 - "Flash"
Cohesion: 0.22
Nodes (8): Flash, charging, done, level, lowBattery, newMessage, notice, timerDone

### Community 218 - "NotchStyle"
Cohesion: 0.22
Nodes (9): NotchStyle, .amber, .card, .cardRadius, .green, .row, .rowHover, .secondary (+1 more)

### Community 219 - "Way"
Cohesion: 0.25
Nodes (8): Way, airDrop, .icon, .id, mail, messages, .service, .title

### Community 220 - "WidgetHost"
Cohesion: 0.31
Nodes (4): WidgetHost, dock, .gap, notch

### Community 222 - "Preferred"
Cohesion: 0.33
Nodes (5): Preferred, .id, spotify, system, .title

### Community 223 - "VisualEffect"
Cohesion: 0.43
Nodes (3): .body, .body, VisualEffect

### Community 225 - "ClosedNotch"
Cohesion: 0.18
Nodes (7): LevelEar, .body, ClosedNotch, .musicEars, .musicShared, .rightEar, .timerEars

### Community 226 - "FocusLength"
Cohesion: 0.29
Nodes (7): FocusLength, .id, long, .rest, short, .title, .work

### Community 227 - "NookTimer"
Cohesion: 0.16
Nodes (7): NookTimer, .isActive, .isRunning, TimerCard, .body, .idle, .running

### Community 228 - "StatusStrip"
Cohesion: 0.33
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 231 - "make_vault.py"
Cohesion: 0.43
Nodes (3): area(), main(), note_names()

### Community 234 - "Pane"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

### Community 235 - "Kind"
Cohesion: 0.33
Nodes (6): Kind, focus, .icon, rest, timer, .title

### Community 236 - "NookTheme"
Cohesion: 0.09
Nodes (22): CoreText, Font, NookTheme, christmas, cyberpunk, .detail, fantasy, .id (+14 more)

### Community 237 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

### Community 238 - "on"
Cohesion: 0.50
Nodes (4): on, push, branches, paths

### Community 241 - "pixel_wallpaper.py"
Cohesion: 0.25
Nodes (6): cloud(), pine(), put(), rect(), ridge(), shade()

### Community 252 - ".now"
Cohesion: 0.33
Nodes (3): Darwin, MemoryRelief, WallpaperTest

### Community 254 - "Command"
Cohesion: 0.33
Nodes (6): Command, next, pause, play, previous, toggle

## Knowledge Gaps
- **680 isolated node(s):** `NORMAL`, `LIVE`, `WARN`, `GOOD`, `PHONE` (+675 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1606 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **55 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `Hotkey`, `AppDelegate`, `NookNotes`, `CaptureWidget`, `ObservableObject`, `.desktop`, `Phase`, `SetupCard`, `DictateTab`, `.body`, `FocusLogWidget`, `NotchPanel`, `ModelStore`, `DockWidgetPopup`, `.shootNotch`, `Recorder`?**
  _High betweenness centrality (0.086) - this node is a cross-community bridge._
- **Are the 8 inferred relationships involving `NotchSettings` (e.g. with `.body` and `.body`) actually correct?**
  _`NotchSettings` has 8 INFERRED edges - model-reasoned connections that need verification._
- **What connects `NORMAL`, `LIVE`, `WARN` to the rest of the system?**
  _680 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.fix` be split into smaller, more focused modules?**
  _Cohesion score 0.08888888888888889 - nodes in this community are weakly interconnected._
- **Why does `NotchSettings` connect `NotchSettings` to `NookNotes`, `NotchTabs.swift`, `CaseIterable`, `DropSend`, `OpenDelay`, `.body`, `CardLabel`, `FocusLogWidget`, `CalendarWidget`, `Motion`, `NotchView.swift`, `FileTray`, `DockSettings`, `NotchModel`, `NotchPanel`, `StatusItems.swift`, `ClipboardHistory`, `GlowStrength`, `GlowView`, `DropSend.swift`, `ControlCard`, `ClosedNotch`, `FocusLength`, `BarsView`, `StatusStrip`, `NookTimer`, `ObservableObject`, `NookTheme`, `WidgetSettings`, `Ear`, `CameraView`, `ArtInk`?**
  _High betweenness centrality (0.085) - this node is a cross-community bridge._
- **Should `WidgetBoard` be split into smaller, more focused modules?**
  _Cohesion score 0.13666666666666666 - nodes in this community are weakly interconnected._
- **Why does `AppKit` connect `AppKit` to `NookCommand`, `MessagesReader`, `NookNotes`, `AmbientEffect`, `Mover`, `NotchTabs.swift`, `NookDriver.swift`, `SwiftUI`, `.body`, `CardLabel`, `NotchSettings`, `DockWidgetPopup`, `Hotkey`, `House UI checklist`, `View`, `PillModel`, `DockController`, `NotchView.swift`, `WidgetBoardView`, `DockSettings`, `Identifiable`, `NotchShape`, `NotchPanel`, `Track`, `.desktop`, `.shootNotch`, `StatusItems.swift`, `SpotifyReader`, `CaptureWidget`, `GlassFill`, `DockView.swift`, `Leftovers`, `ClipboardHistory`, `Foundation`, `DockMiniParts.swift`, `FocusRounds`, `MenusTab`, `DropSend.swift`, `BrightnessKeys`, `Dictator`, `AmbientLayerView`, `FakePlayer.swift`, `Haptics`, `NookTheme`, `.run`, `AppSettings`?**
  _High betweenness centrality (0.073) - this node is a cross-community bridge._