# Graph Report - dictation-app  (2026-12-15)

## Corpus Check
- 169 files · ~134,836 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 3377 nodes · 6700 edges · 193 communities (154 shown, 39 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 493 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `65b6dfb5`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- String
- WidgetKind
- MessagesReader
- DictationFormatter
- steps
- .report
- SystemControls
- Ui.kt
- Dictation
- How Zach actually dictates
- What the Mac version can reuse
- MainActivity
- Equatable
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
- Tab
- ScreenshotTest.kt
- done
- Recorder
- String
- HistoryEntry
- Recorder.kt
- PillModel
- Mic
- NotchMotion
- Inserter
- Task
- View
- graph.yml
- mac.yml
- .missingNumbers
- dictllm.c
- ModelHost
- NookTimer
- rewrite-retry-eval.yml
- steps
- StatusItems.swift
- ClosedNotch
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- OpenDelay
- Motion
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
- Leftovers
- ClipboardHistory
- SettingsScreen.kt
- os
- LockedFlag
- GlowView
- BarsView
- write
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
- with
- MenusTab
- with
- build.yml
- jobs
- .body
- .render
- publish
- SettingsPage
- on
- Engine
- .swiftlint.yml
- env
- WidgetHeader
- View
- env
- SwiftUI
- .isRequest
- DictationWidget
- AppSettings
- test_helper.py
- Ear
- CalendarWidget
- DictationScreen
- ControlCard
- Mics
- Kind
- WeatherReader
- WidgetSettings
- NookCommand
- Updater
- NookNotes
- FocusLength
- Page
- .entries
- DiscordWidget
- House UI checklist
- FeatureSettings
- RecordButton
- Holder
- .body
- Accent
- Phase
- Haptics
- WidgetHeader
- GlassFill
- FileTray
- .shootNotch
- NotchTabs.swift
- OtherCopies
- BrightnessKeys
- StatusStrip
- GlowStrength
- TextTask
- API
- CaseIterable
- DictationFormatterTests
- DictationText
- Hotkey
- Snippets
- SettingsTab
- .move
- .set
- NowPlaying
- HapticStrength
- .sync
- SetupCard
- publish-text-model.yml
- tag
- DownloadWatcher
- WidgetBoardView
- env
- WidgetHost
- NotchGeometry
- Status
- WidgetBoard
- PillPanel
- CleanupGuardTests
- .load
- Tone
- AirPodsWatcher
- Pane
- RowButtonStyle
- Track
- VisualEffect
- RecorderError
- .now
- Preferred
- Command
- Snippets
- Style

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 65 edges
2. `NotchModel` - 58 edges
3. `WidgetKind` - 42 edges
4. `Dictator` - 40 edges
5. `DictationScreen` - 38 edges
6. `MainActivity` - 38 edges
7. `NowPlaying` - 38 edges
8. `ModelStore` - 38 edges
9. `LLM` - 36 edges
10. `MenuReader` - 35 edges

## Surprising Connections (you probably didn't know these)
- `Known gaps` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `One component system, every state` --references--> `Waveform`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Pill.swift
- `One component system, every state` --references--> `FlowRow`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `LevelMeter`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `One component system, every state` --references--> `LevelMeter`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (193 total, 39 thin omitted)

### Community 0 - "String"
Cohesion: 0.12
Nodes (8): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "WidgetKind"
Cohesion: 0.09
Nodes (22): WidgetKind, battery, .blurb, calendar, capture, dictation, discord, focusLog (+14 more)

### Community 2 - "MessagesReader"
Cohesion: 0.09
Nodes (13): MessagesReader, Access, granted, needed, unknown, .folder, Message, MessagesWidget (+5 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 6 - "SystemControls"
Cohesion: 0.13
Nodes (6): .body, SystemControls, .canSetBluetooth, Device, .id, Output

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
Cohesion: 0.11
Nodes (3): AppDelegate, LoginItem, .isOn

### Community 20 - "Test"
Cohesion: 0.05
Nodes (13): HistoryTools, Item, Stats, CommonWords, NameFixer, Piece, WordLearner, Suggestion (+5 more)

### Community 21 - "CardLabel"
Cohesion: 0.11
Nodes (18): BatteryCard, .body, CardLabel, .body, ControlButton, .body, MeetingCard, .body (+10 more)

### Community 22 - "NotchSettings"
Cohesion: 0.07
Nodes (26): NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch, .glassOpacity, .haptics (+18 more)

### Community 23 - "steps"
Cohesion: 0.23
Nodes (16): steps, steps, steps, steps, continue-on-error, id, if, name (+8 more)

### Community 24 - "Engine"
Cohesion: 0.10
Nodes (13): Engine, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed (+5 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (14): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+6 more)

### Community 27 - "Tab"
Cohesion: 0.17
Nodes (10): Tab, dictation, home, .icon, .id, menus, settings, .size (+2 more)

### Community 29 - "done"
Cohesion: 0.18
Nodes (7): done, Capture, CaptureWidget, .body, .status, NoteVaultSection, .body

### Community 30 - "Recorder"
Cohesion: 0.11
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "String"
Cohesion: 0.22
Nodes (7): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 32 - "HistoryEntry"
Cohesion: 0.05
Nodes (20): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+12 more)

### Community 33 - "Recorder.kt"
Cohesion: 0.10
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "PillModel"
Cohesion: 0.09
Nodes (23): .body, .keySymbol, .leftEar, .peek, KeyCap, .body, PillModel, Phase (+15 more)

### Community 36 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 37 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "Task"
Cohesion: 0.14
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 39 - "View"
Cohesion: 0.09
Nodes (13): One component system, every state, PageHeader, .body, Panel, Token, .body, AdaptiveLabelStyle, FlowLayout (+5 more)

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 41 - "mac.yml"
Cohesion: 0.18
Nodes (9): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, collect(), build-llm.sh script (+1 more)

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "ModelHost"
Cohesion: 0.12
Nodes (8): HostedModel, ModelHost, Entry, .oneAtATime, NSLock, FakeModel, .isLoadedNow, ModelHostTests

### Community 45 - "NookTimer"
Cohesion: 0.07
Nodes (18): FocusDND, FocusLog, Entry, .folder, .today, .todayMinutes, FocusRounds, .inSession (+10 more)

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.12
Nodes (14): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, name, on (+6 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "StatusItems.swift"
Cohesion: 0.13
Nodes (17): AudioToolbox, CoreAudio, CoreWLAN, MicWatcher, .body, .body, BatteryBadge, .body (+9 more)

### Community 49 - "ClosedNotch"
Cohesion: 0.22
Nodes (9): ClosedNotch, .musicEars, .musicShared, .rightEar, .timerEars, EarView, .shown, TimerText (+1 more)

### Community 50 - "DictateTab"
Cohesion: 0.16
Nodes (8): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount, Tip, .body

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.13
Nodes (5): MenuItem, MenuReader, .query, TopMenu, .searchField

### Community 53 - "NotchModel"
Cohesion: 0.07
Nodes (17): NotchModel, .earWidth, Flash, charging, level, lowBattery, newMessage, notice (+9 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 56 - "Motion"
Cohesion: 0.12
Nodes (12): MenuBarHider, .isHidden, Motion, bars, breathe, .detail, .glows, .id (+4 more)

### Community 57 - "NotchPanel"
Cohesion: 0.09
Nodes (6): HomeTab, .body, FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain

### Community 60 - "CameraView"
Cohesion: 0.22
Nodes (4): CameraPreview, CameraView, MirrorCard, .body

### Community 61 - ".shootNotch"
Cohesion: 0.22
Nodes (6): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens

### Community 62 - "publish"
Cohesion: 0.17
Nodes (12): publish, publish-look, permissions, contents, if, if, needs, permissions (+4 more)

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 67 - "SettingsActivity"
Cohesion: 0.15
Nodes (3): SettingsActivity, Listener, matchSystemBars()

### Community 68 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 69 - "env"
Cohesion: 0.33
Nodes (6): env, CRISPASR_SHA, LLAMA_TAG, LLM_REPO, MODEL_URL, MRA_SHA

### Community 70 - "look"
Cohesion: 0.25
Nodes (8): runs-on, timeout-minutes, jobs, build, look, needs, runs-on, timeout-minutes

### Community 71 - "NotchView.swift"
Cohesion: 0.14
Nodes (14): .body, CoverArt, .body, EarWidthKey, MeasuredWidthKey, NotchChips, NotchRoot, .flare (+6 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "Leftovers"
Cohesion: 0.15
Nodes (5): Leftovers, Item, Scan, Mover, .realBundleURL

### Community 74 - "ClipboardHistory"
Cohesion: 0.12
Nodes (9): ClipboardHistory, Clip, ClipboardCard, .body, ClipRow, .body, TrayTab, .body (+1 more)

### Community 75 - "SettingsScreen.kt"
Cohesion: 0.08
Nodes (3): Page, SettingsScreen, TestActions

### Community 76 - "os"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

### Community 77 - "LockedFlag"
Cohesion: 0.20
Nodes (8): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value

### Community 78 - "GlowView"
Cohesion: 0.16
Nodes (10): BreathingGlow, GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion (+2 more)

### Community 79 - "BarsView"
Cohesion: 0.20
Nodes (3): MusicBars, BarsView, .intrinsicContentSize

### Community 80 - "write"
Cohesion: 0.13
Nodes (15): jobs, judge, write, needs, runs-on, timeout-minutes, mode, flag (+7 more)

### Community 81 - "NextMeeting"
Cohesion: 0.11
Nodes (6): NextMeeting, Access, denied, granted, unknown, Meeting

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "Command"
Cohesion: 0.25
Nodes (6): Command, next, pause, play, previous, toggle

### Community 84 - "with"
Cohesion: 0.06
Nodes (44): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+36 more)

### Community 85 - "inputs"
Cohesion: 0.11
Nodes (18): default, description, required, default, description, required, extra_run, extra_run2 (+10 more)

### Community 86 - "AppKit"
Cohesion: 0.06
Nodes (13): AppKit, Combine, EventKit, Foundation, ImageIO, IOKit.ps, LLMCheck, Demo (+5 more)

### Community 87 - "rewrite-train.yml"
Cohesion: 0.13
Nodes (14): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, name, on (+6 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "json"
Cohesion: 0.26
Nodes (8): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request()

### Community 91 - "FolderWatch"
Cohesion: 0.14
Nodes (4): FolderWatch, ScreenshotShelf, .folder, XAttr

### Community 92 - "with"
Cohesion: 0.21
Nodes (12): steps, if, name, run, uses, with, key, merge-multiple (+4 more)

### Community 93 - "MenusTab"
Cohesion: 0.23
Nodes (7): MenuRow, .body, MenusTab, .body, .header, .itemList, .results

### Community 94 - "with"
Cohesion: 0.25
Nodes (8): with, distribution, gradle-version, if-no-files-found, java-version, key, name, path

### Community 95 - "build.yml"
Cohesion: 0.29
Nodes (5): concurrency, cancel-in-progress, group, name, build-android.sh script

### Community 96 - "jobs"
Cohesion: 0.29
Nodes (7): runs-on, timeout-minutes, jobs, build, text-helper, runs-on, timeout-minutes

### Community 97 - ".body"
Cohesion: 0.31
Nodes (4): NoteWindow, BatteryWidget, MusicWidget, .body

### Community 98 - ".render"
Cohesion: 0.29
Nodes (5): History, Entry, HistoryActivity, dp(), rounded()

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "SettingsPage"
Cohesion: 0.18
Nodes (11): SettingsPage, closed, dictation, extras, general, home, menuBar, notch (+3 more)

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 102 - "Engine"
Cohesion: 0.16
Nodes (3): Download, Engine, Result

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - "WidgetHeader"
Cohesion: 0.15
Nodes (7): FocusLogWidget, .body, .list, .question, .body, WidgetHeader, .body

### Community 106 - "View"
Cohesion: 0.11
Nodes (12): AVFoundation, Layers, MainView, .body, SidebarFooter, .body, .dot, .line (+4 more)

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "SwiftUI"
Cohesion: 0.11
Nodes (7): ExtrasOptions, .body, FocusExtrasRows, LevelEar, .body, SQLite3, SwiftUI

### Community 110 - "DictationWidget"
Cohesion: 0.18
Nodes (6): DictationWidget, .body, .last, .status, NotchActions, NotchSettings

### Community 111 - "AppSettings"
Cohesion: 0.07
Nodes (27): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+19 more)

### Community 112 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 116 - "CalendarWidget"
Cohesion: 0.27
Nodes (3): CalendarWidget, .body, .calendar

### Community 120 - "ControlCard"
Cohesion: 0.30
Nodes (11): ControlCard, ControlsPanel, .bluetooth, .power, .sound, .wifi, .wifiIcon, DeviceRow (+3 more)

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
Cohesion: 0.18
Nodes (9): Apps, NookCommand, focus, music, .notice, open, stopTimer, timer (+1 more)

### Community 131 - "Updater"
Cohesion: 0.06
Nodes (23): .body, .detail, .body, UpdateCheck, Updater, .automatic, Build, .currentBuild (+15 more)

### Community 132 - "NookNotes"
Cohesion: 0.13
Nodes (17): NookNotes, .note, .openCount, Saved, Todo, NoteCard, .body, NoteEditor (+9 more)

### Community 133 - "FocusLength"
Cohesion: 0.29
Nodes (7): FocusLength, .id, long, .rest, short, .title, .work

### Community 134 - "Page"
Cohesion: 0.25
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

### Community 136 - "DiscordWidget"
Cohesion: 0.20
Nodes (6): ApplicationServices, DiscordWidget, .appURL, .body, .count, DockBadge

### Community 137 - "House UI checklist"
Cohesion: 0.13
Nodes (11): FlowRow, hangQuote(), Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched), The rules, DS (+3 more)

### Community 138 - "FeatureSettings"
Cohesion: 0.12
Nodes (13): FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder, .focusRounds (+5 more)

### Community 139 - "RecordButton"
Cohesion: 0.10
Nodes (11): divider(), LevelMeter, Palette, RecordButton, Mode, DISABLED, IDLE, LISTENING (+3 more)

### Community 140 - "Holder"
Cohesion: 0.16
Nodes (5): AppKitGlass, PlacedGlass, .animatableData, Holder, .isFlipped

### Community 141 - ".body"
Cohesion: 0.16
Nodes (4): Permissions, .micStatus, .body, .body

### Community 142 - "Accent"
Cohesion: 0.12
Nodes (16): Accent, blue, .color, custom, graphite, green, .id, orange (+8 more)

### Community 143 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 145 - "WidgetHeader"
Cohesion: 0.36
Nodes (3): WorldClockWidget, .addMenu, .body

### Community 146 - "GlassFill"
Cohesion: 0.10
Nodes (17): NotchShape, .animatableData, BottomRounded, FrostedBlur, .body, GlassFill, .body, .edgeLight (+9 more)

### Community 148 - "FileTray"
Cohesion: 0.20
Nodes (9): FileTray, Item, FilesCard, .body, .dropHint, FileTile, .body, TrayWidget (+1 more)

### Community 149 - ".shootNotch"
Cohesion: 0.14
Nodes (4): BatteryMonitor, BatteryState, .detail, .symbol

### Community 150 - "NotchTabs.swift"
Cohesion: 0.13
Nodes (30): AccentSwatches, .body, ClosedOptions, .body, ClosedPreview, EarPicker, .body, GeneralOptions (+22 more)

### Community 152 - "BrightnessKeys"
Cohesion: 0.18
Nodes (3): BrightnessKeys, Screen, .builtIn

### Community 153 - "StatusStrip"
Cohesion: 0.18
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 154 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 155 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 157 - "CaseIterable"
Cohesion: 0.08
Nodes (24): DictationPlace, bottom, .detail, .id, notch, pointer, .title, MusicSides (+16 more)

### Community 158 - "DictationFormatterTests"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 159 - "DictationText"
Cohesion: 0.23
Nodes (4): DictationText, LiveTextTests, FormatterNamesTests, XCTest

### Community 161 - "Snippets"
Cohesion: 0.35
Nodes (3): Snippets, Entry, SnippetsTests

### Community 162 - "SettingsTab"
Cohesion: 0.19
Nodes (6): TimeLeft, LevelBar, .body, SettingsTab, .textModelStatus, .modelDetail

### Community 163 - ".move"
Cohesion: 0.22
Nodes (3): TileDrop, .body, WidgetView

### Community 164 - ".set"
Cohesion: 0.22
Nodes (5): .body, .body, WidgetListSection, .body, .ordered

### Community 165 - "NowPlaying"
Cohesion: 0.18
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 166 - "HapticStrength"
Cohesion: 0.33
Nodes (6): HapticStrength, .id, light, medium, strong, .title

### Community 168 - "SetupCard"
Cohesion: 0.24
Nodes (6): SetupCard, .allSet, .doneCount, .downloadFraction, StepRow, .body

### Community 169 - "publish-text-model.yml"
Cohesion: 0.14
Nodes (12): env, TAG, TRAIN_RUN, jobs, publish, name, permissions, actions (+4 more)

### Community 170 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 172 - "WidgetBoardView"
Cohesion: 0.40
Nodes (6): EditStrip, WidgetBoardView, .addButton, .body, .emptyBoard, WidgetTile

### Community 173 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 174 - "WidgetHost"
Cohesion: 0.25
Nodes (5): CoreGraphics, WidgetHost, dock, .gap, notch

### Community 175 - "NotchGeometry"
Cohesion: 0.24
Nodes (3): NotchGeometry, .summary, .screenFrame

### Community 176 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

### Community 177 - "WidgetBoard"
Cohesion: 0.29
Nodes (3): WidgetBoard, .available, .file

### Community 178 - "PillPanel"
Cohesion: 0.31
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

### Community 181 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 183 - "Pane"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

### Community 184 - "RowButtonStyle"
Cohesion: 0.22
Nodes (4): .body, .body, RowButtonStyle, StatusButtonStyle

### Community 185 - "Track"
Cohesion: 0.31
Nodes (3): .body, Track, trackTime()

### Community 187 - "RecorderError"
Cohesion: 0.33
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 189 - "Preferred"
Cohesion: 0.33
Nodes (5): Preferred, .id, spotify, system, .title

### Community 190 - "Command"
Cohesion: 0.33
Nodes (6): Command, next, pause, play, previous, toggle

### Community 192 - "Style"
Cohesion: 0.33
Nodes (6): Style, black, .detail, glass, .id, .title

## Knowledge Gaps
- **521 isolated node(s):** `.screenshotShelf`, `.liveDownloads`, `.liveAirDrop`, `.chargingBar`, `.brightness` (+516 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1182 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **39 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `Hotkey`, `WidgetHeader`, `View`, `DictationWidget`, `Phase`, `DictateTab`, `AppDelegate`, `PillPanel`, `.shootNotch`, `AppKit`, `NotchPanel`, `ModelStore`, `.shootNotch`, `Recorder`?**
  _High betweenness centrality (0.123) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.screenshotShelf`, `.liveDownloads`, `.liveAirDrop` to the rest of the system?**
  _521 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `String` be split into smaller, more focused modules?**
  _Cohesion score 0.12121212121212122 - nodes in this community are weakly interconnected._
- **Why does `Notes for Copilot` connect `Hotkey` to `Dictator`, `Inserter`, `MainActivity`?**
  _High betweenness centrality (0.072) - this node is a cross-community bridge._
- **Should `WidgetKind` be split into smaller, more focused modules?**
  _Cohesion score 0.09090909090909091 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `Hotkey`, `Recorder.kt`, `.render`, `SettingsActivity`, `Engine`, `MainActivity.kt`, `DictationScreen`, `Mics`, `TextTask`?**
  _High betweenness centrality (0.071) - this node is a cross-community bridge._