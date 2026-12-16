# Graph Report - dictation-app  (2026-12-16)

## Corpus Check
- 177 files · ~143,662 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 3420 nodes · 6796 edges · 210 communities (158 shown, 52 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 502 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `d94682c2`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- String
- HotkeyChoice
- MessagesReader
- DictationFormatter
- steps
- HistoryEntry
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
- DiscordControl
- Test
- View
- NotchSettings
- steps
- Engine
- with
- ModelStore
- AppDelegate
- ScreenshotTest.kt
- DockController
- Recorder
- String
- Stats
- Recorder.kt
- PillModel
- DockSettings
- NotchMotion
- steps
- SettingsScreen
- View
- graph.yml
- build-engine.sh
- .missingNumbers
- dictllm.c
- FakeModel
- NookTimer
- rewrite-retry-eval.yml
- steps
- .report
- BarsView
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- OpenDelay
- Equatable
- NotchPanel
- Nook for Mac
- Package.swift
- Phase
- .report
- publish
- SpotifyReader
- on
- cleanup_eval.py
- SettingsActivity
- re
- env
- jobs
- NotchView.swift
- Side by side: our app vs Wispr Flow vs Eloquent
- DockView
- ClipboardHistory
- os
- DockModel
- GlowView
- Engine
- FileTray
- NextMeeting
- like_eval.py
- DockController
- with
- inputs
- AppKit
- rewrite-train.yml
- gen_rewrites.py
- json
- Dictator
- Leftovers
- Motion
- .sync
- with
- build.yml
- jobs
- steps
- .render
- publish
- House UI checklist
- on
- Engine
- .swiftlint.yml
- env
- View
- SetupCard
- env
- WidgetSettings
- .isRequest
- DictationWidget
- AppSettings
- test_helper.py
- Ear
- SettingsScreen.kt
- DictationScreen
- BluetoothGlyph
- Mics
- ToolsTab.swift
- StripView
- FileTray
- .format
- Updater
- ToolsTab.swift
- NotchSettings
- HistoryTab
- Type
- ClosedNotch
- DictationFormatterTests
- ClipboardCard
- Palette
- Message
- .body
- Accent
- DictationText
- Haptics
- FlowLayout
- NotchMask
- Kind
- Tab
- Hotkey
- CleanupGuardTests
- Phase
- ControlCard
- GlowStrength
- TextTask
- Kind
- DictationPlace
- Command
- Catcher
- DictationPlace
- DockIcons
- Preferred
- Command
- Track
- NowPlaying
- CaseIterable
- NowPlaying
- .tail
- Pane
- Kind
- Mode
- Flash
- env
- SwiftUI
- PlacedGlass
- HistoryRow
- Mover
- GlassFill
- Status
- CaseIterable
- FlowLayout
- Snippets
- Pane
- StatusStrip
- publish-look
- .applicationDidFinishLaunching
- build-llm.sh
- bundle.sh
- Preferred
- API
- Snippets
- Page
- .fix
- CameraView
- XCTestCase
- .close
- Command
- SidebarFooter
- StatusButtonStyle
- AppKitGlass
- Style
- VisualEffect
- .start
- publish-look
- build-llm.sh
- bundle.sh

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 65 edges
2. `NotchModel` - 58 edges
3. `WidgetKind` - 46 edges
4. `Dictator` - 42 edges
5. `DictationScreen` - 38 edges
6. `MainActivity` - 38 edges
7. `NowPlaying` - 38 edges
8. `ModelStore` - 38 edges
9. `LLM` - 36 edges
10. `MenuReader` - 35 edges

## Surprising Connections (you probably didn't know these)
- `Known gaps` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `Notes for Copilot` --references--> `Dictator`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Dictator.swift
- `One component system, every state` --references--> `Panel`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Components.swift
- `Layers` --references--> `SetupCard`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/SetupCard.swift
- `House UI checklist` --references--> `HangingQuote`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift

## Import Cycles
- None detected.

## Communities (210 total, 52 thin omitted)

### Community 0 - "String"
Cohesion: 0.18
Nodes (7): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry

### Community 1 - "HotkeyChoice"
Cohesion: 0.09
Nodes (22): WidgetKind, battery, .blurb, calendar, capture, dictation, discord, focusLog (+14 more)

### Community 2 - "MessagesReader"
Cohesion: 0.18
Nodes (8): MessagesReader, .folder, MessagesWidget, .body, .list, .needsAccess, .target, SQLite3

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "HistoryEntry"
Cohesion: 0.15
Nodes (6): History, .stats, .url, HistoryEntry, .body, .filtered

### Community 6 - "SystemControls"
Cohesion: 0.16
Nodes (5): .sound, SystemControls, .canSetBluetooth, Device, .id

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

### Community 16 - "DictationFormatter"
Cohesion: 0.10
Nodes (22): DictationFormatter, Command, Config, Kind, dash, join, mark, newline (+14 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (40): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+32 more)

### Community 18 - "LLM"
Cohesion: 0.06
Nodes (28): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, LLMError, .errorDescription (+20 more)

### Community 20 - "Test"
Cohesion: 0.06
Nodes (13): HistoryTools, Item, Stats, CommonWords, NameFixer, Piece, WordLearner, Suggestion (+5 more)

### Community 21 - "View"
Cohesion: 0.11
Nodes (18): BatteryCard, .body, CardLabel, .body, ControlButton, .body, MeetingCard, .body (+10 more)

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

### Community 27 - "AppDelegate"
Cohesion: 0.17
Nodes (10): Tab, dictation, home, .icon, .id, menus, settings, .size (+2 more)

### Community 29 - "DockController"
Cohesion: 0.17
Nodes (9): FocusExtrasRows, HomeSizeSection, .body, NoteVaultSection, .body, WidgetListSection, .ordered, WidgetOptions (+1 more)

### Community 30 - "Recorder"
Cohesion: 0.09
Nodes (9): Recorder, .isRecording, Link, .peakLevel, RecorderError, .errorDescription, noMic, startFailed (+1 more)

### Community 31 - "String"
Cohesion: 0.22
Nodes (7): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 32 - "Stats"
Cohesion: 0.16
Nodes (6): .item, HistoryTools, Item, Stats, HistoryToolsTests, .cal

### Community 33 - "Recorder.kt"
Cohesion: 0.10
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "PillModel"
Cohesion: 0.08
Nodes (24): .body, .keySymbol, .body, .leftEar, .peek, KeyCap, .body, PillModel (+16 more)

### Community 36 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 37 - "steps"
Cohesion: 0.16
Nodes (7): ApplicationServices, Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "SettingsScreen"
Cohesion: 0.17
Nodes (3): Page, SettingsScreen, TestActions

### Community 39 - "View"
Cohesion: 0.13
Nodes (7): AdaptiveLabelStyle, DS, HangingQuote, .body, View, .body, .body

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "FakeModel"
Cohesion: 0.12
Nodes (8): HostedModel, ModelHost, Entry, .oneAtATime, NSLock, FakeModel, .isLoadedNow, ModelHostTests

### Community 45 - "NookTimer"
Cohesion: 0.06
Nodes (22): .body, FocusDND, FocusLog, Entry, .folder, .today, .todayMinutes, FocusRounds (+14 more)

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.12
Nodes (14): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, name, on (+6 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 49 - "BarsView"
Cohesion: 0.18
Nodes (5): BreathingGlow, MusicBars, BarsView, .intrinsicContentSize, rest

### Community 50 - "DictateTab"
Cohesion: 0.17
Nodes (7): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount, Tip

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.08
Nodes (17): MenuItem, MenuReader, .query, Status, loading, noAccess, noMenus, ready (+9 more)

### Community 53 - "NotchModel"
Cohesion: 0.07
Nodes (21): NotchModel, .earWidth, Flash, charging, level, lowBattery, newMessage, notice (+13 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "OpenDelay"
Cohesion: 0.12
Nodes (14): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+6 more)

### Community 56 - "Equatable"
Cohesion: 0.20
Nodes (10): Motion, bars, breathe, .detail, .glows, .id, off, pulse (+2 more)

### Community 57 - "NotchPanel"
Cohesion: 0.10
Nodes (4): FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain

### Community 60 - "Phase"
Cohesion: 0.17
Nodes (8): MirrorCard, .body, NoteWindow, TimerCard, .body, BatteryWidget, MusicWidget, .body

### Community 61 - ".report"
Cohesion: 0.17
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

### Community 68 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 69 - "env"
Cohesion: 0.18
Nodes (10): concurrency, cancel-in-progress, group, env, CRISPASR_SHA, LLAMA_TAG, LLM_REPO, MODEL_URL (+2 more)

### Community 70 - "jobs"
Cohesion: 0.25
Nodes (8): runs-on, timeout-minutes, jobs, build, look, needs, runs-on, timeout-minutes

### Community 71 - "NotchView.swift"
Cohesion: 0.18
Nodes (10): CoverArt, .body, EarWidthKey, MeasuredWidthKey, NotchChips, NotchStyle, OpenNotch, .body (+2 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "DockView"
Cohesion: 0.27
Nodes (3): Leftovers, Item, Scan

### Community 74 - "ClipboardHistory"
Cohesion: 0.12
Nodes (7): ClipboardHistory, Clip, NookData, .folder, .body, ClipRow, .body

### Community 76 - "os"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

### Community 77 - "DockModel"
Cohesion: 0.20
Nodes (8): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value

### Community 78 - "GlowView"
Cohesion: 0.15
Nodes (10): GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion, .sparkWidth (+2 more)

### Community 79 - "Engine"
Cohesion: 0.16
Nodes (3): Download, Engine, Result

### Community 80 - "FileTray"
Cohesion: 0.13
Nodes (15): jobs, judge, write, needs, runs-on, timeout-minutes, mode, flag (+7 more)

### Community 81 - "NextMeeting"
Cohesion: 0.11
Nodes (6): NextMeeting, Access, denied, granted, unknown, Meeting

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "DockController"
Cohesion: 0.29
Nodes (6): Command, next, pause, play, previous, toggle

### Community 84 - "with"
Cohesion: 0.06
Nodes (44): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+36 more)

### Community 85 - "inputs"
Cohesion: 0.11
Nodes (18): default, description, required, default, description, required, extra_run, extra_run2 (+10 more)

### Community 86 - "AppKit"
Cohesion: 0.06
Nodes (16): AppKit, AudioToolbox, AVFoundation, Combine, CoreAudio, CoreWLAN, EventKit, Foundation (+8 more)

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
Cohesion: 0.16
Nodes (4): Dictator, PillPanel, .canBecomeKey, .canBecomeMain

### Community 91 - "Leftovers"
Cohesion: 0.18
Nodes (4): FolderWatch, ScreenshotShelf, .folder, XAttr

### Community 92 - "Motion"
Cohesion: 0.21
Nodes (12): steps, if, name, run, uses, with, key, merge-multiple (+4 more)

### Community 94 - "with"
Cohesion: 0.25
Nodes (8): with, distribution, gradle-version, if-no-files-found, java-version, key, name, path

### Community 95 - "build.yml"
Cohesion: 0.29
Nodes (5): concurrency, cancel-in-progress, group, name, build-android.sh script

### Community 96 - "jobs"
Cohesion: 0.29
Nodes (7): runs-on, timeout-minutes, jobs, build, text-helper, runs-on, timeout-minutes

### Community 97 - "steps"
Cohesion: 0.36
Nodes (6): ClipboardCard, FilesCard, .dropHint, TrayTab, .body, .body

### Community 98 - ".render"
Cohesion: 0.29
Nodes (5): History, Entry, HistoryActivity, dp(), rounded()

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "House UI checklist"
Cohesion: 0.15
Nodes (12): SettingsPage, closed, dictation, dock, extras, general, home, menuBar (+4 more)

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 102 - "Engine"
Cohesion: 0.27
Nodes (7): PageHeader, .body, Panel, Token, .body, .body, .body

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - "View"
Cohesion: 0.18
Nodes (5): FocusLogWidget, .body, .list, WidgetHeader, .body

### Community 106 - "SetupCard"
Cohesion: 0.24
Nodes (6): SetupCard, .allSet, .doneCount, .downloadFraction, StepRow, .body

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "WidgetSettings"
Cohesion: 0.22
Nodes (3): LevelEar, .body, SwiftUI

### Community 110 - "DictationWidget"
Cohesion: 0.16
Nodes (7): DictationWidget, .body, .last, .status, NotchActions, NotchSettings, TrayWidget

### Community 111 - "AppSettings"
Cohesion: 0.07
Nodes (27): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+19 more)

### Community 112 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 116 - "SettingsScreen.kt"
Cohesion: 0.27
Nodes (3): CalendarWidget, .body, .calendar

### Community 117 - "DictationScreen"
Cohesion: 0.11
Nodes (7): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN

### Community 120 - "BluetoothGlyph"
Cohesion: 0.67
Nodes (3): .body, BluetoothGlyph, .body

### Community 122 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 125 - "ToolsTab.swift"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "StripView"
Cohesion: 0.18
Nodes (6): WeatherReader, .fahrenheit, Report, WeatherWidget, .body, .pickPlace

### Community 127 - "FileTray"
Cohesion: 0.19
Nodes (14): WidgetSettings, .calendarDots, .capture, CaptureTarget, appleNotes, .id, obsidian, .title (+6 more)

### Community 130 - ".format"
Cohesion: 0.18
Nodes (9): Apps, NookCommand, focus, music, .notice, open, stopTimer, timer (+1 more)

### Community 131 - "Updater"
Cohesion: 0.06
Nodes (24): UpdateRow, .body, .detail, .title, UpdateCheck, Updater, .automatic, Build (+16 more)

### Community 132 - "ToolsTab.swift"
Cohesion: 0.17
Nodes (15): NookNotes, .note, .openCount, Saved, Todo, NoteCard, .body, NoteEditor (+7 more)

### Community 133 - "NotchSettings"
Cohesion: 0.29
Nodes (7): FocusLength, .id, long, .rest, short, .title, .work

### Community 134 - "HistoryTab"
Cohesion: 0.19
Nodes (7): Layers, HistoryTab, .groups, .body, .body, SnippetsTab, WordsTab

### Community 136 - "ClosedNotch"
Cohesion: 0.16
Nodes (13): .body, ClosedNotch, .musicEars, .musicShared, .rightEar, .timerEars, EarView, .body (+5 more)

### Community 137 - "DictationFormatterTests"
Cohesion: 0.15
Nodes (10): divider(), FlowRow, hangQuote(), LevelMeter, Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched) (+2 more)

### Community 138 - "ClipboardCard"
Cohesion: 0.10
Nodes (15): FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder, .focusRounds (+7 more)

### Community 139 - "Palette"
Cohesion: 0.13
Nodes (9): Palette, RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING (+1 more)

### Community 140 - "Message"
Cohesion: 0.16
Nodes (6): Access, granted, needed, unknown, Message, .replyField

### Community 141 - ".body"
Cohesion: 0.16
Nodes (4): Permissions, .micStatus, .body, .body

### Community 142 - "Accent"
Cohesion: 0.12
Nodes (16): Accent, blue, .color, custom, graphite, green, .id, orange (+8 more)

### Community 143 - "DictationText"
Cohesion: 0.29
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 145 - "FlowLayout"
Cohesion: 0.31
Nodes (3): WorldClockWidget, .addMenu, .body

### Community 146 - "NotchMask"
Cohesion: 0.18
Nodes (6): NotchShape, .animatableData, BottomRounded, .olderGlass, NotchMask, .animatableData

### Community 148 - "Kind"
Cohesion: 0.29
Nodes (5): FileTray, Item, .body, FileTile, .body

### Community 149 - "Tab"
Cohesion: 0.15
Nodes (5): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol

### Community 150 - "Hotkey"
Cohesion: 0.14
Nodes (28): ExtrasOptions, .body, AccentSwatches, .body, ClosedOptions, .body, ClosedPreview, EarPicker (+20 more)

### Community 153 - "ControlCard"
Cohesion: 0.17
Nodes (7): ClockText, .body, .body, SystemStatus, .macOSMajor, WiFiBars, .body

### Community 154 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 155 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 156 - "Kind"
Cohesion: 0.53
Nodes (3): NookField, .question, .body

### Community 157 - "DictationPlace"
Cohesion: 0.29
Nodes (7): DictationPlace, bottom, .detail, .id, notch, pointer, .title

### Community 158 - "Command"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 159 - "Catcher"
Cohesion: 0.26
Nodes (3): DictationText, LLMCheck, XCTest

### Community 161 - "DockIcons"
Cohesion: 0.27
Nodes (4): .line, Snippets, Entry, SnippetsTests

### Community 162 - "Preferred"
Cohesion: 0.19
Nodes (6): TimeLeft, LevelBar, .body, SettingsTab, .textModelStatus, .modelDetail

### Community 163 - "Command"
Cohesion: 0.16
Nodes (8): .body, DiscordKeys, .appURL, .running, DiscordWidget, .body, .count, DockBadge

### Community 164 - "Track"
Cohesion: 0.15
Nodes (5): WidgetBoard, .available, .file, .body, .body

### Community 165 - "NowPlaying"
Cohesion: 0.18
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 166 - "CaseIterable"
Cohesion: 0.33
Nodes (6): HapticStrength, .id, light, medium, strong, .title

### Community 167 - "NowPlaying"
Cohesion: 0.17
Nodes (10): CoreGraphics, WidgetSize, .factor, .id, large, .letter, medium, .next (+2 more)

### Community 168 - ".tail"
Cohesion: 0.16
Nodes (14): ControlCard, ControlsPanel, .bluetooth, .body, .power, .wifi, .wifiIcon, DeviceRow (+6 more)

### Community 169 - "Pane"
Cohesion: 0.14
Nodes (12): env, TAG, TRAIN_RUN, jobs, publish, name, permissions, actions (+4 more)

### Community 170 - "Kind"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 172 - "Flash"
Cohesion: 0.23
Nodes (8): EditStrip, TileDrop, WidgetBoardView, .addButton, .body, .emptyBoard, WidgetTile, UniformTypeIdentifiers

### Community 173 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 174 - "SwiftUI"
Cohesion: 0.24
Nodes (7): .widgetSizes, .body, WidgetHost, dock, .gap, notch, WidgetView

### Community 175 - "PlacedGlass"
Cohesion: 0.23
Nodes (4): PlacedGlass, .animatableData, Holder, .isFlipped

### Community 176 - "HistoryRow"
Cohesion: 0.19
Nodes (5): HistoryRow, .meta, .split, StatsRow, .body

### Community 178 - "GlassFill"
Cohesion: 0.23
Nodes (8): FrostedBlur, .body, GlassFill, .body, .edgeLight, .k, NotchFill, .body

### Community 180 - "CaseIterable"
Cohesion: 0.11
Nodes (17): MusicSides, brief, .detail, .id, share, takeOver, .title, OpenStyle (+9 more)

### Community 181 - "FlowLayout"
Cohesion: 0.16
Nodes (4): FlowLayout, Row, HoverGrow, .body

### Community 183 - "Pane"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

### Community 184 - "StatusStrip"
Cohesion: 0.33
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 185 - "publish-look"
Cohesion: 0.24
Nodes (4): ImageIO, .body, Track, trackTime()

### Community 186 - ".applicationDidFinishLaunching"
Cohesion: 0.21
Nodes (3): LoginItem, .isOn, MicWatcher

### Community 187 - "build-llm.sh"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 188 - "bundle.sh"
Cohesion: 0.24
Nodes (3): NotchGeometry, .summary, .screenFrame

### Community 189 - "Preferred"
Cohesion: 0.33
Nodes (5): Preferred, .id, spotify, system, .title

### Community 192 - "Page"
Cohesion: 0.25
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

### Community 196 - "XCTestCase"
Cohesion: 0.22
Nodes (3): LiveText, LiveTextTests, FormatterNamesTests

### Community 199 - "Command"
Cohesion: 0.29
Nodes (6): Command, next, pause, play, previous, toggle

### Community 200 - "SidebarFooter"
Cohesion: 0.33
Nodes (4): MainView, SidebarFooter, .body, .dot

### Community 203 - "Style"
Cohesion: 0.33
Nodes (6): Style, black, .detail, glass, .id, .title

### Community 207 - "publish-look"
Cohesion: 0.50
Nodes (4): publish-look, if, needs, runs-on

## Knowledge Gaps
- **533 isolated node(s):** `idle`, `recording`, `working`, `.isRecording`, `.builtIn` (+528 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1201 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **52 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `DictationPlace`, `ModelStore`, `ToolsTab.swift`, `.deliver`, `SidebarFooter`, `View`, `NookTimer`, `DictationWidget`, `DictationText`, `DictateTab`, `DiscordControl`, `Tab`, `AppKit`, `NotchPanel`, `.applicationDidFinishLaunching`, `Kind`, `.report`, `Recorder`?**
  _High betweenness centrality (0.116) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `idle`, `recording`, `working` to the rest of the system?**
  _533 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `HotkeyChoice` be split into smaller, more focused modules?**
  _Cohesion score 0.09090909090909091 - nodes in this community are weakly interconnected._
- **Why does `AppKit` connect `AppKit` to `.format`, `Updater`, `ToolsTab.swift`, `MessagesReader`, `Haptics`, `NookDriver.swift`, `NotchMask`, `View`, `NotchSettings`, `Hotkey`, `CleanupGuardTests`, `DictationPlace`, `PillModel`, `Command`, `steps`, `NowPlaying`, `View`, `Flash`, `NookTimer`, `Mover`, `GlassFill`, `MenuReader`, `publish-look`, `NotchPanel`, `Phase`, `.report`, `SpotifyReader`, `NotchView.swift`, `ClipboardHistory`, `steps`, `DictationWidget`, `AppSettings`?**
  _High betweenness centrality (0.080) - this node is a cross-community bridge._
- **Should `DictationFormatter` be split into smaller, more focused modules?**
  _Cohesion score 0.08979591836734693 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `DictationPlace`, `Recorder.kt`, `.render`, `MainActivity.kt`, `Engine`, `DictationScreen`, `Mics`, `TextTask`?**
  _High betweenness centrality (0.067) - this node is a cross-community bridge._