# Graph Report - dictation-app  (2026-12-15)

## Corpus Check
- 169 files · ~134,448 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 3368 nodes · 6679 edges · 184 communities (146 shown, 38 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 491 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `fec660f8`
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
- MainActivity.kt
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
- SettingsScreen
- Recorder
- String
- HistoryEntry
- Recorder.kt
- PillModel
- Mic
- NotchMotion
- Inserter
- Task
- CGFloat
- graph.yml
- mac.yml
- .missingNumbers
- dictllm.c
- ModelHost
- NookTimer
- rewrite-retry-eval.yml
- steps
- StatusItems.swift
- .body
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- OpenDelay
- CaseIterable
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
- CalendarWidget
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
- PageHeader
- WidgetBoardView
- env
- LevelEar
- .isRequest
- DictationWidget
- AppSettings
- test_helper.py
- Ear
- .fix
- DictationScreen
- .move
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
- WidgetBoard
- SetupCard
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
- WidgetHost
- GlowStrength
- TextTask
- API
- DictationPlace
- ButtonKind
- SwiftUI
- HotkeyChoice
- ObservableObject
- WidgetListSection
- DS
- .tail
- NowPlaying
- MusicSides
- TileDrop
- publish-text-model.yml
- tag
- DownloadWatcher
- ClipboardCard
- env
- FakePlayer.swift
- NotchGeometry
- Status
- HistoryTools.kt
- Type
- AirPodsWatcher
- TimerCard
- Track
- Preferred
- Command
- Snippets

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 68 edges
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
- `One component system, every state` --references--> `Panel`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Components.swift
- `House UI checklist` --references--> `HangingQuote`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `The rules` --references--> `HangingQuote`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `House UI checklist` --references--> `Palette`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (184 total, 38 thin omitted)

### Community 0 - "String"
Cohesion: 0.18
Nodes (7): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry

### Community 1 - "WidgetKind"
Cohesion: 0.09
Nodes (22): WidgetKind, battery, .blurb, calendar, capture, dictation, discord, focusLog (+14 more)

### Community 2 - "MessagesReader"
Cohesion: 0.09
Nodes (14): MessagesReader, Access, granted, needed, unknown, .folder, Message, MessagesWidget (+6 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 6 - "SystemControls"
Cohesion: 0.08
Nodes (26): ControlCard, ControlsPanel, .bluetooth, .body, .power, .sound, .wifi, .wifiIcon (+18 more)

### Community 8 - "Ui.kt"
Cohesion: 0.06
Nodes (6): afterTextChanged(), TextWatcher, face(), iconButton(), oval(), pressGrow()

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
Cohesion: 0.06
Nodes (28): DictationFormatter, Command, Config, Kind, dash, join, mark, newline (+20 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (40): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+32 more)

### Community 18 - "LLM"
Cohesion: 0.08
Nodes (14): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, LLMError, .errorDescription (+6 more)

### Community 19 - "AppDelegate"
Cohesion: 0.10
Nodes (4): AppDelegate, LoginItem, .isOn, MicWatcher

### Community 20 - "Test"
Cohesion: 0.07
Nodes (10): CommonWords, NameFixer, Piece, WordLearner, Suggestion, CleanupGuardTest, HistoryToolsTest, NameFixerTest (+2 more)

### Community 21 - "CardLabel"
Cohesion: 0.15
Nodes (15): BatteryCard, .body, CardLabel, .body, ControlButton, HomeTab, MeetingCard, .body (+7 more)

### Community 22 - "NotchSettings"
Cohesion: 0.06
Nodes (28): MenuBarHider, .isHidden, NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch (+20 more)

### Community 23 - "steps"
Cohesion: 0.23
Nodes (16): steps, steps, steps, steps, continue-on-error, id, if, name (+8 more)

### Community 24 - "Engine"
Cohesion: 0.09
Nodes (15): Darwin, Engine, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing (+7 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (14): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+6 more)

### Community 27 - "Tab"
Cohesion: 0.14
Nodes (11): Tab, dictation, home, .icon, .id, menus, settings, .size (+3 more)

### Community 30 - "Recorder"
Cohesion: 0.08
Nodes (10): Recorder, .isRecording, Link, .peakLevel, RecorderError, .errorDescription, noMic, startFailed (+2 more)

### Community 31 - "String"
Cohesion: 0.14
Nodes (8): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty, CleanupGuardTests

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

### Community 39 - "CGFloat"
Cohesion: 0.18
Nodes (3): FlowLayout, Row, HoverGrow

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
Cohesion: 0.05
Nodes (26): FocusExtrasRows, .body, FocusDND, FocusLog, Entry, .folder, .today, .todayMinutes (+18 more)

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.12
Nodes (14): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, name, on (+6 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "StatusItems.swift"
Cohesion: 0.31
Nodes (4): AudioToolbox, CoreAudio, CoreWLAN, IOBluetooth

### Community 49 - ".body"
Cohesion: 0.17
Nodes (5): FocusLogWidget, .body, .list, WidgetHeader, .body

### Community 50 - "DictateTab"
Cohesion: 0.10
Nodes (12): AdaptiveLabelStyle, HangingQuote, .body, View, DictateTab, .askBox, .notesShown, .recording (+4 more)

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.15
Nodes (4): MenuItem, MenuReader, .query, TopMenu

### Community 53 - "NotchModel"
Cohesion: 0.07
Nodes (17): NotchModel, .earWidth, Flash, charging, level, lowBattery, newMessage, notice (+9 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 56 - "CaseIterable"
Cohesion: 0.07
Nodes (26): HapticStrength, .id, light, medium, strong, .title, Motion, bars (+18 more)

### Community 57 - "NotchPanel"
Cohesion: 0.09
Nodes (5): .body, FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain

### Community 60 - "CameraView"
Cohesion: 0.22
Nodes (4): CameraPreview, CameraView, MirrorCard, .body

### Community 61 - ".shootNotch"
Cohesion: 0.18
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
Cohesion: 0.16
Nodes (3): SettingsActivity, Listener, TestActions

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
Cohesion: 0.18
Nodes (10): CoverArt, .body, EarWidthKey, MeasuredWidthKey, NotchChips, NotchStyle, OpenNotch, .body (+2 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "Leftovers"
Cohesion: 0.14
Nodes (5): Leftovers, Item, Scan, Mover, .realBundleURL

### Community 74 - "ClipboardHistory"
Cohesion: 0.15
Nodes (4): ClipboardHistory, Clip, NookData, .folder

### Community 75 - "CalendarWidget"
Cohesion: 0.19
Nodes (3): CalendarWidget, .body, .calendar

### Community 76 - "os"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

### Community 77 - "LockedFlag"
Cohesion: 0.20
Nodes (8): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value

### Community 78 - "GlowView"
Cohesion: 0.13
Nodes (10): BreathingGlow, GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion (+2 more)

### Community 79 - "BarsView"
Cohesion: 0.26
Nodes (3): MusicBars, BarsView, .intrinsicContentSize

### Community 80 - "write"
Cohesion: 0.13
Nodes (15): jobs, judge, write, needs, runs-on, timeout-minutes, mode, flag (+7 more)

### Community 81 - "NextMeeting"
Cohesion: 0.06
Nodes (22): .body, .content, NextMeeting, Access, denied, granted, unknown, Meeting (+14 more)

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
Cohesion: 0.09
Nodes (10): AppKit, ApplicationServices, Combine, EventKit, Foundation, IOKit.ps, Demo, .wordList (+2 more)

### Community 87 - "rewrite-train.yml"
Cohesion: 0.13
Nodes (14): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, name, on (+6 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "json"
Cohesion: 0.26
Nodes (8): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request()

### Community 90 - "Dictator"
Cohesion: 0.12
Nodes (4): Dictator, PillPanel, .canBecomeKey, .canBecomeMain

### Community 91 - "FolderWatch"
Cohesion: 0.14
Nodes (4): FolderWatch, ScreenshotShelf, .folder, XAttr

### Community 92 - "with"
Cohesion: 0.21
Nodes (12): steps, if, name, run, uses, with, key, merge-multiple (+4 more)

### Community 93 - "MenusTab"
Cohesion: 0.21
Nodes (8): MenuRow, .body, MenusTab, .body, .header, .itemList, .results, .searchField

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
Cohesion: 0.23
Nodes (6): NoteWindow, TrayWidget, BatteryWidget, MusicWidget, WidgetView, .body

### Community 98 - ".render"
Cohesion: 0.23
Nodes (9): History, Entry, HistoryActivity, dp(), label(), pill(), rounded(), style() (+1 more)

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
Cohesion: 0.11
Nodes (3): Download, Engine, Result

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - "PageHeader"
Cohesion: 0.27
Nodes (7): PageHeader, .body, Panel, Token, .body, .body, .body

### Community 106 - "WidgetBoardView"
Cohesion: 0.35
Nodes (7): EditStrip, WidgetBoardView, .addButton, .body, .emptyBoard, WidgetTile, UniformTypeIdentifiers

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "LevelEar"
Cohesion: 0.09
Nodes (17): LevelEar, .body, ClosedNotch, .musicEars, .musicShared, .rightEar, .timerEars, EarView (+9 more)

### Community 110 - "DictationWidget"
Cohesion: 0.16
Nodes (6): DictationWidget, .body, .last, .status, NotchActions, NotchSettings

### Community 111 - "AppSettings"
Cohesion: 0.08
Nodes (26): Layers, MainView, .body, SidebarFooter, .body, .dot, .line, NotchDictationTab (+18 more)

### Community 112 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 117 - "DictationScreen"
Cohesion: 0.11
Nodes (7): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN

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
Nodes (25): UpdateRow, .body, .detail, .title, .body, UpdateCheck, Updater, .automatic (+17 more)

### Community 132 - "NookNotes"
Cohesion: 0.17
Nodes (15): NookNotes, .note, .openCount, Saved, Todo, NoteCard, .body, NoteEditor (+7 more)

### Community 133 - "FocusLength"
Cohesion: 0.29
Nodes (7): FocusLength, .id, long, .rest, short, .title, .work

### Community 134 - "Page"
Cohesion: 0.25
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

### Community 136 - "DiscordWidget"
Cohesion: 0.26
Nodes (5): DiscordWidget, .appURL, .body, .count, DockBadge

### Community 137 - "House UI checklist"
Cohesion: 0.15
Nodes (10): divider(), FlowRow, hangQuote(), LevelMeter, Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched) (+2 more)

### Community 138 - "FeatureSettings"
Cohesion: 0.12
Nodes (12): FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder, .focusRounds (+4 more)

### Community 139 - "RecordButton"
Cohesion: 0.13
Nodes (9): Palette, RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING (+1 more)

### Community 140 - "WidgetBoard"
Cohesion: 0.29
Nodes (3): WidgetBoard, .available, .file

### Community 141 - "SetupCard"
Cohesion: 0.07
Nodes (16): Permissions, .micStatus, TimeLeft, LevelBar, .body, SettingsTab, .body, .textModelStatus (+8 more)

### Community 142 - "Accent"
Cohesion: 0.09
Nodes (22): Accent, blue, .color, custom, graphite, green, .id, orange (+14 more)

### Community 143 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 145 - "WidgetHeader"
Cohesion: 0.31
Nodes (3): WorldClockWidget, .addMenu, .body

### Community 146 - "GlassFill"
Cohesion: 0.07
Nodes (21): NotchShape, .animatableData, AppKitGlass, BottomRounded, FrostedBlur, .body, GlassFill, .body (+13 more)

### Community 148 - "FileTray"
Cohesion: 0.29
Nodes (5): FileTray, Item, .body, FileTile, .body

### Community 149 - ".shootNotch"
Cohesion: 0.19
Nodes (3): BatteryState, .detail, .symbol

### Community 150 - "NotchTabs.swift"
Cohesion: 0.10
Nodes (29): ExtrasOptions, .body, AccentSwatches, .body, ClosedOptions, .body, ClosedPreview, .body (+21 more)

### Community 152 - "BrightnessKeys"
Cohesion: 0.15
Nodes (4): CoreGraphics, BrightnessKeys, Screen, .builtIn

### Community 153 - "WidgetHost"
Cohesion: 0.33
Nodes (5): .body, WidgetHost, dock, .gap, notch

### Community 154 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 155 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 157 - "DictationPlace"
Cohesion: 0.29
Nodes (7): DictationPlace, bottom, .detail, .id, notch, pointer, .title

### Community 158 - "ButtonKind"
Cohesion: 0.40
Nodes (5): ButtonKind, FILLED, OUTLINED, TEXT, TONAL

### Community 159 - "SwiftUI"
Cohesion: 0.17
Nodes (6): AVFoundation, DictationText, LLMCheck, ServiceManagement, SwiftUI, XCTest

### Community 160 - "HotkeyChoice"
Cohesion: 0.09
Nodes (12): Notes for Copilot, Hotkey, HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode (+4 more)

### Community 162 - "WidgetListSection"
Cohesion: 0.40
Nodes (3): WidgetListSection, .ordered, WidgetOptions

### Community 164 - ".tail"
Cohesion: 0.22
Nodes (3): LiveText, LiveTextTests, FormatterNamesTests

### Community 165 - "NowPlaying"
Cohesion: 0.18
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 166 - "MusicSides"
Cohesion: 0.29
Nodes (7): MusicSides, brief, .detail, .id, share, takeOver, .title

### Community 169 - "publish-text-model.yml"
Cohesion: 0.14
Nodes (12): env, TAG, TRAIN_RUN, jobs, publish, name, permissions, actions (+4 more)

### Community 170 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 172 - "ClipboardCard"
Cohesion: 0.20
Nodes (9): ClipboardCard, .body, ClipRow, .body, FilesCard, .dropHint, TrayTab, .body (+1 more)

### Community 173 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 175 - "NotchGeometry"
Cohesion: 0.29
Nodes (3): NotchGeometry, .summary, .screenFrame

### Community 176 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

### Community 177 - "HistoryTools.kt"
Cohesion: 0.21
Nodes (3): HistoryTools, Item, Stats

### Community 181 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 184 - "TimerCard"
Cohesion: 0.17
Nodes (6): .body, PressGrow, StatusButtonStyle, TimerCard, .body, .idle

### Community 185 - "Track"
Cohesion: 0.24
Nodes (4): ImageIO, .body, Track, trackTime()

### Community 189 - "Preferred"
Cohesion: 0.33
Nodes (5): Preferred, .id, spotify, system, .title

### Community 190 - "Command"
Cohesion: 0.33
Nodes (6): Command, next, pause, play, previous, toggle

## Knowledge Gaps
- **519 isolated node(s):** `.canBecomeKey`, `.canBecomeMain`, `dictate`, `history`, `snippets` (+514 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1181 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **38 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `HotkeyChoice`, `ObservableObject`, `DictationWidget`, `Phase`, `AppSettings`, `.body`, `DictateTab`, `AppDelegate`, `.shootNotch`, `AppKit`, `NotchPanel`, `ModelStore`, `.shootNotch`, `Recorder`?**
  _High betweenness centrality (0.127) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.canBecomeKey`, `.canBecomeMain`, `dictate` to the rest of the system?**
  _519 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `WidgetKind` be split into smaller, more focused modules?**
  _Cohesion score 0.09090909090909091 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `HotkeyChoice`, `Recorder.kt`, `.render`, `Engine`, `MainActivity.kt`, `DictationScreen`, `Mics`, `TextTask`?**
  _High betweenness centrality (0.073) - this node is a cross-community bridge._
- **Should `MessagesReader` be split into smaller, more focused modules?**
  _Cohesion score 0.0858974358974359 - nodes in this community are weakly interconnected._
- **Why does `AppKit` connect `AppKit` to `NookCommand`, `Updater`, `NookNotes`, `Haptics`, `NookDriver.swift`, `GlassFill`, `CardLabel`, `NotchSettings`, `NotchTabs.swift`, `BrightnessKeys`, `OtherCopies`, `SwiftUI`, `HotkeyChoice`, `PillModel`, `ClipboardCard`, `NookTimer`, `FakePlayer.swift`, `StatusItems.swift`, `DictateTab`, `MenuReader`, `Track`, `NotchPanel`, `.shootNotch`, `NotchView.swift`, `Leftovers`, `ClipboardHistory`, `MenusTab`, `.body`, `WidgetBoardView`, `DictationWidget`?**
  _High betweenness centrality (0.070) - this node is a cross-community bridge._