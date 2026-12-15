# Graph Report - dictation-app  (2026-12-15)

## Corpus Check
- 169 files · ~136,036 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 3410 nodes · 6784 edges · 194 communities (154 shown, 40 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 497 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `83d8efb3`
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
- .body
- Recorder
- String
- HistoryEntry
- Recorder.kt
- PillModel
- Mic
- NotchMotion
- Inserter
- Task
- Design.swift
- graph.yml
- mac.yml
- .missingNumbers
- dictllm.c
- ModelHost
- NookTimer
- rewrite-retry-eval.yml
- steps
- StatusItems.swift
- SettingsScreen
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
- os
- ModelHost
- GlowView
- BarsView
- write
- NextMeeting
- like_eval.py
- Command
- with
- inputs
- Foundation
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
- Palette
- .entries
- DockBadge
- House UI checklist
- FeatureSettings
- RecordButton
- Holder
- .body
- Accent
- Phase
- AppKit
- WidgetHeader
- GlassFill
- FileTray
- .shootNotch
- NotchTabs.swift
- OtherCopies
- BrightnessKeys
- SystemStatus
- GlowStrength
- TextTask
- .deliver
- CaseIterable
- DictationFormatterTests
- DictationText
- Hotkey
- Snippets
- SettingsTab
- DiscordWidget
- .body
- NowPlaying
- HapticStrength
- WidgetSize
- SetupCard
- publish-text-model.yml
- tag
- DownloadWatcher
- WidgetBoardView
- env
- WidgetHost
- EngineError
- Status
- WidgetBoard
- .applicationDidFinishLaunching
- CleanupGuardTests
- MusicSides
- Tone
- AirPodsWatcher
- Pane
- StatusStrip
- Track
- VisualEffect
- RecorderError
- TextWatcher
- Preferred
- Command
- Snippets
- .tail
- FakePlayer.swift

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
- `Notes for Copilot` --references--> `Dictator`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Dictator.swift
- `Layers` --references--> `SnippetsTab`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/SnippetsTab.swift
- `Layers` --references--> `WordsTab`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/WordsTab.swift
- `House UI checklist` --references--> `DS`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `House UI checklist` --references--> `LevelMeter`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (194 total, 40 thin omitted)

### Community 0 - "String"
Cohesion: 0.12
Nodes (8): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "WidgetKind"
Cohesion: 0.09
Nodes (22): WidgetKind, battery, .blurb, calendar, capture, dictation, discord, focusLog (+14 more)

### Community 2 - "MessagesReader"
Cohesion: 0.08
Nodes (14): MessagesReader, Access, granted, needed, unknown, .folder, Message, MessagesWidget (+6 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 6 - "SystemControls"
Cohesion: 0.16
Nodes (5): SystemControls, .canSetBluetooth, Device, .id, Output

### Community 8 - "Ui.kt"
Cohesion: 0.08
Nodes (23): ButtonKind, FILLED, OUTLINED, TEXT, TONAL, face(), iconButton(), label() (+15 more)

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

### Community 20 - "Test"
Cohesion: 0.06
Nodes (13): HistoryTools, Item, Stats, CommonWords, NameFixer, Piece, WordLearner, Suggestion (+5 more)

### Community 21 - "CardLabel"
Cohesion: 0.10
Nodes (19): BatteryCard, .body, CardLabel, .body, ControlButton, .body, HomeTab, .body (+11 more)

### Community 22 - "NotchSettings"
Cohesion: 0.07
Nodes (26): NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch, .glassOpacity, .haptics (+18 more)

### Community 23 - "steps"
Cohesion: 0.23
Nodes (16): steps, steps, steps, steps, continue-on-error, id, if, name (+8 more)

### Community 24 - "Engine"
Cohesion: 0.08
Nodes (9): Darwin, Engine, API, .hostName, .isLoaded, .isLoadedNow, .residentBytes, Result (+1 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (14): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+6 more)

### Community 27 - "Tab"
Cohesion: 0.17
Nodes (10): Tab, dictation, home, .icon, .id, menus, settings, .size (+2 more)

### Community 29 - ".body"
Cohesion: 0.17
Nodes (9): FocusExtrasRows, HomeSizeSection, .body, NoteVaultSection, .body, WidgetListSection, .ordered, WidgetOptions (+1 more)

### Community 30 - "Recorder"
Cohesion: 0.13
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

### Community 39 - "Design.swift"
Cohesion: 0.12
Nodes (4): AdaptiveLabelStyle, DS, HoverGrow, .body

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
Cohesion: 0.22
Nodes (3): FakeModel, .isLoadedNow, ModelHostTests

### Community 45 - "NookTimer"
Cohesion: 0.06
Nodes (23): .body, FocusDND, FocusLog, Entry, .folder, .today, .todayMinutes, FocusRounds (+15 more)

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.12
Nodes (14): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, name, on (+6 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "StatusItems.swift"
Cohesion: 0.11
Nodes (16): AudioToolbox, CoreAudio, CoreWLAN, Wav, .body, .body, BatteryBadge, .body (+8 more)

### Community 49 - "SettingsScreen"
Cohesion: 0.17
Nodes (3): Page, SettingsScreen, TestActions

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
Cohesion: 0.08
Nodes (7): NotchGeometry, .summary, FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain, .screenFrame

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
Cohesion: 0.10
Nodes (23): .body, ClosedNotch, .musicEars, .musicShared, .rightEar, .timerEars, CoverArt, .body (+15 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "Leftovers"
Cohesion: 0.15
Nodes (5): Leftovers, Item, Scan, Mover, .realBundleURL

### Community 74 - "ClipboardHistory"
Cohesion: 0.11
Nodes (8): ClipboardHistory, Clip, NookData, .folder, ClipboardCard, .body, ClipRow, .body

### Community 76 - "os"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

### Community 77 - "ModelHost"
Cohesion: 0.11
Nodes (14): Adding things, Architecture, Checks, Known gaps, Layers, Rules that keep it healthy, Training, HostedModel (+6 more)

### Community 78 - "GlowView"
Cohesion: 0.16
Nodes (9): GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion, .sparkWidth (+1 more)

### Community 79 - "BarsView"
Cohesion: 0.18
Nodes (4): BreathingGlow, MusicBars, BarsView, .intrinsicContentSize

### Community 80 - "write"
Cohesion: 0.13
Nodes (15): jobs, judge, write, needs, runs-on, timeout-minutes, mode, flag (+7 more)

### Community 81 - "NextMeeting"
Cohesion: 0.11
Nodes (7): .content, NextMeeting, Access, denied, granted, unknown, Meeting

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "Command"
Cohesion: 0.29
Nodes (6): Command, next, pause, play, previous, toggle

### Community 84 - "with"
Cohesion: 0.06
Nodes (44): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+36 more)

### Community 85 - "inputs"
Cohesion: 0.11
Nodes (18): default, description, required, default, description, required, extra_run, extra_run2 (+10 more)

### Community 86 - "Foundation"
Cohesion: 0.11
Nodes (8): Combine, EventKit, Foundation, IOKit.ps, NoteMirror, .lastWrite, .url, UpdateCheck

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

### Community 91 - "FolderWatch"
Cohesion: 0.14
Nodes (4): FolderWatch, ScreenshotShelf, .folder, XAttr

### Community 92 - "with"
Cohesion: 0.21
Nodes (12): steps, if, name, run, uses, with, key, merge-multiple (+4 more)

### Community 93 - "MenusTab"
Cohesion: 0.22
Nodes (7): MenuRow, .body, MenusTab, .header, .itemList, .results, .searchField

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
Cohesion: 0.14
Nodes (6): FocusLogWidget, .body, .list, .body, WidgetHeader, .body

### Community 106 - "View"
Cohesion: 0.11
Nodes (18): AVFoundation, PageHeader, .body, Panel, Token, .body, View, MainView (+10 more)

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "SwiftUI"
Cohesion: 0.18
Nodes (4): LevelEar, .body, ServiceManagement, SwiftUI

### Community 110 - "DictationWidget"
Cohesion: 0.15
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

### Community 116 - "CalendarWidget"
Cohesion: 0.27
Nodes (3): CalendarWidget, .body, .calendar

### Community 120 - "ControlCard"
Cohesion: 0.15
Nodes (15): ControlCard, ControlsPanel, .bluetooth, .body, .power, .sound, .wifi, .wifiIcon (+7 more)

### Community 122 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 125 - "Kind"
Cohesion: 0.21
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "WeatherReader"
Cohesion: 0.18
Nodes (6): WeatherReader, .fahrenheit, Report, WeatherWidget, .body, .pickPlace

### Community 127 - "WidgetSettings"
Cohesion: 0.17
Nodes (14): WidgetSettings, .calendarDots, .capture, CaptureTarget, appleNotes, .id, obsidian, .title (+6 more)

### Community 130 - "NookCommand"
Cohesion: 0.18
Nodes (9): Apps, NookCommand, focus, music, .notice, open, stopTimer, timer (+1 more)

### Community 131 - "Updater"
Cohesion: 0.07
Nodes (22): UpdateRow, .body, .detail, .title, Updater, .automatic, Build, .currentBuild (+14 more)

### Community 132 - "NookNotes"
Cohesion: 0.13
Nodes (17): NookNotes, .note, .openCount, Saved, Todo, NoteCard, .body, NoteEditor (+9 more)

### Community 133 - "FocusLength"
Cohesion: 0.29
Nodes (7): FocusLength, .id, long, .rest, short, .title, .work

### Community 134 - "Palette"
Cohesion: 0.15
Nodes (4): divider(), LevelMeter, matchSystemBars(), Palette

### Community 137 - "House UI checklist"
Cohesion: 0.12
Nodes (13): FlowRow, hangQuote(), Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched), One component system, every state, The rules (+5 more)

### Community 138 - "FeatureSettings"
Cohesion: 0.09
Nodes (16): Features, FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder (+8 more)

### Community 139 - "RecordButton"
Cohesion: 0.16
Nodes (8): RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING, Spring

### Community 140 - "Holder"
Cohesion: 0.20
Nodes (3): AppKitGlass, Holder, .isFlipped

### Community 141 - ".body"
Cohesion: 0.20
Nodes (3): Permissions, .micStatus, .body

### Community 142 - "Accent"
Cohesion: 0.09
Nodes (22): Accent, blue, .color, custom, graphite, green, .id, orange (+14 more)

### Community 143 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 144 - "AppKit"
Cohesion: 0.18
Nodes (5): AppKit, ApplicationServices, Haptics, Actuator, Security

### Community 145 - "WidgetHeader"
Cohesion: 0.36
Nodes (3): WorldClockWidget, .addMenu, .body

### Community 146 - "GlassFill"
Cohesion: 0.11
Nodes (16): NotchShape, .animatableData, BottomRounded, FrostedBlur, GlassFill, .body, .edgeLight, .k (+8 more)

### Community 148 - "FileTray"
Cohesion: 0.19
Nodes (10): FileTray, Item, FilesCard, .body, .dropHint, FileTile, .body, TrayTab (+2 more)

### Community 149 - ".shootNotch"
Cohesion: 0.15
Nodes (4): BatteryMonitor, BatteryState, .detail, .symbol

### Community 150 - "NotchTabs.swift"
Cohesion: 0.13
Nodes (29): ExtrasOptions, .body, AccentSwatches, .body, ClosedOptions, .body, ClosedPreview, EarPicker (+21 more)

### Community 152 - "BrightnessKeys"
Cohesion: 0.18
Nodes (3): BrightnessKeys, Screen, .builtIn

### Community 154 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 155 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 156 - ".deliver"
Cohesion: 0.23
Nodes (3): NookField, .question, .body

### Community 157 - "CaseIterable"
Cohesion: 0.08
Nodes (25): Page, dictate, history, .icon, .id, settings, snippets, words (+17 more)

### Community 158 - "DictationFormatterTests"
Cohesion: 0.26
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 159 - "DictationText"
Cohesion: 0.17
Nodes (5): DictationText, LLMCheck, LiveTextTests, FormatterNamesTests, XCTest

### Community 161 - "Snippets"
Cohesion: 0.31
Nodes (3): Snippets, Entry, SnippetsTests

### Community 162 - "SettingsTab"
Cohesion: 0.24
Nodes (4): LevelBar, .body, SettingsTab, .body

### Community 163 - "DiscordWidget"
Cohesion: 0.23
Nodes (6): DiscordKeys, .appURL, .running, DiscordWidget, .body, .count

### Community 164 - ".body"
Cohesion: 0.22
Nodes (4): .widgetSizes, .body, .body, .body

### Community 165 - "NowPlaying"
Cohesion: 0.18
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 166 - "HapticStrength"
Cohesion: 0.33
Nodes (6): HapticStrength, .id, light, medium, strong, .title

### Community 167 - "WidgetSize"
Cohesion: 0.17
Nodes (10): CoreGraphics, WidgetSize, .factor, .id, large, .letter, medium, .next (+2 more)

### Community 168 - "SetupCard"
Cohesion: 0.15
Nodes (9): TimeLeft, .textModelStatus, SetupCard, .allSet, .doneCount, .downloadFraction, .modelDetail, StepRow (+1 more)

### Community 169 - "publish-text-model.yml"
Cohesion: 0.14
Nodes (12): env, TAG, TRAIN_RUN, jobs, publish, name, permissions, actions (+4 more)

### Community 170 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 172 - "WidgetBoardView"
Cohesion: 0.23
Nodes (8): EditStrip, TileDrop, WidgetBoardView, .addButton, .body, .emptyBoard, WidgetTile, UniformTypeIdentifiers

### Community 173 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 174 - "WidgetHost"
Cohesion: 0.31
Nodes (5): WidgetHost, dock, .gap, notch, WidgetView

### Community 175 - "EngineError"
Cohesion: 0.29
Nodes (7): EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed

### Community 176 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

### Community 177 - "WidgetBoard"
Cohesion: 0.29
Nodes (3): WidgetBoard, .available, .file

### Community 178 - ".applicationDidFinishLaunching"
Cohesion: 0.15
Nodes (4): LoginItem, .isOn, MicWatcher, Demo

### Community 180 - "MusicSides"
Cohesion: 0.29
Nodes (7): MusicSides, brief, .detail, .id, share, takeOver, .title

### Community 181 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 183 - "Pane"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

### Community 184 - "StatusStrip"
Cohesion: 0.33
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 185 - "Track"
Cohesion: 0.24
Nodes (4): ImageIO, .body, Track, trackTime()

### Community 186 - "VisualEffect"
Cohesion: 0.43
Nodes (3): .body, .body, VisualEffect

### Community 187 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 189 - "Preferred"
Cohesion: 0.33
Nodes (5): Preferred, .id, spotify, system, .title

### Community 190 - "Command"
Cohesion: 0.29
Nodes (6): Command, next, pause, play, previous, toggle

## Knowledge Gaps
- **533 isolated node(s):** `idle`, `recording`, `working`, `.isRecording`, `.screenshotShelf` (+528 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1197 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **40 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `Hotkey`, `NookNotes`, `WidgetHeader`, `View`, `NookTimer`, `DictationWidget`, `Phase`, `.applicationDidFinishLaunching`, `AppDelegate`, `DictateTab`, `.shootNotch`, `NotchPanel`, `ModelStore`, `.deliver`, `.shootNotch`, `Recorder`, `DictationText`?**
  _High betweenness centrality (0.101) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `idle`, `recording`, `working` to the rest of the system?**
  _533 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `String` be split into smaller, more focused modules?**
  _Cohesion score 0.12121212121212122 - nodes in this community are weakly interconnected._
- **Why does `AppKit` connect `AppKit` to `NookCommand`, `MessagesReader`, `NookNotes`, `NookDriver.swift`, `GlassFill`, `FileTray`, `CardLabel`, `NotchTabs.swift`, `OtherCopies`, `DictationText`, `Hotkey`, `PillModel`, `WidgetSize`, `Design.swift`, `WidgetBoardView`, `NookTimer`, `StatusItems.swift`, `.applicationDidFinishLaunching`, `MenuReader`, `Motion`, `Track`, `NotchPanel`, `.shootNotch`, `SpotifyReader`, `FakePlayer.swift`, `NotchView.swift`, `Leftovers`, `ClipboardHistory`, `Foundation`, `MenusTab`, `.body`, `SwiftUI`, `DictationWidget`, `AppSettings`?**
  _High betweenness centrality (0.082) - this node is a cross-community bridge._
- **Should `WidgetKind` be split into smaller, more focused modules?**
  _Cohesion score 0.09090909090909091 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `Hotkey`, `Recorder.kt`, `.render`, `Palette`, `Engine`, `MainActivity.kt`, `DictationScreen`, `Mics`, `TextTask`?**
  _High betweenness centrality (0.069) - this node is a cross-community bridge._