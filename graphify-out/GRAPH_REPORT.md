# Graph Report - dictation-app  (2026-12-15)

## Corpus Check
- 142 files · ~118,451 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 2894 nodes · 5696 edges · 164 communities (130 shown, 34 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 401 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `2361f0d1`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .fix
- AppSettings
- DictationScreen
- DictationFormatter
- steps
- HistoryEntry
- NotchView.swift
- MainActivity.kt
- Ui.kt
- Dictation
- How Zach actually dictates
- What the Mac version can reuse
- MainActivity
- Equatable
- NookDriver.swift
- LLM
- Tab
- Test
- CardLabel
- .fillIn
- steps
- Engine
- with
- ModelStore
- AppDelegate
- ScreenshotTest.kt
- Mic
- Recorder
- String
- SystemControls
- Recorder.kt
- PillModel
- FileTray
- NotchSettings
- Inserter
- Task
- FlowLayout
- graph.yml
- mac.yml
- .missingNumbers
- dictllm.c
- FakeModel
- NookTimer
- rewrite-retry-eval.yml
- publish-text-model.yml
- .body
- ToolsTab
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- GlowView
- SetupCard
- NotchPanel
- Dictation for Mac
- Package.swift
- DictationText
- .shootNotch
- publish
- ModelHost
- on
- cleanup_eval.py
- SettingsActivity
- LockedFlag
- env
- look
- NookNotes
- Side by side: our app vs Wispr Flow vs Eloquent
- Leftovers
- ClipboardHistory
- TextTask
- steps
- OpenDelay
- GlowView
- House UI checklist
- NotchMotion
- NextMeeting
- like_eval.py
- NowPlaying
- steps
- inputs
- ControlCard
- rewrite-train.yml
- gen_rewrites.py
- rewrite_eval.py
- Dictator
- .entries
- Motion
- resume_run
- with
- build.yml
- jobs
- Command
- .render
- publish
- Page
- on
- Engine
- .swiftlint.yml
- env
- PageHeader
- Bool
- env
- Mics
- .isRequest
- AppKit
- AppSettings
- test_helper.py
- Ear
- SettingsScreen
- SettingsPage
- Mode
- Kind
- NoteEditor
- CameraView
- API
- Updater
- Tone
- Status
- NotchShape
- model
- Design.swift
- VisualEffect
- Palette
- with
- Permissions
- Identifiable
- GlassFill
- ObservableObject
- View
- DS
- Foundation
- ControlsPanel
- GlowStrength
- CleanupGuardTests
- StatusButtonStyle
- OtherCopies
- Track
- teacher
- baselines
- Accent
- teacher_run
- StatusStrip
- .tail
- env
- Snippets
- Pane

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 91 edges
2. `NotchModel` - 56 edges
3. `MainActivity` - 38 edges
4. `DictationScreen` - 38 edges
5. `ModelStore` - 38 edges
6. `Dictator` - 37 edges
7. `LLM` - 36 edges
8. `MenuReader` - 35 edges
9. `AppSettings` - 34 edges
10. `Engine` - 31 edges

## Surprising Connections (you probably didn't know these)
- `Known gaps` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `One component system, every state` --references--> `Waveform`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Pill.swift
- `Notes for Copilot` --references--> `Inserter`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Inserter.swift
- `One component system, every state` --references--> `Panel`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Components.swift
- `Layers` --references--> `SettingsTab`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/SettingsTab.swift

## Import Cycles
- None detected.

## Communities (164 total, 34 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.12
Nodes (8): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "AppSettings"
Cohesion: 0.09
Nodes (12): Notes for Copilot, Hotkey, HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode (+4 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "HistoryEntry"
Cohesion: 0.06
Nodes (16): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+8 more)

### Community 6 - "NotchView.swift"
Cohesion: 0.09
Nodes (24): ClosedNotch, .musicEars, .musicShared, .rightEar, .timerEars, CoverArt, .body, EarView (+16 more)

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
Cohesion: 0.06
Nodes (32): SidebarFooter, .body, .dot, .line, DictationFormatter, Command, Config, Kind (+24 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (39): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+31 more)

### Community 18 - "LLM"
Cohesion: 0.14
Nodes (7): LLM, .hasModel, .hostName, .isLoaded, .isLoadedNow, .modelURL, .residentBytes

### Community 19 - "Tab"
Cohesion: 0.15
Nodes (11): Tab, dictation, home, .icon, .id, menus, settings, .size (+3 more)

### Community 20 - "Test"
Cohesion: 0.06
Nodes (13): HistoryTools, Item, Stats, CommonWords, NameFixer, Piece, WordLearner, Suggestion (+5 more)

### Community 21 - "CardLabel"
Cohesion: 0.11
Nodes (19): BatteryCard, .body, CardLabel, .body, ControlButton, .body, HomeTab, .body (+11 more)

### Community 23 - "steps"
Cohesion: 0.23
Nodes (16): steps, steps, steps, steps, continue-on-error, id, if, name (+8 more)

### Community 24 - "Engine"
Cohesion: 0.05
Nodes (20): Phase, idle, .isRecording, recording, working, Engine, API, EngineError (+12 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (14): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+6 more)

### Community 27 - "AppDelegate"
Cohesion: 0.08
Nodes (5): AppDelegate, LoginItem, .isOn, MicWatcher, MainView

### Community 30 - "Recorder"
Cohesion: 0.08
Nodes (10): Recorder, .isRecording, Link, .peakLevel, RecorderError, .errorDescription, noMic, startFailed (+2 more)

### Community 31 - "String"
Cohesion: 0.22
Nodes (7): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 32 - "SystemControls"
Cohesion: 0.15
Nodes (6): .sound, SystemControls, .canSetBluetooth, Device, .id, Output

### Community 33 - "Recorder.kt"
Cohesion: 0.10
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "PillModel"
Cohesion: 0.09
Nodes (23): .body, .keySymbol, .leftEar, .peek, KeyCap, .body, PillModel, Phase (+15 more)

### Community 35 - "FileTray"
Cohesion: 0.18
Nodes (10): FileTray, Item, FilesCard, .body, .dropHint, FileTile, .body, TrayTab (+2 more)

### Community 36 - "NotchSettings"
Cohesion: 0.06
Nodes (27): NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch, .glassOpacity, .haptics (+19 more)

### Community 37 - "Inserter"
Cohesion: 0.16
Nodes (7): ApplicationServices, Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "Task"
Cohesion: 0.13
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 39 - "FlowLayout"
Cohesion: 0.18
Nodes (3): FlowLayout, Row, HoverGrow

### Community 40 - "graph.yml"
Cohesion: 0.17
Nodes (11): concurrency, cancel-in-progress, group, name, on, push, workflow_dispatch, permissions (+3 more)

### Community 41 - "mac.yml"
Cohesion: 0.18
Nodes (9): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, collect(), build-llm.sh script (+1 more)

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "FakeModel"
Cohesion: 0.22
Nodes (3): FakeModel, .isLoadedNow, ModelHostTests

### Community 45 - "NookTimer"
Cohesion: 0.11
Nodes (14): NookTimer, .isActive, .isRunning, Kind, focus, .icon, rest, timer (+6 more)

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 47 - "publish-text-model.yml"
Cohesion: 0.06
Nodes (33): env, GH_TOKEN, TAG, TRAIN_RUN, tag, train_run, jobs, publish (+25 more)

### Community 48 - ".body"
Cohesion: 0.19
Nodes (7): ClockText, .body, .body, SystemStatus, .macOSMajor, WiFiBars, .body

### Community 49 - "ToolsTab"
Cohesion: 0.32
Nodes (5): MirrorCard, .body, NoteCard, ToolsTab, .body

### Community 50 - "DictateTab"
Cohesion: 0.16
Nodes (8): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount, Tip, .body

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.10
Nodes (12): MenuItem, MenuReader, .query, TopMenu, MenuRow, .body, MenusTab, .body (+4 more)

### Community 53 - "NotchModel"
Cohesion: 0.09
Nodes (13): NotchModel, .earWidth, Flash, charging, lowBattery, timerDone, .sharesMusic, .showsEars (+5 more)

### Community 54 - "train.py"
Cohesion: 0.14
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "GlowView"
Cohesion: 0.17
Nodes (5): .rest, BreathingGlow, MusicBars, BarsView, .intrinsicContentSize

### Community 56 - "SetupCard"
Cohesion: 0.13
Nodes (13): Layers, HistoryTab, .groups, .body, .body, SetupCard, .allSet, .doneCount (+5 more)

### Community 57 - "NotchPanel"
Cohesion: 0.08
Nodes (7): NotchGeometry, .summary, FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain, .screenFrame

### Community 60 - "DictationText"
Cohesion: 0.19
Nodes (4): AVFoundation, DictationText, SwiftUI, XCTest

### Community 61 - ".shootNotch"
Cohesion: 0.20
Nodes (6): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens

### Community 62 - "publish"
Cohesion: 0.17
Nodes (12): publish, publish-look, permissions, contents, if, if, needs, permissions (+4 more)

### Community 63 - "ModelHost"
Cohesion: 0.20
Nodes (5): HostedModel, ModelHost, Entry, .oneAtATime, NSLock

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 68 - "LockedFlag"
Cohesion: 0.20
Nodes (8): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value

### Community 69 - "env"
Cohesion: 0.33
Nodes (6): env, CRISPASR_SHA, LLAMA_TAG, LLM_REPO, MODEL_URL, MRA_SHA

### Community 70 - "look"
Cohesion: 0.25
Nodes (8): runs-on, timeout-minutes, jobs, build, look, needs, runs-on, timeout-minutes

### Community 71 - "NookNotes"
Cohesion: 0.26
Nodes (9): NookNotes, .note, .openCount, Saved, Todo, TodoRow, .body, TodosCard (+1 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "Leftovers"
Cohesion: 0.14
Nodes (5): Leftovers, Item, Scan, Mover, .realBundleURL

### Community 74 - "ClipboardHistory"
Cohesion: 0.11
Nodes (8): ClipboardHistory, Clip, NookData, .folder, ClipboardCard, .body, ClipRow, .body

### Community 75 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 76 - "steps"
Cohesion: 0.18
Nodes (11): jobs, map, runs-on, steps, timeout-minutes, name, run, uses (+3 more)

### Community 77 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 78 - "GlowView"
Cohesion: 0.16
Nodes (9): GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion, .sparkWidth (+1 more)

### Community 79 - "House UI checklist"
Cohesion: 0.20
Nodes (9): FlowRow, hangQuote(), Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched), The rules, HangingQuote (+1 more)

### Community 80 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 81 - "NextMeeting"
Cohesion: 0.13
Nodes (6): NextMeeting, Access, denied, granted, unknown, Meeting

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "NowPlaying"
Cohesion: 0.20
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 84 - "steps"
Cohesion: 0.27
Nodes (11): steps, RESUME, continue-on-error, env, if, name, run, timeout-minutes (+3 more)

### Community 85 - "inputs"
Cohesion: 0.14
Nodes (14): default, description, required, default, description, required, extra_run, extra_run2 (+6 more)

### Community 86 - "ControlCard"
Cohesion: 0.21
Nodes (9): ControlCard, .body, DeviceRow, .body, OutputRow, .body, RowButtonStyle, BluetoothGlyph (+1 more)

### Community 87 - "rewrite-train.yml"
Cohesion: 0.12
Nodes (16): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, jobs, train (+8 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "rewrite_eval.py"
Cohesion: 0.15
Nodes (15): check(), has(), names(), numbers(), shape(), spelled(), tokens(), app_problem() (+7 more)

### Community 90 - "Dictator"
Cohesion: 0.12
Nodes (4): Dictator, PillPanel, .canBecomeKey, .canBecomeMain

### Community 92 - "Motion"
Cohesion: 0.20
Nodes (10): Motion, bars, breathe, .detail, .glows, .id, off, pulse (+2 more)

### Community 93 - "resume_run"
Cohesion: 0.50
Nodes (4): resume_run, default, description, required

### Community 94 - "with"
Cohesion: 0.25
Nodes (8): with, distribution, gradle-version, if-no-files-found, java-version, key, name, path

### Community 95 - "build.yml"
Cohesion: 0.29
Nodes (5): concurrency, cancel-in-progress, group, name, build-android.sh script

### Community 96 - "jobs"
Cohesion: 0.29
Nodes (7): runs-on, timeout-minutes, jobs, build, text-helper, runs-on, timeout-minutes

### Community 97 - "Command"
Cohesion: 0.25
Nodes (6): Command, next, pause, play, previous, toggle

### Community 98 - ".render"
Cohesion: 0.29
Nodes (5): History, Entry, HistoryActivity, dp(), rounded()

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "Page"
Cohesion: 0.25
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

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

### Community 105 - "PageHeader"
Cohesion: 0.27
Nodes (7): PageHeader, .body, Panel, Token, .body, .body, .body

### Community 106 - "Bool"
Cohesion: 0.43
Nodes (3): MenuBarHider, .isHidden, .body

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 110 - "AppKit"
Cohesion: 0.15
Nodes (6): AppKit, Combine, EventKit, Haptics, Actuator, ServiceManagement

### Community 111 - "AppSettings"
Cohesion: 0.11
Nodes (17): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+9 more)

### Community 112 - "test_helper.py"
Cohesion: 0.11
Nodes (7): ask(), prompt(), read_line(), rows(), area(), main(), note_names()

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 116 - "SettingsScreen"
Cohesion: 0.17
Nodes (3): Page, SettingsScreen, TestActions

### Community 120 - "SettingsPage"
Cohesion: 0.12
Nodes (15): SettingsPage, closed, dictation, general, home, menuBar, notch, tabs (+7 more)

### Community 122 - "Mode"
Cohesion: 0.33
Nodes (6): Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING

### Community 125 - "Kind"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "NoteEditor"
Cohesion: 0.47
Nodes (3): NoteEditor, .body, NoteWindow

### Community 130 - "API"
Cohesion: 0.15
Nodes (7): API, LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

### Community 131 - "Updater"
Cohesion: 0.06
Nodes (23): .body, .detail, .body, UpdateCheck, Updater, .automatic, Build, .currentBuild (+15 more)

### Community 132 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 133 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

### Community 134 - "NotchShape"
Cohesion: 0.33
Nodes (3): NotchShape, .animatableData, .body

### Community 136 - "model"
Cohesion: 0.25
Nodes (9): strategy, model, shard, name, quant, repo, fail-fast, matrix (+1 more)

### Community 137 - "Design.swift"
Cohesion: 0.23
Nodes (4): AdaptiveLabelStyle, View, StatsRow, .body

### Community 139 - "Palette"
Cohesion: 0.13
Nodes (6): divider(), LevelMeter, Palette, RecordButton, Spring, One component system, every state

### Community 140 - "with"
Cohesion: 0.22
Nodes (9): with, github-token, key, merge-multiple, name, path, pattern, retention-days (+1 more)

### Community 141 - "Permissions"
Cohesion: 0.11
Nodes (8): Permissions, .micStatus, done, LevelBar, .body, SettingsTab, .body, .body

### Community 142 - "Identifiable"
Cohesion: 0.06
Nodes (38): DictationPlace, bottom, .detail, .id, notch, pointer, .title, FocusLength (+30 more)

### Community 146 - "GlassFill"
Cohesion: 0.17
Nodes (11): AppKitGlass, BottomRounded, FrostedBlur, .body, GlassFill, .body, .k, .olderGlass (+3 more)

### Community 149 - "ObservableObject"
Cohesion: 0.13
Nodes (6): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol, .body

### Community 150 - "View"
Cohesion: 0.13
Nodes (29): AccentSwatches, .body, ClosedOptions, .body, ClosedPreview, EarPicker, .body, GeneralOptions (+21 more)

### Community 151 - "DS"
Cohesion: 0.18
Nodes (5): DS, TimeLeft, .body, .textModelStatus, .modelDetail

### Community 152 - "Foundation"
Cohesion: 0.14
Nodes (6): AudioToolbox, CoreAudio, CoreWLAN, Foundation, IOBluetooth, LLMCheck

### Community 153 - "ControlsPanel"
Cohesion: 0.22
Nodes (8): ControlsPanel, .bluetooth, .body, .power, .wifi, .wifiIcon, PaneLink, .body

### Community 154 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 158 - "Track"
Cohesion: 0.33
Nodes (3): .body, Track, trackTime()

### Community 160 - "teacher"
Cohesion: 0.40
Nodes (5): teacher, if, name, runs-on, timeout-minutes

### Community 163 - "baselines"
Cohesion: 0.50
Nodes (4): name, runs-on, timeout-minutes, baselines

### Community 167 - "Accent"
Cohesion: 0.22
Nodes (8): Accent, blue, .color, graphite, .id, system, .title, violet

### Community 168 - "teacher_run"
Cohesion: 0.50
Nodes (4): teacher_run, default, description, required

### Community 169 - "StatusStrip"
Cohesion: 0.33
Nodes (5): StatusStrip, .bluetooth, .percent, .volume, .wifi

### Community 171 - ".tail"
Cohesion: 0.22
Nodes (3): LiveText, LiveTextTests, FormatterNamesTests

### Community 173 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 175 - "Pane"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

## Knowledge Gaps
- **430 isolated node(s):** `.k`, `peek`, `hover`, `.id`, `.title` (+425 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1034 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **34 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `AppSettings`, `Equatable`, `DictateTab`, `ObservableObject`, `Engine`, `NotchPanel`, `ModelStore`, `AppDelegate`, `DictationText`, `.shootNotch`, `Recorder`?**
  _High betweenness centrality (0.138) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchSettings` (e.g. with `.init()` and `.startReaders()`) actually correct?**
  _`NotchSettings` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.k`, `peek`, `hover` to the rest of the system?**
  _430 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.fix` be split into smaller, more focused modules?**
  _Cohesion score 0.12121212121212122 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `Recorder.kt`, `DictationScreen`, `.render`, `AppSettings`, `Engine`, `MainActivity.kt`, `TextTask`, `Mics`?**
  _High betweenness centrality (0.120) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.09 - nodes in this community are weakly interconnected._