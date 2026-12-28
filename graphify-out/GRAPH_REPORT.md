# Graph Report - nook-songid  (2026-12-28)

## Corpus Check
- 215 files · ~221,298 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 29 file(s) not represented in the graph (top: .xml 18, (none) 6, .keystore 1)

## Summary
- 4714 nodes · 9779 edges · 240 communities (186 shown, 54 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 760 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `6f63bb41`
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
- SongFinder
- What the Mac version can reuse
- DictationScreen
- NextMeeting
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
- DockWidgetTile
- DictationFormatter
- ThemeArtNight.swift
- Recorder
- String
- HistoryEntry
- Recorder.kt
- PillModel
- View
- Identifiable
- Inserter
- DockController
- Motion
- graph.yml
- build-engine.sh
- steps
- dictllm.c
- FileTray
- DockWidgetPopup
- steps
- Palette
- ThemeArt.swift
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- steps
- DateBlock
- NotchPanel
- Nook for Mac
- Package.swift
- DockModel
- .shootNotch
- publish
- SpotifyReader
- runner
- cleanup_eval.py
- SettingsScreen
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
- TextTask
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
- CaseIterable
- on
- Test
- .swiftlint.yml
- env
- UpdateRow
- .body
- env
- .body
- .isRequest
- .run
- AppSettings
- SwiftUI
- Ear
- ToolsTab.swift
- ArtInk
- NameFixer
- ModelHost
- Kind
- WeatherReader
- file
- NookCommand
- .body
- NookNotes
- Mic
- NSView
- WidgetSettings
- Mover
- HistoryTools.kt
- FeatureSettings
- strict_guard.py
- AmbientSpot
- SettingsTab
- Accent
- Phase
- DropSend
- EdgeStrip
- OpenDelay
- Audio.swift
- NotchActions
- .turnOn
- .deliver
- WorldClockWidget
- CustomAccentPicker
- baselines
- Updater
- .sync
- RealWordCheck
- japan_wallpaper.py
- .format
- DiscordKeys
- Hotkey
- Equatable
- FlowLayout
- .applicationDidFinishLaunching
- Engine
- NowPlaying
- Task
- WidgetSize
- AppKit
- publish-text-model.yml
- NotchView.swift
- DownloadWatcher
- WidgetBoardView
- .render
- .art
- RealWordCheck
- DockSettings
- DockOptions
- steps
- Kind
- NotchShape
- ThemeArtSeasons.swift
- AirPodsWatcher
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
- .load
- How Zach actually dictates
- CaptureWidget
- make-signing-key.sh
- GlassFill
- pixel_font.py
- DockIcons
- Command
- .send
- Foundation
- GlowStrength
- rewrite-retry-eval.yml
- FocusLog
- MusicSides
- build-llm.sh
- bundle.sh
- AmbientWallpaper
- DropTarget
- Tab
- inputs
- BrightnessKeys
- State
- CleanupGuardTests
- .offerToQuit
- UpdateError
- .sync
- WidgetHost
- teacher
- Preferred
- PressGrow
- FocusLength
- NookTimer
- StatusStrip
- Haptics
- make_vault.py
- ObservableObject
- Pane
- NookTheme
- Status
- .make
- pixel_wallpaper.py
- .now
- Command
- Snippets

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 109 edges
2. `WidgetKind` - 62 edges
3. `NotchModel` - 61 edges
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
- `House UI checklist` --references--> `RecordButton`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `One component system, every state` --references--> `RecordButton`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `One component system, every state` --references--> `Panel`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Components.swift

## Import Cycles
- None detected.

## Communities (240 total, 54 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.07
Nodes (17): PageHeader, .body, Panel, Token, .body, .body, .body, Font (+9 more)

### Community 1 - "WidgetBoard"
Cohesion: 0.16
Nodes (8): .slots, .body, .widgetSizes, WidgetBoard, .body, WidgetListSection, .body, .ordered

### Community 2 - "MessagesReader"
Cohesion: 0.09
Nodes (14): MessagesReader, Access, granted, needed, unknown, .folder, Message, MessagesWidget (+6 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.19
Nodes (12): DictationFormatter, Break, Command, Config, Dash, Join, Mark, Open (+4 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "DockView"
Cohesion: 0.10
Nodes (21): DockIcon, .body, DockNameTag, .body, DockOutline, DockTrash, DockView, .attached (+13 more)

### Community 6 - "SystemControls"
Cohesion: 0.14
Nodes (6): .body, SystemControls, .canSetBluetooth, Device, .id, Output

### Community 7 - "AmbientEffect"
Cohesion: 0.07
Nodes (24): AmbientEffect, bats, cloud, dust, embers, flicker, flyingLights, glint (+16 more)

### Community 8 - "Ui.kt"
Cohesion: 0.05
Nodes (35): afterTextChanged(), TextWatcher, ButtonKind, FILLED, OUTLINED, TEXT, TONAL, divider() (+27 more)

### Community 9 - "Dictation"
Cohesion: 0.29
Nodes (6): Builds, Dictation, How a dictation flows, Measured, Memory and disk, Where things are

### Community 11 - "SongFinder"
Cohesion: 0.07
Nodes (19): Pulse, .body, SongFinder, Song, State, failed, found, idle (+11 more)

### Community 12 - "What the Mac version can reuse"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 15 - "DictationScreen"
Cohesion: 0.05
Nodes (10): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN, MainActivity (+2 more)

### Community 16 - "NextMeeting"
Cohesion: 0.07
Nodes (10): .content, NextMeeting, Access, denied, granted, unknown, Meeting, CalendarWidget (+2 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (40): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+32 more)

### Community 18 - "LLM"
Cohesion: 0.08
Nodes (15): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, LLMError, .errorDescription (+7 more)

### Community 20 - "Test"
Cohesion: 0.17
Nodes (3): NameFixerTest, SnippetsTest, WordLearnerTest

### Community 21 - "CardLabel"
Cohesion: 0.16
Nodes (13): BatteryCard, .body, CardLabel, .body, ControlButton, MeetingCard, .body, MusicCard (+5 more)

### Community 22 - "NotchSettings"
Cohesion: 0.04
Nodes (55): ExtrasOptions, .body, MenuBarHider, .isHidden, NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn (+47 more)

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

### Community 27 - "DockWidgetTile"
Cohesion: 0.17
Nodes (9): DiscordVoiceTile, .hoverText, DockWidgetList, .ordered, DockWidgetTile, .hovered, .hoverID, .open (+1 more)

### Community 28 - "DictationFormatter"
Cohesion: 0.15
Nodes (11): DictationFormatter, Config, Piece, dash, join, lineBreak, mark, open (+3 more)

### Community 29 - "ThemeArtNight.swift"
Cohesion: 0.16
Nodes (20): .art, .art, .body, .body, CandleBattery, CyberBars, CyberBattery, CyberDate (+12 more)

### Community 30 - "Recorder"
Cohesion: 0.08
Nodes (9): Recorder, .isRecording, Link, .peakLevel, RecorderError, .errorDescription, noMic, startFailed (+1 more)

### Community 31 - "String"
Cohesion: 0.19
Nodes (8): CleanupGuard, Re, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 32 - "HistoryEntry"
Cohesion: 0.05
Nodes (20): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+12 more)

### Community 33 - "Recorder.kt"
Cohesion: 0.08
Nodes (11): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, Recorder (+3 more)

### Community 34 - "PillModel"
Cohesion: 0.08
Nodes (27): .body, .keySymbol, ClosedNotch, .leftEar, .musicEars, .musicShared, .peek, .timerEars (+19 more)

### Community 35 - "View"
Cohesion: 0.09
Nodes (39): GaugeRing, .body, .plain, PreviewRow, .body, DockMini, .body, .preview (+31 more)

### Community 36 - "Identifiable"
Cohesion: 0.09
Nodes (21): Show, always, atBottom, .detail, .id, .title, Size, .icon (+13 more)

### Community 37 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "DockController"
Cohesion: 0.16
Nodes (5): DockController, .bottomGap, .screen, State, .menuOpen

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

### Community 45 - "FileTray"
Cohesion: 0.26
Nodes (5): FileTray, Item, .body, FileTile, .body

### Community 46 - "DockWidgetPopup"
Cohesion: 0.17
Nodes (6): DockWidgetPanel, DockWidgetPopup, .body, PopupPanel, .canBecomeKey, .canBecomeMain

### Community 47 - "steps"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, GH_REPO, GH_TOKEN, jobs, shots, name (+14 more)

### Community 48 - "Palette"
Cohesion: 0.11
Nodes (10): matchSystemBars(), Palette, RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING (+2 more)

### Community 49 - "ThemeArt.swift"
Cohesion: 0.12
Nodes (26): FantasyBars, FantasyBattery, FantasyMug, .body, FantasyTile, NotePaper, .art, .body (+18 more)

### Community 50 - "DictateTab"
Cohesion: 0.14
Nodes (8): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount, Tip, .body

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.09
Nodes (12): MenuItem, MenuReader, .query, TopMenu, MenuRow, .body, MenusTab, .body (+4 more)

### Community 53 - "NotchModel"
Cohesion: 0.08
Nodes (19): NotchModel, .earWidth, Flash, charging, done, level, lowBattery, newMessage (+11 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "steps"
Cohesion: 0.07
Nodes (26): runs-on, steps, env, BUILD, GH_REPO, GH_TOKEN, RUN_ID, jobs (+18 more)

### Community 56 - "DateBlock"
Cohesion: 0.13
Nodes (13): DateBlock, .body, .plain, FantasyDate, .body, ChristmasDate, .body, ChristmasNote (+5 more)

### Community 57 - "NotchPanel"
Cohesion: 0.06
Nodes (9): HomeTab, .body, NotchGeometry, .summary, FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain (+1 more)

### Community 60 - "DockModel"
Cohesion: 0.17
Nodes (4): DockModel, Item, .trashURL, .body

### Community 61 - ".shootNotch"
Cohesion: 0.14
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

### Community 67 - "SettingsScreen"
Cohesion: 0.09
Nodes (5): SettingsActivity, Listener, Page, SettingsScreen, TestActions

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
Cohesion: 0.19
Nodes (9): Shape, attached, .detail, floating, .id, .title, Blossom, StarShape (+1 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "Leftovers"
Cohesion: 0.24
Nodes (3): Leftovers, Item, Scan

### Community 74 - "ClipboardHistory"
Cohesion: 0.15
Nodes (6): ClipboardHistory, Clip, ClipboardCard, .body, ClipRow, .body

### Community 75 - "DockHider"
Cohesion: 0.11
Nodes (5): DockHider, .isHidden, .snapshotURL, Log, os

### Community 76 - "sys"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 77 - "WidgetKind"
Cohesion: 0.08
Nodes (24): .dockUnits, .available, WidgetKind, battery, .blurb, calendar, capture, dictation (+16 more)

### Community 78 - "GlowView"
Cohesion: 0.12
Nodes (11): BreathingGlow, GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion (+3 more)

### Community 79 - "DockMiniParts.swift"
Cohesion: 0.09
Nodes (23): BatteryGlyph, .body, .plain, CoffeeCup, .body, .plain, CupShape, DockLook (+15 more)

### Community 80 - "FocusRounds"
Cohesion: 0.21
Nodes (4): .body, FocusDND, FocusRounds, .inSession

### Community 81 - "TextTask"
Cohesion: 0.06
Nodes (16): Download, TextModel, Failed, RewriteCheck, TextTask, CASUAL, CLEANUP, FORMAL (+8 more)

### Community 82 - "json"
Cohesion: 0.12
Nodes (19): rows(), app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations() (+11 more)

### Community 83 - "numpy"
Cohesion: 0.23
Nodes (9): col(), down(), fbm(), fbm1d(), lerp(), ridge_mask(), smooth(), tower() (+1 more)

### Community 84 - "with"
Cohesion: 0.14
Nodes (20): steps, RESUME, continue-on-error, env, if, name, run, timeout-minutes (+12 more)

### Community 85 - "inputs"
Cohesion: 0.09
Nodes (22): default, description, required, default, description, required, extra_run, extra_run2 (+14 more)

### Community 87 - "rewrite-train.yml"
Cohesion: 0.12
Nodes (16): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, jobs, train (+8 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "steps"
Cohesion: 0.08
Nodes (25): concurrency, cancel-in-progress, group, GH_REPO, GH_TOKEN, jobs, shots, name (+17 more)

### Community 90 - "Dictator"
Cohesion: 0.17
Nodes (4): Dictator, PillPanel, .canBecomeKey, .canBecomeMain

### Community 92 - "AmbientLayerView"
Cohesion: 0.13
Nodes (8): AmbientLayerView, .isFlipped, .picture, .seen, .spots, .steady, .body, AmbientView

### Community 93 - "ControlCard"
Cohesion: 0.20
Nodes (14): ControlCard, ControlsPanel, .bluetooth, .power, .sound, .wifi, .wifiIcon, DeviceRow (+6 more)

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
Cohesion: 0.09
Nodes (21): ClosedPreview, .body, .rightEar, EarView, .body, MusicBars, BarsView, .intrinsicContentSize (+13 more)

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "CaseIterable"
Cohesion: 0.08
Nodes (24): SettingsPage, closed, dictation, dock, extras, general, home, menuBar (+16 more)

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - "UpdateRow"
Cohesion: 0.14
Nodes (3): UpdateRow, .detail, .title

### Community 106 - ".body"
Cohesion: 0.17
Nodes (7): ApplicationServices, AppWindows, Window, DiscordControl, DockBadges, .openDiscord, .body

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - ".body"
Cohesion: 0.24
Nodes (7): FocusExtrasRows, HomeSizeSection, .body, NoteVaultSection, .body, WidgetOptions, .body

### Community 111 - "AppSettings"
Cohesion: 0.07
Nodes (26): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+18 more)

### Community 112 - "SwiftUI"
Cohesion: 0.08
Nodes (20): AVFoundation, Layers, LevelEar, .body, MainView, .body, SidebarFooter, .body (+12 more)

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 116 - "ToolsTab.swift"
Cohesion: 0.22
Nodes (4): CameraPreview, CameraView, MirrorCard, .body

### Community 117 - "ArtInk"
Cohesion: 0.08
Nodes (31): .shown, ArtInk, .goldBand, .body, .body, .body, .body, .body (+23 more)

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

### Community 131 - ".body"
Cohesion: 0.17
Nodes (15): .body, .body, FantasyTrim, .body, GoldDiamond, .body, PixelBands, .body (+7 more)

### Community 132 - "NookNotes"
Cohesion: 0.10
Nodes (21): .body, NookNotes, .note, .openCount, Saved, Todo, NoteMirror, .lastWrite (+13 more)

### Community 135 - "WidgetSettings"
Cohesion: 0.22
Nodes (12): WidgetSettings, .calendarDots, .capture, CaptureTarget, appleNotes, .id, obsidian, .title (+4 more)

### Community 137 - "HistoryTools.kt"
Cohesion: 0.21
Nodes (3): HistoryTools, Item, Stats

### Community 138 - "FeatureSettings"
Cohesion: 0.09
Nodes (17): FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder, .focusRounds (+9 more)

### Community 139 - "strict_guard.py"
Cohesion: 0.17
Nodes (11): align(), all_filler(), apply(), check(), false_start(), paused(), restore(), span_ok() (+3 more)

### Community 140 - "AmbientSpot"
Cohesion: 0.20
Nodes (11): AmbientOverlay, AmbientSpot, View, AmbientSlot, battery, cup, note, panel (+3 more)

### Community 141 - "SettingsTab"
Cohesion: 0.09
Nodes (10): Permissions, .micStatus, TimeLeft, LevelBar, .body, SettingsTab, .body, .textModelStatus (+2 more)

### Community 142 - "Accent"
Cohesion: 0.07
Nodes (28): Accent, blue, .color, custom, graphite, green, .id, orange (+20 more)

### Community 143 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 144 - "DropSend"
Cohesion: 0.12
Nodes (10): DropSend, Way, airDrop, .icon, .id, mail, messages, .service (+2 more)

### Community 145 - "EdgeStrip"
Cohesion: 0.10
Nodes (7): DockMenuItem, DockPanel, .canBecomeKey, .canBecomeMain, EdgeStrip, .canBecomeKey, StripView

### Community 146 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 147 - "Audio.swift"
Cohesion: 0.18
Nodes (6): AudioToolbox, CoreAudio, CoreWLAN, MicWatcher, Wav, VolumeTest

### Community 148 - "NotchActions"
Cohesion: 0.11
Nodes (12): DictationWidget, .body, .last, .status, NotchActions, TrayWidget, BatteryWidget, MusicWidget (+4 more)

### Community 149 - ".turnOn"
Cohesion: 0.24
Nodes (3): BatteryState, .detail, .symbol

### Community 150 - ".deliver"
Cohesion: 0.12
Nodes (6): NookField, FocusLogWidget, .body, .list, .question, .body

### Community 151 - "WorldClockWidget"
Cohesion: 0.31
Nodes (3): WorldClockWidget, .addMenu, .body

### Community 153 - "baselines"
Cohesion: 0.17
Nodes (13): name, runs-on, strategy, timeout-minutes, baselines, model, shard, name (+5 more)

### Community 154 - "Updater"
Cohesion: 0.26
Nodes (5): .body, Updater, .automatic, Build, .currentBuild

### Community 155 - ".sync"
Cohesion: 0.27
Nodes (3): Features, ScreenshotShelf, .folder

### Community 157 - "japan_wallpaper.py"
Cohesion: 0.11
Nodes (17): add(), col(), fbm(), glow(), hill(), keep(), lerp(), limb() (+9 more)

### Community 159 - "DiscordKeys"
Cohesion: 0.14
Nodes (8): DiscordKeys, .appURL, .running, DiscordTest, DiscordWidget, .body, .count, DockBadge

### Community 161 - "Equatable"
Cohesion: 0.29
Nodes (3): Snippets, Entry, SnippetsTests

### Community 162 - "FlowLayout"
Cohesion: 0.09
Nodes (9): AdaptiveLabelStyle, DS, FlowLayout, Row, HangingQuote, .body, HoverGrow, View (+1 more)

### Community 163 - ".applicationDidFinishLaunching"
Cohesion: 0.10
Nodes (3): AppDelegate, LoginItem, .isOn

### Community 165 - "NowPlaying"
Cohesion: 0.15
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 166 - "Task"
Cohesion: 0.14
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 167 - "WidgetSize"
Cohesion: 0.15
Nodes (10): CoreGraphics, WidgetSize, .factor, .id, large, .letter, medium, .next (+2 more)

### Community 168 - "AppKit"
Cohesion: 0.08
Nodes (10): AppKit, Combine, EventKit, ImageIO, Relaunch, KeyView, cover(), MediaPlayer (+2 more)

### Community 169 - "publish-text-model.yml"
Cohesion: 0.15
Nodes (11): env, BLEND_FILE, BLEND_RUN, TAG, TRAIN_RUN, name, on, permissions (+3 more)

### Community 170 - "NotchView.swift"
Cohesion: 0.13
Nodes (13): CoverArt, .body, EarWidthKey, MeasuredWidthKey, NotchChips, .body, NotchRoot, .flare (+5 more)

### Community 172 - "WidgetBoardView"
Cohesion: 0.23
Nodes (8): EditStrip, .body, TileDrop, WidgetBoardView, .addButton, .body, .emptyBoard, WidgetTile

### Community 173 - ".render"
Cohesion: 0.22
Nodes (5): History, Entry, HistoryActivity, dp(), rounded()

### Community 174 - ".art"
Cohesion: 0.25
Nodes (8): .art, ArtDiamond, .body, .body, FantasyRing, .body, PixelRing, .body

### Community 175 - "RealWordCheck"
Cohesion: 0.11
Nodes (10): CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL, EMPTY, RealWordCheck (+2 more)

### Community 176 - "DockSettings"
Cohesion: 0.12
Nodes (13): DockSettings, .discordVoice, .effectiveOpacity, .effectiveStyle, .enabled, .glassOpacity, .glow, .hideSystemDock (+5 more)

### Community 178 - "steps"
Cohesion: 0.12
Nodes (17): GH_TOKEN, jobs, publish, runs-on, steps, timeout-minutes, env, if (+9 more)

### Community 179 - "Kind"
Cohesion: 0.22
Nodes (9): Kind, dash, join, mark, newline, open, paragraph, paren (+1 more)

### Community 181 - "ThemeArtSeasons.swift"
Cohesion: 0.11
Nodes (21): BambooBattery, .body, BannerBars, .body, BowlShape, BrushRing, .body, CandyCaneBattery (+13 more)

### Community 183 - "XCTestCase"
Cohesion: 0.16
Nodes (6): .line, DictationFormatterTests, Case, ParseError, RealWordCheckTests, FormatterNamesTests

### Community 184 - "Kind"
Cohesion: 0.22
Nodes (9): Kind, DASH, JOIN, MARK, NEWLINE, OPEN, PARAGRAPH, PAREN (+1 more)

### Community 185 - "Track"
Cohesion: 0.33
Nodes (3): .body, Track, trackTime()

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
Nodes (10): BluetoothGlyph, .body, ClockText, .body, StatusButtonStyle, .body, SystemStatus, .macOSMajor (+2 more)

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
Cohesion: 0.06
Nodes (24): AppKitGlass, BottomRounded, FrostedBlur, .body, GlassFill, .body, .edgeLight, .k (+16 more)

### Community 199 - "pixel_font.py"
Cohesion: 0.38
Nodes (3): build(), draw(), rows()

### Community 201 - "Command"
Cohesion: 0.25
Nodes (6): Command, next, pause, play, previous, toggle

### Community 202 - ".send"
Cohesion: 0.16
Nodes (4): Found, .urls, Helper, .body

### Community 203 - "Foundation"
Cohesion: 0.10
Nodes (6): CryptoKit, Foundation, Demo, UpdateCheck, LiveText, LiveTextTests

### Community 204 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 205 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 206 - "FocusLog"
Cohesion: 0.32
Nodes (5): FocusLog, Entry, .folder, .today, .todayMinutes

### Community 207 - "MusicSides"
Cohesion: 0.29
Nodes (7): MusicSides, brief, .detail, .id, share, takeOver, .title

### Community 211 - "DropTarget"
Cohesion: 0.13
Nodes (18): .body, ClipboardOrSend, .body, DropTarget, .done, .hint, .lit, DropTargets (+10 more)

### Community 212 - "Tab"
Cohesion: 0.18
Nodes (10): Tab, dictation, home, .icon, .id, menus, settings, .size (+2 more)

### Community 213 - "inputs"
Cohesion: 0.14
Nodes (14): description, required, description, required, blend_file, blend_run, tag, train_run (+6 more)

### Community 214 - "BrightnessKeys"
Cohesion: 0.17
Nodes (3): BrightnessKeys, Screen, .builtIn

### Community 215 - "State"
Cohesion: 0.29
Nodes (7): State, available, checking, failed, idle, installing, upToDate

### Community 218 - "UpdateError"
Cohesion: 0.29
Nodes (7): UpdateError, badReply, .errorDescription, notOurs, readOnly, signature, unzip

### Community 220 - "WidgetHost"
Cohesion: 0.43
Nodes (4): WidgetHost, dock, .gap, notch

### Community 221 - "teacher"
Cohesion: 0.40
Nodes (5): teacher, if, name, runs-on, timeout-minutes

### Community 222 - "Preferred"
Cohesion: 0.33
Nodes (5): Preferred, .id, spotify, system, .title

### Community 223 - "PressGrow"
Cohesion: 0.40
Nodes (3): .body, .body, PressGrow

### Community 226 - "FocusLength"
Cohesion: 0.12
Nodes (15): Page, dictate, history, .icon, .id, settings, snippets, words (+7 more)

### Community 227 - "NookTimer"
Cohesion: 0.12
Nodes (12): NookTimer, .isActive, .isRunning, Kind, focus, .icon, rest, timer (+4 more)

### Community 228 - "StatusStrip"
Cohesion: 0.33
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 231 - "make_vault.py"
Cohesion: 0.43
Nodes (3): area(), main(), note_names()

### Community 234 - "Pane"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

### Community 236 - "NookTheme"
Cohesion: 0.09
Nodes (21): CoreText, NookTheme, christmas, cyberpunk, .detail, fantasy, .id, japan (+13 more)

### Community 237 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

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
- **689 isolated node(s):** `NORMAL`, `LIVE`, `WARN`, `GOOD`, `PHONE` (+684 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1619 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **54 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `NotchSettings` connect `NotchSettings` to `NookNotes`, `SongFinder`, `Accent`, `NextMeeting`, `OpenDelay`, `NotchActions`, `CardLabel`, `.deliver`, `PillModel`, `Identifiable`, `Motion`, `NotchView.swift`, `FileTray`, `DockSettings`, `NotchModel`, `NotchPanel`, `.shootNotch`, `StatusItems.swift`, `.send`, `ClipboardHistory`, `GlowStrength`, `GlowView`, `MusicSides`, `DropTarget`, `ControlCard`, `FocusLength`, `BarsView`, `CaseIterable`, `StatusStrip`, `NookTimer`, `ObservableObject`, `NookTheme`, `.body`, `Ear`, `ToolsTab.swift`?**
  _High betweenness centrality (0.089) - this node is a cross-community bridge._
- **Are the 8 inferred relationships involving `NotchSettings` (e.g. with `.body` and `.body`) actually correct?**
  _`NotchSettings` has 8 INFERRED edges - model-reasoned connections that need verification._
- **What connects `NORMAL`, `LIVE`, `WARN` to the rest of the system?**
  _689 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.fix` be split into smaller, more focused modules?**
  _Cohesion score 0.06818181818181818 - nodes in this community are weakly interconnected._
- **Why does `Dictator` connect `Dictator` to `Hotkey`, `.applicationDidFinishLaunching`, `NookNotes`, `CaptureWidget`, `ObservableObject`, `DockWidgetPopup`, `Phase`, `SwiftUI`, `DictateTab`, `NotchActions`, `.deliver`, `NotchPanel`, `ModelStore`, `.desktop`, `.shootNotch`, `Recorder`?**
  _High betweenness centrality (0.078) - this node is a cross-community bridge._
- **Should `MessagesReader` be split into smaller, more focused modules?**
  _Cohesion score 0.0915915915915916 - nodes in this community are weakly interconnected._
- **Why does `AppKit` connect `AppKit` to `NookCommand`, `MessagesReader`, `NookNotes`, `DockView`, `AmbientEffect`, `Mover`, `SongFinder`, `AmbientSpot`, `EdgeStrip`, `NookDriver.swift`, `Audio.swift`, `NotchActions`, `CardLabel`, `.deliver`, `NotchSettings`, `DockWidgetTile`, `DiscordKeys`, `Hotkey`, `FlowLayout`, `View`, `PillModel`, `WidgetSize`, `NotchView.swift`, `WidgetBoardView`, `DockSettings`, `DockOptions`, `MenuReader`, `NotchShape`, `NotchPanel`, `.desktop`, `.shootNotch`, `SpotifyReader`, `StatusItems.swift`, `.load`, `CaptureWidget`, `GlassFill`, `Leftovers`, `DockHider`, `Foundation`, `DockMiniParts.swift`, `FocusRounds`, `DropTarget`, `.offerToQuit`, `Haptics`, `.body`, `NookTheme`, `.run`, `AppSettings`, `ToolsTab.swift`?**
  _High betweenness centrality (0.071) - this node is a cross-community bridge._