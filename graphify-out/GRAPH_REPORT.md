# Graph Report - dictation-app  (2026-12-15)

## Corpus Check
- 151 files · ~127,639 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 3194 nodes · 6282 edges · 189 communities (141 shown, 48 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 444 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `7f138f9e`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- String
- HotkeyChoice
- DictationScreen
- DictationFormatter
- steps
- DockView
- SystemControls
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
- HistoryEntry
- Recorder.kt
- PillModel
- ModelHost
- NotchMotion
- steps
- Task
- DS
- graph.yml
- build-engine.sh
- .missingNumbers
- dictllm.c
- FakeModel
- NookTimer
- rewrite-retry-eval.yml
- steps
- AVFoundation
- .shootNotch
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- OpenDelay
- SetupCard
- NotchPanel
- Nook for Mac
- Package.swift
- BatteryState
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
- teacher
- ClipboardHistory
- TextTask
- os
- DockModel
- GlowView
- House UI checklist
- FileTray
- NextMeeting
- like_eval.py
- Command
- with
- inputs
- DictationText
- rewrite-train.yml
- gen_rewrites.py
- json
- Dictator
- SettingsTab
- Motion
- TextModel
- with
- build.yml
- jobs
- RecorderError
- .render
- publish
- CleanupGuard
- on
- Engine
- .swiftlint.yml
- env
- .body
- .body
- env
- Mics
- .isRequest
- AppKit
- AppSettings
- test_helper.py
- Ear
- SettingsScreen
- CaseIterable
- DockHider
- DockSettings
- StripView
- NotchGeometry
- DictationFormatterTests
- Updater
- ToolsTab.swift
- BarsView
- StatusStrip
- Type
- Tone
- .entries
- HistoryTools.kt
- Palette
- PlacedGlass
- .body
- Accent
- Phase
- Haptics
- FlowLayout
- GlassFill
- Catcher
- Page
- Tab
- NotchTabs.swift
- publish-text-model.yml
- ControlCard
- GlowStrength
- .format
- CameraView
- API
- Track
- tag
- Mic
- DockIcons
- .fix
- Palette
- SidebarFooter
- Snippets
- TextTasksTest
- NowPlaying
- Identifiable
- Pane
- Kind
- TrayTab.swift
- Kind
- env
- TextWatcher
- train
- DictationPlace
- VisualEffect
- Listener
- XCTestCase
- Snippets
- DockIcon
- Preferred
- Command
- publish-look
- build-llm.sh
- .write
- bundle.sh

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 95 edges
2. `NotchModel` - 56 edges
3. `MainActivity` - 38 edges
4. `DictationScreen` - 38 edges
5. `ModelStore` - 38 edges
6. `Dictator` - 37 edges
7. `NowPlaying` - 36 edges
8. `LLM` - 36 edges
9. `MenuReader` - 35 edges
10. `AppSettings` - 34 edges

## Surprising Connections (you probably didn't know these)
- `One component system, every state` --references--> `Panel`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Components.swift
- `House UI checklist` --references--> `Type`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `Palette`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `RecordButton`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `One component system, every state` --references--> `RecordButton`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (189 total, 48 thin omitted)

### Community 0 - "String"
Cohesion: 0.22
Nodes (5): .body, CommonWords, WordLearner, Suggestion, .entry

### Community 1 - "HotkeyChoice"
Cohesion: 0.09
Nodes (12): Notes for Copilot, Hotkey, HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode (+4 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "DockView"
Cohesion: 0.15
Nodes (14): DockTrash, .body, DockView, .body, .divider, .side, Slot, app (+6 more)

### Community 6 - "SystemControls"
Cohesion: 0.13
Nodes (6): .body, SystemControls, .canSetBluetooth, Device, .id, Output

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

### Community 16 - "DictationFormatter"
Cohesion: 0.18
Nodes (10): DictationFormatter, Piece, dash, join, lineBreak, mark, open, word (+2 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (39): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+31 more)

### Community 18 - "LLM"
Cohesion: 0.09
Nodes (14): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, LLMError, .errorDescription (+6 more)

### Community 19 - "DiscordControl"
Cohesion: 0.09
Nodes (11): ApplicationServices, AppWindows, Window, DiscordControl, DockBadges, Inserter, .hasAccessibility, Outcome (+3 more)

### Community 20 - "Test"
Cohesion: 0.07
Nodes (10): CommonWords, NameFixer, Piece, WordLearner, Suggestion, CleanupGuardTest, HistoryToolsTest, NameFixerTest (+2 more)

### Community 21 - "View"
Cohesion: 0.09
Nodes (27): BatteryCard, .body, CardLabel, .body, ControlButton, .body, HomeTab, .body (+19 more)

### Community 22 - "NotchSettings"
Cohesion: 0.06
Nodes (31): NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch, .glassOpacity, .haptics (+23 more)

### Community 23 - "steps"
Cohesion: 0.23
Nodes (16): steps, steps, steps, steps, continue-on-error, id, if, name (+8 more)

### Community 24 - "Engine"
Cohesion: 0.11
Nodes (13): Engine, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed (+5 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (15): .lastRecordingURL, .url, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL (+7 more)

### Community 27 - "AppDelegate"
Cohesion: 0.05
Nodes (10): AppDelegate, LoginItem, .isOn, MicWatcher, Leftovers, Item, Scan, Mover (+2 more)

### Community 29 - "DockController"
Cohesion: 0.15
Nodes (7): DockController, .screen, State, .menuOpen, DockPanel, .canBecomeKey, .canBecomeMain

### Community 30 - "Recorder"
Cohesion: 0.12
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "String"
Cohesion: 0.13
Nodes (8): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty, CleanupGuardTests

### Community 32 - "HistoryEntry"
Cohesion: 0.05
Nodes (19): History, .stats, HistoryEntry, .item, HistoryRow, .body, .meta, .split (+11 more)

### Community 33 - "Recorder.kt"
Cohesion: 0.11
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "PillModel"
Cohesion: 0.07
Nodes (27): .body, .keySymbol, ClosedNotch, .leftEar, .musicEars, .musicShared, .peek, .timerEars (+19 more)

### Community 35 - "ModelHost"
Cohesion: 0.10
Nodes (15): Adding things, Architecture, Checks, Known gaps, Layers, Rules that keep it healthy, Training, WordsTab (+7 more)

### Community 36 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 37 - "steps"
Cohesion: 0.07
Nodes (26): runs-on, steps, env, BUILD, GH_REPO, GH_TOKEN, RUN_ID, jobs (+18 more)

### Community 38 - "Task"
Cohesion: 0.13
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "FakeModel"
Cohesion: 0.23
Nodes (3): FakeModel, .isLoadedNow, ModelHostTests

### Community 45 - "NookTimer"
Cohesion: 0.12
Nodes (13): .rightEar, TimerText, .body, NookTimer, .isActive, .isRunning, Kind, focus (+5 more)

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "AVFoundation"
Cohesion: 0.18
Nodes (7): AudioToolbox, AVFoundation, CoreAudio, CoreWLAN, IOBluetooth, Tip, .body

### Community 49 - ".shootNotch"
Cohesion: 0.17
Nodes (6): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens

### Community 50 - "DictateTab"
Cohesion: 0.19
Nodes (6): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.08
Nodes (17): MenuItem, MenuReader, .query, Status, loading, noAccess, noMenus, ready (+9 more)

### Community 53 - "NotchModel"
Cohesion: 0.08
Nodes (15): NotchModel, .earWidth, Flash, charging, lowBattery, timerDone, .sharesMusic, .showsEars (+7 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 56 - "SetupCard"
Cohesion: 0.16
Nodes (9): TimeLeft, .textModelStatus, SetupCard, .allSet, .doneCount, .downloadFraction, .modelDetail, StepRow (+1 more)

### Community 57 - "NotchPanel"
Cohesion: 0.08
Nodes (7): FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain, NotchRoot, .flare, .radius

### Community 60 - "BatteryState"
Cohesion: 0.14
Nodes (6): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol, .body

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
Cohesion: 0.16
Nodes (10): .background, .body, CoverArt, .body, EarWidthKey, NotchChips, NotchStyle, OpenNotch (+2 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "teacher"
Cohesion: 0.12
Nodes (18): name, runs-on, strategy, timeout-minutes, baselines, teacher, model, shard (+10 more)

### Community 74 - "ClipboardHistory"
Cohesion: 0.12
Nodes (7): ClipboardHistory, Clip, NookData, .folder, .body, ClipRow, .body

### Community 75 - "TextTask"
Cohesion: 0.13
Nodes (12): RewriteCheck, TextTask, CASUAL, CLEANUP, FORMAL, FRIENDLY, INSTRUCT, KEYPOINTS (+4 more)

### Community 76 - "os"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

### Community 77 - "DockModel"
Cohesion: 0.17
Nodes (4): DockModel, Item, .trashURL, .slots

### Community 78 - "GlowView"
Cohesion: 0.16
Nodes (9): GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion, .sparkWidth (+1 more)

### Community 79 - "House UI checklist"
Cohesion: 0.13
Nodes (12): divider(), FlowRow, hangQuote(), LevelMeter, Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched) (+4 more)

### Community 80 - "FileTray"
Cohesion: 0.24
Nodes (5): FileTray, Item, .body, FileTile, .body

### Community 81 - "NextMeeting"
Cohesion: 0.15
Nodes (6): NextMeeting, Access, denied, granted, unknown, Meeting

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "Command"
Cohesion: 0.22
Nodes (6): Command, next, pause, play, previous, toggle

### Community 84 - "with"
Cohesion: 0.14
Nodes (20): steps, RESUME, continue-on-error, env, if, name, run, timeout-minutes (+12 more)

### Community 85 - "inputs"
Cohesion: 0.11
Nodes (18): default, description, required, default, description, required, extra_run, extra_run2 (+10 more)

### Community 86 - "DictationText"
Cohesion: 0.12
Nodes (5): DictationText, Foundation, LLMCheck, Demo, XCTest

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
Cohesion: 0.12
Nodes (4): Dictator, PillPanel, .canBecomeKey, .canBecomeMain

### Community 91 - "SettingsTab"
Cohesion: 0.33
Nodes (3): LevelBar, .body, SettingsTab

### Community 92 - "Motion"
Cohesion: 0.14
Nodes (13): MenuBarHider, .isHidden, Motion, bars, breathe, .detail, .glows, .id (+5 more)

### Community 94 - "with"
Cohesion: 0.25
Nodes (8): with, distribution, gradle-version, if-no-files-found, java-version, key, name, path

### Community 95 - "build.yml"
Cohesion: 0.29
Nodes (5): concurrency, cancel-in-progress, group, name, build-android.sh script

### Community 96 - "jobs"
Cohesion: 0.29
Nodes (7): runs-on, timeout-minutes, jobs, build, text-helper, runs-on, timeout-minutes

### Community 97 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 98 - ".render"
Cohesion: 0.22
Nodes (5): History, Entry, HistoryActivity, dp(), rounded()

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "CleanupGuard"
Cohesion: 0.20
Nodes (7): CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL, EMPTY

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 102 - "Engine"
Cohesion: 0.14
Nodes (3): Download, Engine, Result

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - ".body"
Cohesion: 0.27
Nodes (7): PageHeader, .body, Panel, Token, .body, .body, .body

### Community 106 - ".body"
Cohesion: 0.11
Nodes (9): .body, BluetoothGlyph, .body, StatusButtonStyle, .body, SystemStatus, .macOSMajor, WiFiBars (+1 more)

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 110 - "AppKit"
Cohesion: 0.15
Nodes (5): AppKit, Combine, EventKit, ServiceManagement, SwiftUI

### Community 111 - "AppSettings"
Cohesion: 0.11
Nodes (17): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+9 more)

### Community 112 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 116 - "SettingsScreen"
Cohesion: 0.16
Nodes (3): Page, SettingsScreen, TestActions

### Community 120 - "CaseIterable"
Cohesion: 0.17
Nodes (11): SettingsPage, closed, dictation, dock, general, home, menuBar, notch (+3 more)

### Community 122 - "DockHider"
Cohesion: 0.14
Nodes (3): DockHider, .isHidden, .snapshotURL

### Community 125 - "DockSettings"
Cohesion: 0.10
Nodes (12): DockOptions, .body, DockSettings, .effectiveOpacity, .effectiveStyle, .enabled, .glassOpacity, .hideSystemDock (+4 more)

### Community 126 - "StripView"
Cohesion: 0.12
Nodes (4): ClosureItem, EdgeStrip, .canBecomeKey, StripView

### Community 127 - "NotchGeometry"
Cohesion: 0.24
Nodes (3): NotchGeometry, .summary, .screenFrame

### Community 130 - "DictationFormatterTests"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 131 - "Updater"
Cohesion: 0.06
Nodes (23): .body, .detail, .body, UpdateCheck, Updater, .automatic, Build, .currentBuild (+15 more)

### Community 132 - "ToolsTab.swift"
Cohesion: 0.11
Nodes (21): NookNotes, .note, .openCount, Saved, Todo, MirrorCard, .body, NoteCard (+13 more)

### Community 133 - "BarsView"
Cohesion: 0.18
Nodes (4): BreathingGlow, MusicBars, BarsView, .intrinsicContentSize

### Community 134 - "StatusStrip"
Cohesion: 0.33
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 135 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 136 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 138 - "HistoryTools.kt"
Cohesion: 0.21
Nodes (3): HistoryTools, Item, Stats

### Community 139 - "Palette"
Cohesion: 0.16
Nodes (8): RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING, Spring

### Community 140 - "PlacedGlass"
Cohesion: 0.15
Nodes (8): AppKitGlass, FrostedBlur, .body, .body, PlacedGlass, .animatableData, Holder, .isFlipped

### Community 141 - ".body"
Cohesion: 0.15
Nodes (5): Permissions, .micStatus, done, .body, .body

### Community 142 - "Accent"
Cohesion: 0.07
Nodes (29): Accent, blue, .color, custom, graphite, green, .id, orange (+21 more)

### Community 143 - "Phase"
Cohesion: 0.29
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 145 - "FlowLayout"
Cohesion: 0.14
Nodes (5): AdaptiveLabelStyle, FlowLayout, Row, HoverGrow, View

### Community 146 - "GlassFill"
Cohesion: 0.10
Nodes (13): NotchShape, .animatableData, BottomRounded, GlassFill, .edgeLight, .k, .olderGlass, NotchFill (+5 more)

### Community 148 - "Page"
Cohesion: 0.25
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

### Community 149 - "Tab"
Cohesion: 0.17
Nodes (11): Tab, dictation, home, .icon, .id, menus, settings, .size (+3 more)

### Community 150 - "NotchTabs.swift"
Cohesion: 0.10
Nodes (27): ClosedOptions, .body, EarPicker, .body, GeneralOptions, .body, HomeOptions, .body (+19 more)

### Community 152 - "publish-text-model.yml"
Cohesion: 0.14
Nodes (12): env, TAG, TRAIN_RUN, jobs, publish, name, permissions, actions (+4 more)

### Community 153 - "ControlCard"
Cohesion: 0.20
Nodes (14): ControlCard, ControlsPanel, .bluetooth, .power, .sound, .wifi, .wifiIcon, DeviceRow (+6 more)

### Community 154 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 155 - ".format"
Cohesion: 0.32
Nodes (3): Command, Config, Word

### Community 158 - "Track"
Cohesion: 0.23
Nodes (4): TrackProgress, .body, Track, trackTime()

### Community 159 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 162 - ".fix"
Cohesion: 0.21
Nodes (3): NameFixer, Piece, NameFixerTests

### Community 164 - "SidebarFooter"
Cohesion: 0.22
Nodes (6): MainView, .body, SidebarFooter, .body, .dot, SnippetsTab

### Community 165 - "Snippets"
Cohesion: 0.20
Nodes (5): .line, Snippets, Entry, SnippetsTests, FormatterNamesTests

### Community 167 - "NowPlaying"
Cohesion: 0.17
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 168 - "Identifiable"
Cohesion: 0.06
Nodes (32): Show, always, atBottom, .detail, .id, .title, Size, .icon (+24 more)

### Community 169 - "Pane"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

### Community 170 - "Kind"
Cohesion: 0.22
Nodes (9): Kind, dash, join, mark, newline, open, paragraph, paren (+1 more)

### Community 171 - "TrayTab.swift"
Cohesion: 0.38
Nodes (5): ClipboardCard, FilesCard, .dropHint, TrayTab, .body

### Community 172 - "Kind"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 173 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 175 - "train"
Cohesion: 0.40
Nodes (5): train, if, needs, runs-on, timeout-minutes

### Community 176 - "DictationPlace"
Cohesion: 0.29
Nodes (7): DictationPlace, bottom, .detail, .id, notch, pointer, .title

### Community 183 - "Preferred"
Cohesion: 0.33
Nodes (5): Preferred, .id, spotify, system, .title

### Community 184 - "Command"
Cohesion: 0.33
Nodes (6): Command, next, pause, play, previous, toggle

### Community 185 - "publish-look"
Cohesion: 0.50
Nodes (4): publish-look, if, needs, runs-on

## Knowledge Gaps
- **484 isolated node(s):** `.screen`, `.canBecomeKey`, `.canBecomeMain`, `.canBecomeKey`, `always` (+479 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1155 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **48 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppKit` connect `AppKit` to `HotkeyChoice`, `Updater`, `ToolsTab.swift`, `DockView`, `NotchView.swift`, `TrayTab.swift`, `AppSettings`, `Haptics`, `AVFoundation`, `NookDriver.swift`, `DiscordControl`, `MenuReader`, `View`, `DictationText`, `NotchTabs.swift`, `DockHider`, `AppDelegate`, `SpotifyReader`?**
  _High betweenness centrality (0.112) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchSettings` (e.g. with `.init()` and `.startReaders()`) actually correct?**
  _`NotchSettings` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.screen`, `.canBecomeKey`, `.canBecomeMain` to the rest of the system?**
  _484 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `HotkeyChoice` be split into smaller, more focused modules?**
  _Cohesion score 0.09 - nodes in this community are weakly interconnected._
- **Why does `Dictator` connect `Dictator` to `HotkeyChoice`, `SidebarFooter`, `Phase`, `.shootNotch`, `DictateTab`, `DictationText`, `NotchPanel`, `ModelStore`, `AppDelegate`, `DockController`, `Recorder`?**
  _High betweenness centrality (0.097) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **Should `DictationScreen` be split into smaller, more focused modules?**
  _Cohesion score 0.11904761904761904 - nodes in this community are weakly interconnected._