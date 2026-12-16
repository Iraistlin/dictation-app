# Graph Report - dictation-app  (2026-12-16)

## Corpus Check
- 183 files · ~150,272 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 3754 nodes · 7561 edges · 224 communities (165 shown, 59 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 572 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `71086d27`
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
- MainActivity.kt
- Ui.kt
- Dictation
- How Zach actually dictates
- What the Mac version can reuse
- MainActivity
- Equatable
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
- NookTimer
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
- StatusItems.swift
- DockModel
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- OpenDelay
- DockView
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
- os
- ModelHost
- GlowView
- Download.kt
- EdgeStrip
- NextMeeting
- like_eval.py
- Command
- with
- inputs
- AppKit
- rewrite-train.yml
- gen_rewrites.py
- json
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
- SettingsPage
- on
- BarsView
- .swiftlint.yml
- env
- FocusLogWidget
- View
- env
- SettingsTab
- .isRequest
- DictationWidget
- AppSettings
- test_helper.py
- Ear
- CameraView
- DictationScreen
- ControlCard
- Mics
- Kind
- WeatherReader
- WidgetSettings
- NookCommand
- Updater
- NookNotes
- .handle
- HelperFrame
- .entries
- DockHider
- WidgetHost
- FeatureSettings
- Palette
- .sync
- .body
- Accent
- .run
- Mic
- StripView
- GlassFill
- ClosedNotch
- ObservableObject
- NotchTabs.swift
- OtherCopies
- BrightnessKeys
- .refresh
- GlowStrength
- TextTask
- .deliver
- CaseIterable
- .unload
- CalendarWidget
- HotkeyChoice
- Snippets
- CGFloat
- DiscordWidget
- MenusTab
- NowPlaying
- DockIcons
- WidgetSize
- DockOptions
- publish-text-model.yml
- tag
- DownloadWatcher
- WidgetBoardView
- env
- NotchMask
- EngineError
- Status
- Foundation
- CaseIterable
- CleanupGuardTests
- write
- DictationFormatterTests
- AirPodsWatcher
- Pane
- Catcher
- Track
- PageHeader
- ClipboardCard
- done
- Preferred
- publish-look
- build-llm.sh
- Page
- NotchGeometry
- Holder
- Phase
- Flash
- Piece
- .fix
- with
- RecorderError
- Motion
- SetupCard
- DockOptions
- Kind
- Screen
- .tail
- Download.kt
- DockIcon
- FocusLength
- ObservableObject
- DockIcon
- StatusStrip
- TextWatcher
- DockNameTag
- LevelEar
- HapticStrength
- Style
- Phase
- Haptics
- Access
- .now

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 65 edges
2. `NotchModel` - 58 edges
3. `WidgetKind` - 57 edges
4. `Dictator` - 43 edges
5. `LLM` - 40 edges
6. `NowPlaying` - 39 edges
7. `ModelStore` - 38 edges
8. `DictationScreen` - 38 edges
9. `MainActivity` - 38 edges
10. `MenuReader` - 35 edges

## Surprising Connections (you probably didn't know these)
- `Layers` --references--> `DictateTab`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/DictateTab.swift
- `Notes for Copilot` --references--> `Dictator`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Dictator.swift
- `Adding things` --references--> `Task`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/LLM.swift
- `Adding things` --references--> `ModelStore`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/ModelStore.swift
- `Layers` --references--> `SettingsTab`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/SettingsTab.swift

## Import Cycles
- None detected.

## Communities (224 total, 59 thin omitted)

### Community 0 - "String"
Cohesion: 0.18
Nodes (7): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry

### Community 1 - "WidgetKind"
Cohesion: 0.08
Nodes (24): WidgetBoard, .available, WidgetKind, battery, .blurb, calendar, capture, dictation (+16 more)

### Community 2 - "MessagesReader"
Cohesion: 0.08
Nodes (14): MessagesReader, Access, granted, needed, unknown, .folder, Message, MessagesWidget (+6 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "TextModel"
Cohesion: 0.12
Nodes (16): DockOutline, DockView, .attached, .body, .divider, .flare, .glass, .side (+8 more)

### Community 6 - "SystemControls"
Cohesion: 0.15
Nodes (6): .sound, SystemControls, .canSetBluetooth, Device, .id, Output

### Community 8 - "Ui.kt"
Cohesion: 0.11
Nodes (13): ButtonKind, FILLED, OUTLINED, TEXT, TONAL, face(), iconButton(), label() (+5 more)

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
Cohesion: 0.14
Nodes (4): Engine, Result, MainActivity, Listener

### Community 16 - "Equatable"
Cohesion: 0.19
Nodes (6): DictationFormatter, Command, Config, Token, .key, Word

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (40): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+32 more)

### Community 18 - "LLM"
Cohesion: 0.06
Nodes (28): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, LLMError, .errorDescription (+20 more)

### Community 19 - "ModelClient"
Cohesion: 0.16
Nodes (7): ModelClient, ClientError, .errorDescription, failed, stopped, .isRunning, .lastProcess

### Community 20 - "Test"
Cohesion: 0.05
Nodes (17): CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL, EMPTY, CommonWords (+9 more)

### Community 21 - "CardLabel"
Cohesion: 0.08
Nodes (25): .body, BatteryCard, .body, CardLabel, .body, ControlButton, .body, HomeTab (+17 more)

### Community 22 - "NotchSettings"
Cohesion: 0.05
Nodes (29): MenuBarHider, .isHidden, NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch (+21 more)

### Community 23 - "steps"
Cohesion: 0.23
Nodes (16): steps, steps, steps, steps, continue-on-error, id, if, name (+8 more)

### Community 24 - "Engine"
Cohesion: 0.09
Nodes (13): Engine, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed (+5 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (14): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+6 more)

### Community 27 - "Tab"
Cohesion: 0.18
Nodes (9): DockGlance, DockWidgetPopup, DockWidgetTile, .body, .hoverID, .open, PopupPanel, .canBecomeKey (+1 more)

### Community 29 - ".body"
Cohesion: 0.12
Nodes (9): NoteMirror, .lastWrite, .url, HomeSizeSection, .body, NoteVaultSection, .body, WidgetListSection (+1 more)

### Community 30 - "Recorder"
Cohesion: 0.13
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "String"
Cohesion: 0.22
Nodes (7): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 32 - "HistoryEntry"
Cohesion: 0.05
Nodes (19): History, .url, HistoryEntry, .item, HistoryRow, .body, .meta, .split (+11 more)

### Community 33 - "Recorder.kt"
Cohesion: 0.10
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "PillModel"
Cohesion: 0.11
Nodes (17): .body, .keySymbol, .leftEar, .peek, KeyCap, .body, PillView, .accent (+9 more)

### Community 35 - "NookTimer"
Cohesion: 0.14
Nodes (10): NookTimer, .isActive, .isRunning, Kind, focus, .icon, rest, timer (+2 more)

### Community 36 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 37 - "Inserter"
Cohesion: 0.16
Nodes (7): Notes for Copilot, Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "Task"
Cohesion: 0.14
Nodes (10): DockController, .bottomGap, .screen, State, .menuOpen, DockPanel, .canBecomeKey, .canBecomeMain (+2 more)

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "ModelHost"
Cohesion: 0.17
Nodes (5): HostedModel, Entry, FakeModel, .isLoadedNow, ModelHostTests

### Community 45 - "DictationText"
Cohesion: 0.14
Nodes (7): AVFoundation, DictationText, Layers, .body, SnippetsTab, WordsTab, XCTest

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "StatusItems.swift"
Cohesion: 0.16
Nodes (8): AppKit, ApplicationServices, Combine, EventKit, ImageIO, ServiceManagement, SwiftUI, UniformTypeIdentifiers

### Community 49 - "DockModel"
Cohesion: 0.20
Nodes (3): MusicBars, BarsView, .intrinsicContentSize

### Community 50 - "DictateTab"
Cohesion: 0.16
Nodes (8): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount, Tip, .body

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.13
Nodes (5): MenuItem, MenuReader, .query, TopMenu, .body

### Community 53 - "NotchModel"
Cohesion: 0.08
Nodes (19): NotchModel, .earWidth, .sharesMusic, .showsEars, .showsMusic, .showsPeek, .showsTimer, Tab (+11 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 56 - "DockView"
Cohesion: 0.11
Nodes (13): DockSettings, .discordVoice, .effectiveOpacity, .effectiveStyle, .enabled, .glassOpacity, .glow, .hideSystemDock (+5 more)

### Community 57 - "NotchPanel"
Cohesion: 0.09
Nodes (5): FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain, .screenFrame

### Community 60 - "CameraView"
Cohesion: 0.17
Nodes (4): DockModel, Item, .openDiscord, .trashURL

### Community 61 - ".shootNotch"
Cohesion: 0.20
Nodes (6): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens

### Community 62 - "publish"
Cohesion: 0.25
Nodes (8): publish, permissions, contents, if, permissions, needs, permissions, runs-on

### Community 65 - "on"
Cohesion: 0.17
Nodes (12): runner, on, pull_request, push, workflow_dispatch, paths, branches, paths (+4 more)

### Community 66 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 67 - "SettingsActivity"
Cohesion: 0.13
Nodes (3): SettingsActivity, Listener, TestActions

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
Cohesion: 0.19
Nodes (10): CoverArt, .body, EarWidthKey, MeasuredWidthKey, NotchChips, NotchStyle, OpenNotch, .body (+2 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "AppDelegate"
Cohesion: 0.05
Nodes (10): AppDelegate, LoginItem, .isOn, MicWatcher, Leftovers, Item, Scan, Mover (+2 more)

### Community 74 - "ClipboardHistory"
Cohesion: 0.14
Nodes (4): ClipboardHistory, Clip, NookData, .folder

### Community 76 - "os"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

### Community 77 - "ModelHost"
Cohesion: 0.12
Nodes (11): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value (+3 more)

### Community 78 - "GlowView"
Cohesion: 0.15
Nodes (11): BreathingGlow, GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion (+3 more)

### Community 80 - "EdgeStrip"
Cohesion: 0.12
Nodes (9): .body, FocusDND, FocusLog, Entry, .folder, .today, .todayMinutes, FocusRounds (+1 more)

### Community 81 - "NextMeeting"
Cohesion: 0.13
Nodes (3): .content, NextMeeting, Meeting

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "Command"
Cohesion: 0.25
Nodes (6): Command, next, pause, play, previous, toggle

### Community 84 - "with"
Cohesion: 0.14
Nodes (20): steps, RESUME, continue-on-error, env, if, name, run, timeout-minutes (+12 more)

### Community 85 - "inputs"
Cohesion: 0.11
Nodes (18): default, description, required, default, description, required, extra_run, extra_run2 (+10 more)

### Community 86 - "AppKit"
Cohesion: 0.13
Nodes (15): AudioToolbox, CoreAudio, CoreWLAN, .body, .body, BatteryBadge, .body, BluetoothGlyph (+7 more)

### Community 87 - "rewrite-train.yml"
Cohesion: 0.12
Nodes (15): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, jobs, name (+7 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "json"
Cohesion: 0.26
Nodes (8): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request()

### Community 90 - "Dictator"
Cohesion: 0.16
Nodes (4): Dictator, PillPanel, .canBecomeKey, .canBecomeMain

### Community 91 - "FolderWatch"
Cohesion: 0.13
Nodes (4): FolderWatch, ScreenshotShelf, .folder, XAttr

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
Cohesion: 0.17
Nodes (12): SettingsPage, closed, dictation, dock, extras, general, home, menuBar (+4 more)

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 102 - "BarsView"
Cohesion: 0.12
Nodes (18): name, runs-on, strategy, timeout-minutes, baselines, teacher, model, shard (+10 more)

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 106 - "View"
Cohesion: 0.24
Nodes (5): FileTray, Item, .body, FileTile, .body

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "SettingsTab"
Cohesion: 0.16
Nodes (7): TimeLeft, LevelBar, .body, SettingsTab, .body, .textModelStatus, .modelDetail

### Community 110 - "DictationWidget"
Cohesion: 0.15
Nodes (9): NoteWindow, DictationWidget, .body, .last, .status, NotchActions, NotchSettings, TrayWidget (+1 more)

### Community 111 - "AppSettings"
Cohesion: 0.11
Nodes (17): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+9 more)

### Community 112 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 116 - "CameraView"
Cohesion: 0.22
Nodes (4): CameraPreview, CameraView, MirrorCard, .body

### Community 117 - "DictationScreen"
Cohesion: 0.09
Nodes (7): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN

### Community 120 - "ControlCard"
Cohesion: 0.22
Nodes (13): BatteryGlance, .body, .body, DockWidgetList, .body, .ordered, IconGlance, .body (+5 more)

### Community 122 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 125 - "Kind"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "WeatherReader"
Cohesion: 0.18
Nodes (6): WeatherReader, .fahrenheit, Report, WeatherWidget, .body, .pickPlace

### Community 127 - "WidgetSettings"
Cohesion: 0.17
Nodes (15): .body, WidgetSettings, .calendarDots, .capture, CaptureTarget, appleNotes, .id, obsidian (+7 more)

### Community 130 - "NookCommand"
Cohesion: 0.17
Nodes (9): Apps, NookCommand, focus, music, .notice, open, stopTimer, timer (+1 more)

### Community 131 - "Updater"
Cohesion: 0.07
Nodes (22): .body, .detail, .body, Updater, .automatic, Build, .currentBuild, State (+14 more)

### Community 132 - "NookNotes"
Cohesion: 0.13
Nodes (17): NookNotes, .note, .openCount, Saved, Todo, NoteCard, .body, NoteEditor (+9 more)

### Community 136 - "DockHider"
Cohesion: 0.20
Nodes (9): ClipboardCard, .body, ClipRow, .body, FilesCard, .dropHint, TrayTab, .body (+1 more)

### Community 137 - "WidgetHost"
Cohesion: 0.16
Nodes (8): CoreGraphics, DockWidgetPanel, .body, WidgetHost, dock, .gap, notch, WidgetView

### Community 138 - "FeatureSettings"
Cohesion: 0.10
Nodes (15): FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder, .focusRounds (+7 more)

### Community 139 - "Palette"
Cohesion: 0.13
Nodes (9): Palette, RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING (+1 more)

### Community 140 - ".sync"
Cohesion: 0.17
Nodes (9): Status, loading, noAccess, noMenus, ready, Snippets, Entry, SnippetsTests (+1 more)

### Community 141 - ".body"
Cohesion: 0.20
Nodes (3): Permissions, .micStatus, .body

### Community 142 - "Accent"
Cohesion: 0.09
Nodes (22): Accent, blue, .color, custom, graphite, green, .id, orange (+14 more)

### Community 143 - ".run"
Cohesion: 0.10
Nodes (11): Phase, idle, .isRecording, recording, working, .stats, SpeechClient, .isLoaded (+3 more)

### Community 146 - "GlassFill"
Cohesion: 0.13
Nodes (15): AppKitGlass, BottomRounded, FrostedBlur, .body, GlassFill, .body, .edgeLight, .k (+7 more)

### Community 148 - "ClosedNotch"
Cohesion: 0.14
Nodes (14): .body, ClosedNotch, .musicEars, .musicShared, .rightEar, .timerEars, EarView, .shown (+6 more)

### Community 149 - "ObservableObject"
Cohesion: 0.14
Nodes (6): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol, Demo

### Community 150 - "NotchTabs.swift"
Cohesion: 0.10
Nodes (33): ExtrasOptions, .body, FocusExtrasRows, AccentSwatches, .body, ClosedOptions, .body, ClosedPreview (+25 more)

### Community 151 - "OtherCopies"
Cohesion: 0.31
Nodes (3): WorldClockWidget, .addMenu, .body

### Community 154 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 155 - "TextTask"
Cohesion: 0.10
Nodes (13): RewriteCheck, TextTask, CASUAL, CLEANUP, FORMAL, FRIENDLY, INSTRUCT, KEYPOINTS (+5 more)

### Community 156 - ".deliver"
Cohesion: 0.21
Nodes (3): NookField, .question, .body

### Community 157 - "CaseIterable"
Cohesion: 0.29
Nodes (7): DictationPlace, bottom, .detail, .id, notch, pointer, .title

### Community 159 - "CalendarWidget"
Cohesion: 0.25
Nodes (3): CalendarWidget, .body, .calendar

### Community 160 - "HotkeyChoice"
Cohesion: 0.10
Nodes (11): Hotkey, HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode, .label (+3 more)

### Community 161 - "Snippets"
Cohesion: 0.13
Nodes (12): divider(), FlowRow, hangQuote(), LevelMeter, Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched) (+4 more)

### Community 162 - "CGFloat"
Cohesion: 0.17
Nodes (3): DS, HoverGrow, .body

### Community 163 - "DiscordWidget"
Cohesion: 0.18
Nodes (7): DiscordKeys, .appURL, .running, DiscordWidget, .body, .count, DockBadge

### Community 164 - "MenusTab"
Cohesion: 0.22
Nodes (7): MenuRow, .body, MenusTab, .header, .itemList, .results, .searchField

### Community 165 - "NowPlaying"
Cohesion: 0.16
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 167 - "WidgetSize"
Cohesion: 0.18
Nodes (11): .widgetSizes, WidgetSize, .factor, .id, large, .letter, medium, .next (+3 more)

### Community 168 - "DockOptions"
Cohesion: 0.16
Nodes (14): ControlCard, ControlsPanel, .bluetooth, .body, .power, .wifi, .wifiIcon, DeviceRow (+6 more)

### Community 169 - "publish-text-model.yml"
Cohesion: 0.14
Nodes (12): env, TAG, TRAIN_RUN, jobs, publish, name, permissions, actions (+4 more)

### Community 170 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 172 - "WidgetBoardView"
Cohesion: 0.22
Nodes (9): EditStrip, .body, TileDrop, WidgetBoardView, .addButton, .body, .emptyBoard, WidgetTile (+1 more)

### Community 173 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 174 - "NotchMask"
Cohesion: 0.21
Nodes (4): NotchShape, .animatableData, NotchMask, .animatableData

### Community 175 - "EngineError"
Cohesion: 0.36
Nodes (3): DiscordVoiceTile, .body, .hoverText

### Community 176 - "Status"
Cohesion: 0.29
Nodes (7): FocusLength, .id, long, .rest, short, .title, .work

### Community 177 - "Foundation"
Cohesion: 0.10
Nodes (6): Foundation, HelperCheck, LLMCheck, UpdateCheck, LiveText, LiveTextTests

### Community 178 - "CaseIterable"
Cohesion: 0.08
Nodes (23): Shape, attached, .detail, floating, .id, .title, Show, always (+15 more)

### Community 180 - "write"
Cohesion: 0.29
Nodes (7): MusicSides, brief, .detail, .id, share, takeOver, .title

### Community 181 - "DictationFormatterTests"
Cohesion: 0.21
Nodes (6): FrameError, notAnObject, tooLarge, DictationFormatterTests, Case, ParseError

### Community 183 - "Pane"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

### Community 185 - "Track"
Cohesion: 0.31
Nodes (3): .body, Track, trackTime()

### Community 186 - "PageHeader"
Cohesion: 0.16
Nodes (9): PageHeader, .body, Panel, Token, .body, AdaptiveLabelStyle, View, .body (+1 more)

### Community 187 - "ClipboardCard"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 188 - "done"
Cohesion: 0.29
Nodes (4): done, Capture, CaptureWidget, .status

### Community 189 - "Preferred"
Cohesion: 0.33
Nodes (5): Preferred, .id, spotify, system, .title

### Community 190 - "publish-look"
Cohesion: 0.40
Nodes (5): train, if, needs, runs-on, timeout-minutes

### Community 192 - "Page"
Cohesion: 0.13
Nodes (14): MainView, .body, Page, dictate, history, .icon, .id, settings (+6 more)

### Community 195 - "Phase"
Cohesion: 0.21
Nodes (3): HistoryTools, Item, Stats

### Community 196 - "Flash"
Cohesion: 0.22
Nodes (7): Flash, charging, level, lowBattery, newMessage, notice, timerDone

### Community 197 - "Piece"
Cohesion: 0.25
Nodes (7): Piece, dash, join, lineBreak, mark, open, word

### Community 199 - "with"
Cohesion: 0.33
Nodes (6): Command, next, pause, play, previous, toggle

### Community 200 - "RecorderError"
Cohesion: 0.20
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 201 - "Motion"
Cohesion: 0.20
Nodes (10): Motion, bars, breathe, .detail, .glows, .id, off, pulse (+2 more)

### Community 202 - "SetupCard"
Cohesion: 0.24
Nodes (6): SetupCard, .allSet, .doneCount, .downloadFraction, StepRow, .body

### Community 204 - "Kind"
Cohesion: 0.22
Nodes (9): Kind, dash, join, mark, newline, open, paragraph, paren (+1 more)

### Community 207 - "Download.kt"
Cohesion: 0.50
Nodes (4): publish-look, if, needs, runs-on

### Community 213 - "StatusStrip"
Cohesion: 0.33
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 215 - "DockNameTag"
Cohesion: 0.33
Nodes (4): DockNameTag, .body, DockTrash, .body

### Community 217 - "HapticStrength"
Cohesion: 0.33
Nodes (6): HapticStrength, .id, light, medium, strong, .title

### Community 218 - "Style"
Cohesion: 0.33
Nodes (6): Style, black, .detail, glass, .id, .title

### Community 219 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, hidden, listening, message, working

### Community 221 - "Access"
Cohesion: 0.40
Nodes (4): Access, denied, granted, unknown

## Knowledge Gaps
- **598 isolated node(s):** `.recording`, `.wordCount`, `.notesShown`, `idle`, `recording` (+593 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1312 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **59 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `HotkeyChoice`, `Page`, `NookNotes`, `Inserter`, `AppDelegate`, `FocusLogWidget`, `DictationWidget`, `.run`, `DictateTab`, `ObservableObject`, `done`, `NotchPanel`, `ModelStore`, `Tab`, `.deliver`, `.shootNotch`, `Recorder`?**
  _High betweenness centrality (0.126) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.recording`, `.wordCount`, `.notesShown` to the rest of the system?**
  _598 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `WidgetKind` be split into smaller, more focused modules?**
  _Cohesion score 0.0773109243697479 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `Recorder.kt`, `.render`, `Inserter`, `MainActivity.kt`, `DictationScreen`, `Mics`, `TextModel`?**
  _High betweenness centrality (0.077) - this node is a cross-community bridge._
- **Should `MessagesReader` be split into smaller, more focused modules?**
  _Cohesion score 0.08414634146341464 - nodes in this community are weakly interconnected._
- **Why does `Notes for Copilot` connect `Inserter` to `HotkeyChoice`, `Dictator`, `MainActivity`?**
  _High betweenness centrality (0.073) - this node is a cross-community bridge._