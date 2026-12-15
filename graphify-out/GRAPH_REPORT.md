# Graph Report - dictation-app  (2026-12-15)

## Corpus Check
- 159 files · ~128,957 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 3193 nodes · 6353 edges · 178 communities (138 shown, 40 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 477 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `7e56913e`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- String
- WidgetKind
- MessagesReader
- DictationFormatter
- steps
- write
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
- .runMic
- Test
- CardLabel
- NotchSettings
- steps
- Engine
- with
- ModelStore
- AppDelegate
- ScreenshotTest.kt
- Mic
- Recorder
- String
- HistoryEntry
- Recorder.kt
- PillModel
- MenusTab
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
- NotchGeometry
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- OpenDelay
- SetupCard
- NotchPanel
- Dictation for Mac
- Package.swift
- PillPanel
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
- TextTask
- os
- LockedFlag
- GlowView
- BarsView
- ControlCard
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
- FlowLayout
- Motion
- with
- with
- build.yml
- jobs
- WidgetHeader
- .render
- publish
- Snippets
- on
- Engine
- .swiftlint.yml
- env
- PageHeader
- .refresh
- env
- ControlsPanel
- .isRequest
- AppKit
- AppSettings
- test_helper.py
- Ear
- SettingsScreen
- DictationScreen
- SettingsPage
- .fix
- Kind
- WeatherReader
- ClosedNotch
- API
- Updater
- NookNotes
- FocusLength
- .entries
- StatusStrip
- DiscordWidget
- HotkeyChoice
- State
- Palette
- CalendarWidget
- Permissions
- Accent
- Phase
- Haptics
- WidgetHeader
- GlassFill
- RecorderError
- .shootNotch
- NotchTabs.swift
- CleanupGuardTests
- Mover
- .save
- GlowStrength
- API
- OtherCopies
- Style
- DictationText
- Hotkey
- SetupCard
- DictationPlace
- SettingsTab
- .tail
- NowPlaying
- MusicSides
- Pane
- Tone
- publish-text-model.yml
- tag
- OpenStyle
- Access
- env
- FakePlayer.swift
- .write
- Status

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 97 edges
2. `NotchModel` - 57 edges
3. `WidgetKind` - 41 edges
4. `DictationScreen` - 38 edges
5. `MainActivity` - 38 edges
6. `ModelStore` - 38 edges
7. `Dictator` - 38 edges
8. `NowPlaying` - 37 edges
9. `LLM` - 36 edges
10. `MenuReader` - 35 edges

## Surprising Connections (you probably didn't know these)
- `Known gaps` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `One component system, every state` --references--> `Panel`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Components.swift
- `House UI checklist` --references--> `Type`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `Layers` --references--> `SettingsTab`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/SettingsTab.swift

## Import Cycles
- None detected.

## Communities (178 total, 40 thin omitted)

### Community 0 - "String"
Cohesion: 0.18
Nodes (7): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry

### Community 1 - "WidgetKind"
Cohesion: 0.05
Nodes (42): CoreGraphics, .body, WidgetBoard, .available, .file, EditStrip, .body, TileDrop (+34 more)

### Community 2 - "MessagesReader"
Cohesion: 0.08
Nodes (14): MessagesReader, Access, granted, needed, unknown, .folder, Message, MessagesWidget (+6 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "write"
Cohesion: 0.13
Nodes (15): jobs, judge, write, needs, runs-on, timeout-minutes, mode, flag (+7 more)

### Community 6 - "SystemControls"
Cohesion: 0.15
Nodes (6): .sound, SystemControls, .canSetBluetooth, Device, .id, Output

### Community 8 - "Ui.kt"
Cohesion: 0.06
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

### Community 15 - "MainActivity"
Cohesion: 0.10
Nodes (3): Actions, MainActivity, Listener

### Community 16 - "Equatable"
Cohesion: 0.08
Nodes (25): DictationFormatter, Command, Config, Kind, dash, join, mark, newline (+17 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (40): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+32 more)

### Community 18 - "LLM"
Cohesion: 0.10
Nodes (9): Darwin, LLM, .hasModel, .hostName, .isLoaded, .isLoadedNow, .modelURL, .residentBytes (+1 more)

### Community 20 - "Test"
Cohesion: 0.07
Nodes (10): CommonWords, NameFixer, Piece, WordLearner, Suggestion, CleanupGuardTest, HistoryToolsTest, NameFixerTest (+2 more)

### Community 21 - "CardLabel"
Cohesion: 0.12
Nodes (20): BatteryCard, .body, CardLabel, .body, ControlButton, .body, HomeTab, MeetingCard (+12 more)

### Community 22 - "NotchSettings"
Cohesion: 0.07
Nodes (28): NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch, .glassOpacity, .haptics (+20 more)

### Community 23 - "steps"
Cohesion: 0.23
Nodes (16): steps, steps, steps, steps, continue-on-error, id, if, name (+8 more)

### Community 24 - "Engine"
Cohesion: 0.12
Nodes (13): Engine, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed (+5 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.14
Nodes (9): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+1 more)

### Community 27 - "AppDelegate"
Cohesion: 0.10
Nodes (3): AppDelegate, LoginItem, .isOn

### Community 29 - "Mic"
Cohesion: 0.18
Nodes (4): AudioToolbox, Mic, Mics, MicWatcher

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
Cohesion: 0.06
Nodes (14): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, Recorder (+6 more)

### Community 34 - "PillModel"
Cohesion: 0.10
Nodes (19): .body, .leftEar, PillModel, Phase, hidden, listening, message, working (+11 more)

### Community 35 - "MenusTab"
Cohesion: 0.19
Nodes (8): MenuRow, .body, MenusTab, .body, .header, .itemList, .results, .searchField

### Community 36 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 37 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "Task"
Cohesion: 0.13
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 39 - "CGFloat"
Cohesion: 0.12
Nodes (5): AdaptiveLabelStyle, DS, HoverGrow, View, .body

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
Cohesion: 0.14
Nodes (9): NookTimer, .isActive, .isRunning, Kind, focus, .icon, rest, timer (+1 more)

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.12
Nodes (14): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, name, on (+6 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "StatusItems.swift"
Cohesion: 0.17
Nodes (7): CoreAudio, CoreWLAN, IOBluetooth, .body, BluetoothGlyph, .body, StatusButtonStyle

### Community 50 - "DictateTab"
Cohesion: 0.16
Nodes (8): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount, Tip, .body

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.16
Nodes (4): MenuItem, MenuReader, .query, TopMenu

### Community 53 - "NotchModel"
Cohesion: 0.06
Nodes (28): NotchModel, .earWidth, Flash, charging, lowBattery, newMessage, timerDone, .sharesMusic (+20 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 56 - "SetupCard"
Cohesion: 0.13
Nodes (14): MainView, .body, Page, dictate, history, .icon, .id, settings (+6 more)

### Community 57 - "NotchPanel"
Cohesion: 0.09
Nodes (5): FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain, .screenFrame

### Community 60 - "PillPanel"
Cohesion: 0.27
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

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
Cohesion: 0.13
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
Cohesion: 0.11
Nodes (18): .body, .rightEar, CoverArt, .body, EarView, .body, .shown, EarWidthKey (+10 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "Leftovers"
Cohesion: 0.27
Nodes (3): Leftovers, Item, Scan

### Community 74 - "ClipboardHistory"
Cohesion: 0.06
Nodes (33): ClipboardHistory, Clip, FileTray, Item, NookData, .folder, ClipboardCard, .body (+25 more)

### Community 75 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 76 - "os"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

### Community 77 - "LockedFlag"
Cohesion: 0.20
Nodes (8): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value

### Community 78 - "GlowView"
Cohesion: 0.16
Nodes (9): GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion, .sparkWidth (+1 more)

### Community 79 - "BarsView"
Cohesion: 0.21
Nodes (3): BreathingGlow, BarsView, .intrinsicContentSize

### Community 80 - "ControlCard"
Cohesion: 0.24
Nodes (8): ControlCard, DeviceRow, .body, OutputRow, .body, PaneLink, .body, RowButtonStyle

### Community 81 - "NextMeeting"
Cohesion: 0.13
Nodes (3): .content, NextMeeting, Meeting

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "Command"
Cohesion: 0.14
Nodes (12): Command, next, pause, play, previous, toggle, Command, next (+4 more)

### Community 84 - "with"
Cohesion: 0.06
Nodes (44): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+36 more)

### Community 85 - "inputs"
Cohesion: 0.11
Nodes (18): default, description, required, default, description, required, extra_run, extra_run2 (+10 more)

### Community 86 - "Foundation"
Cohesion: 0.10
Nodes (6): Combine, EventKit, Foundation, IOKit.ps, Demo, UpdateCheck

### Community 87 - "rewrite-train.yml"
Cohesion: 0.13
Nodes (14): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, name, on (+6 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "json"
Cohesion: 0.26
Nodes (8): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request()

### Community 92 - "Motion"
Cohesion: 0.12
Nodes (15): MenuBarHider, .isHidden, Motion, bars, breathe, .detail, .glows, .id (+7 more)

### Community 93 - "with"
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

### Community 97 - "WidgetHeader"
Cohesion: 0.20
Nodes (7): DiscordWidget, .appURL, .body, .count, .body, WidgetHeader, .body

### Community 98 - ".render"
Cohesion: 0.29
Nodes (5): History, Entry, HistoryActivity, dp(), rounded()

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "Snippets"
Cohesion: 0.35
Nodes (3): Snippets, Entry, SnippetsTests

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 102 - "Engine"
Cohesion: 0.15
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

### Community 106 - ".refresh"
Cohesion: 0.19
Nodes (7): ClockText, .body, .body, SystemStatus, .macOSMajor, WiFiBars, .body

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "ControlsPanel"
Cohesion: 0.25
Nodes (6): ControlsPanel, .bluetooth, .body, .power, .wifi, .wifiIcon

### Community 110 - "AppKit"
Cohesion: 0.08
Nodes (16): AppKit, ApplicationServices, MirrorCard, .body, DictationWidget, .body, .last, .status (+8 more)

### Community 111 - "AppSettings"
Cohesion: 0.11
Nodes (17): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+9 more)

### Community 112 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 120 - "SettingsPage"
Cohesion: 0.09
Nodes (21): SettingsPage, closed, dictation, general, home, menuBar, notch, tabs (+13 more)

### Community 125 - "Kind"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "WeatherReader"
Cohesion: 0.18
Nodes (6): WeatherReader, .fahrenheit, Report, WeatherWidget, .body, .pickPlace

### Community 127 - "ClosedNotch"
Cohesion: 0.22
Nodes (8): .keySymbol, ClosedNotch, .musicEars, .musicShared, .peek, .timerEars, KeyCap, .body

### Community 130 - "API"
Cohesion: 0.15
Nodes (7): API, LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

### Community 131 - "Updater"
Cohesion: 0.07
Nodes (24): UpdateRow, .body, .detail, .title, .body, Updater, .automatic, Build (+16 more)

### Community 132 - "NookNotes"
Cohesion: 0.13
Nodes (17): NookNotes, .note, .openCount, Saved, Todo, NoteCard, NoteEditor, .body (+9 more)

### Community 133 - "FocusLength"
Cohesion: 0.29
Nodes (7): FocusLength, .id, long, .rest, short, .title, .work

### Community 135 - "StatusStrip"
Cohesion: 0.33
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 137 - "HotkeyChoice"
Cohesion: 0.14
Nodes (10): HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode, .label, rightCommand (+2 more)

### Community 138 - "State"
Cohesion: 0.33
Nodes (5): State, downloading, failed, missing, ready

### Community 139 - "Palette"
Cohesion: 0.06
Nodes (22): divider(), FlowRow, hangQuote(), LevelMeter, matchSystemBars(), Palette, RecordButton, Mode (+14 more)

### Community 140 - "CalendarWidget"
Cohesion: 0.27
Nodes (3): CalendarWidget, .body, .calendar

### Community 141 - "Permissions"
Cohesion: 0.18
Nodes (3): Permissions, .micStatus, .body

### Community 142 - "Accent"
Cohesion: 0.12
Nodes (16): Accent, blue, .color, custom, graphite, green, .id, orange (+8 more)

### Community 143 - "Phase"
Cohesion: 0.29
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 145 - "WidgetHeader"
Cohesion: 0.31
Nodes (3): WorldClockWidget, .addMenu, .body

### Community 146 - "GlassFill"
Cohesion: 0.05
Nodes (24): NotchShape, .animatableData, AppKitGlass, BottomRounded, FrostedBlur, .body, GlassFill, .body (+16 more)

### Community 148 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 149 - ".shootNotch"
Cohesion: 0.13
Nodes (4): BatteryMonitor, BatteryState, .detail, .symbol

### Community 150 - "NotchTabs.swift"
Cohesion: 0.14
Nodes (22): AccentSwatches, .body, ClosedOptions, .body, ClosedPreview, EarPicker, .body, GeneralOptions (+14 more)

### Community 153 - ".save"
Cohesion: 0.27
Nodes (5): done, Capture, CaptureWidget, .body, .status

### Community 154 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 158 - "Style"
Cohesion: 0.33
Nodes (6): Style, black, .detail, glass, .id, .title

### Community 159 - "DictationText"
Cohesion: 0.21
Nodes (3): DictationText, LLMCheck, XCTest

### Community 161 - "SetupCard"
Cohesion: 0.13
Nodes (12): AVFoundation, Layers, NotchDictationTab, .body, SetupCard, .allSet, .doneCount, .downloadFraction (+4 more)

### Community 162 - "DictationPlace"
Cohesion: 0.29
Nodes (7): DictationPlace, bottom, .detail, .id, notch, pointer, .title

### Community 163 - "SettingsTab"
Cohesion: 0.17
Nodes (7): TimeLeft, LevelBar, .body, SettingsTab, .body, .textModelStatus, .modelDetail

### Community 164 - ".tail"
Cohesion: 0.22
Nodes (3): LiveText, LiveTextTests, FormatterNamesTests

### Community 165 - "NowPlaying"
Cohesion: 0.09
Nodes (14): ImageIO, .body, NowPlaying, .available, .framework, .isPlaying, Preferred, .id (+6 more)

### Community 166 - "MusicSides"
Cohesion: 0.29
Nodes (7): MusicSides, brief, .detail, .id, share, takeOver, .title

### Community 167 - "Pane"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

### Community 168 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 169 - "publish-text-model.yml"
Cohesion: 0.14
Nodes (12): env, TAG, TRAIN_RUN, jobs, publish, name, permissions, actions (+4 more)

### Community 170 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 171 - "OpenStyle"
Cohesion: 0.33
Nodes (6): OpenStyle, .detail, hover, .id, peek, .title

### Community 172 - "Access"
Cohesion: 0.40
Nodes (4): Access, denied, granted, unknown

### Community 173 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 176 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

## Knowledge Gaps
- **497 isolated node(s):** `home`, `menus`, `tray`, `dictation`, `settings` (+492 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1129 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **40 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `Hotkey`, `AppKit`, `Phase`, `NotchGeometry`, `DictateTab`, `.shootNotch`, `SetupCard`, `ModelStore`, `AppDelegate`, `PillPanel`, `.shootNotch`, `Recorder`, `DictationText`?**
  _High betweenness centrality (0.111) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchSettings` (e.g. with `.init()` and `.startReaders()`) actually correct?**
  _`NotchSettings` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `home`, `menus`, `tray` to the rest of the system?**
  _497 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `WidgetKind` be split into smaller, more focused modules?**
  _Cohesion score 0.053075396825396824 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `Hotkey`, `Recorder.kt`, `.render`, `Engine`, `MainActivity.kt`, `Palette`, `TextTask`, `DictationScreen`?**
  _High betweenness centrality (0.077) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **Should `MessagesReader` be split into smaller, more focused modules?**
  _Cohesion score 0.08130081300813008 - nodes in this community are weakly interconnected._