# Graph Report - dictation-app  (2026-12-14)

## Corpus Check
- 140 files · ~111,505 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 2743 nodes · 5327 edges · 171 communities (126 shown, 45 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 395 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `7cb183d8`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .fix
- AppSettings
- DictationScreen
- DictationFormatter
- steps
- HistoryEntry
- ClosedNotch
- Ui.kt
- Dictation
- How Zach actually dictates
- What the Mac version can reuse
- MainActivity
- DictationFormatter
- NSLock
- LLM
- Test
- CardLabel
- Tab
- steps
- Engine
- with
- ModelStore
- Leftovers
- ScreenshotTest.kt
- Mic
- Recorder
- String
- SetupCard
- Recorder.kt
- PillModel
- HotkeyChoice
- NotchSettings
- ToolsTab.swift
- Task
- Design.swift
- graph.yml
- mac.yml
- .missingNumbers
- dictllm.c
- FakeModel
- NookTimer
- rewrite-retry-eval.yml
- steps
- Foundation
- .isRequest
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- GlowView
- SettingsTab
- NotchPanel
- Dictation for Mac
- Package.swift
- DictationText
- DictationFormatterTests
- publish
- SystemControls
- on
- cleanup_eval.py
- Inserter
- StatusItems.swift
- env
- build
- with
- Side by side: our app vs Wispr Flow vs Eloquent
- build-llm.sh script
- ClipboardHistory
- TextTask
- .runMic
- LockedFlag
- NookNotes
- House UI checklist
- AppDelegate
- NookTimer
- like_eval.py
- NowPlaying
- with
- inputs
- FileTray
- rewrite-train.yml
- gen_rewrites.py
- re
- Dictator
- Page
- json
- resume_run
- with
- build.yml
- jobs
- Motion
- .render
- publish
- os
- on
- Engine
- .swiftlint.yml
- env
- PageHeader
- SettingsScreen
- env
- Mics
- CleanupGuardTests
- AppKit
- FlowLayout
- test_helper.py
- Ear
- SettingsActivity
- SettingsPage
- API
- OpenDelay
- PillPanel
- .entries
- Kind
- Updater
- Snippets
- Tone
- .onCreate
- ControlCard
- RecorderError
- NotchTabs.swift
- .init
- RecordButton
- PillModel
- Permissions
- MenusTab
- XCTestCase
- ClosedNotch
- BarsView
- NotchGeometry
- publish-text-model.yml
- SidebarFooter
- tag
- Hotkey
- .fix
- Audio.swift
- RecordButton
- .body
- CameraView
- ControlsPanel
- Phase
- publish
- extra_run2
- MusicSides
- OtherCopies
- VisualEffect
- Style
- Pane
- Haptics
- Status
- StatusButtonStyle
- NotchGeometry

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 86 edges
2. `NotchModel` - 55 edges
3. `MainActivity` - 38 edges
4. `DictationScreen` - 38 edges
5. `ModelStore` - 38 edges
6. `Dictator` - 37 edges
7. `LLM` - 36 edges
8. `MenuReader` - 35 edges
9. `AppSettings` - 34 edges
10. `SystemControls` - 31 edges

## Surprising Connections (you probably didn't know these)
- `Known gaps` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `One component system, every state` --references--> `Panel`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Components.swift
- `House UI checklist` --references--> `FlowLayout`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `One component system, every state` --references--> `FlowLayout`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `The rules` --references--> `FlowLayout`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift

## Import Cycles
- None detected.

## Communities (171 total, 45 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.18
Nodes (7): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry

### Community 1 - "AppSettings"
Cohesion: 0.11
Nodes (17): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+9 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "HistoryEntry"
Cohesion: 0.05
Nodes (20): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+12 more)

### Community 6 - "ClosedNotch"
Cohesion: 0.18
Nodes (9): CoverArt, .body, NotchMotion, NotchRoot, .flare, .radius, NotchStyle, OpenNotch (+1 more)

### Community 8 - "Ui.kt"
Cohesion: 0.12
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
Cohesion: 0.10
Nodes (22): DictationFormatter, Command, Config, Kind, dash, join, mark, newline (+14 more)

### Community 18 - "LLM"
Cohesion: 0.09
Nodes (14): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, LLMError, .errorDescription (+6 more)

### Community 20 - "Test"
Cohesion: 0.06
Nodes (15): HistoryTools, Item, Stats, Snippets, Entry, CommonWords, NameFixer, Piece (+7 more)

### Community 21 - "CardLabel"
Cohesion: 0.13
Nodes (18): View, BatteryCard, .body, CardLabel, .body, ControlButton, .body, HomeTab (+10 more)

### Community 22 - "Tab"
Cohesion: 0.15
Nodes (11): Tab, dictation, home, .icon, .id, menus, settings, .size (+3 more)

### Community 23 - "steps"
Cohesion: 0.20
Nodes (12): steps, GH_REPO, GH_TOKEN, steps, continue-on-error, env, id, if (+4 more)

### Community 24 - "Engine"
Cohesion: 0.11
Nodes (13): Engine, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed (+5 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (14): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+6 more)

### Community 27 - "Leftovers"
Cohesion: 0.16
Nodes (5): Leftovers, Item, Scan, Mover, .realBundleURL

### Community 30 - "Recorder"
Cohesion: 0.13
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "String"
Cohesion: 0.22
Nodes (7): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 32 - "SetupCard"
Cohesion: 0.13
Nodes (13): Layers, .body, NotchDictationTab, .body, NotchChips, SetupCard, .allSet, .doneCount (+5 more)

### Community 33 - "Recorder.kt"
Cohesion: 0.11
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "PillModel"
Cohesion: 0.14
Nodes (14): .body, .keySymbol, .body, .leftEar, .peek, KeyCap, .body, PillView (+6 more)

### Community 35 - "HotkeyChoice"
Cohesion: 0.14
Nodes (10): HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode, .label, rightCommand (+2 more)

### Community 36 - "NotchSettings"
Cohesion: 0.07
Nodes (24): NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch, .haptics, .hidden (+16 more)

### Community 37 - "ToolsTab.swift"
Cohesion: 0.15
Nodes (13): MirrorCard, .body, NoteCard, .body, NoteEditor, .body, NoteWindow, TimerCard (+5 more)

### Community 38 - "Task"
Cohesion: 0.13
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 39 - "Design.swift"
Cohesion: 0.12
Nodes (6): AdaptiveLabelStyle, DS, HangingQuote, .body, HoverGrow, .body

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 41 - "mac.yml"
Cohesion: 0.22
Nodes (7): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, bundle.sh script

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "FakeModel"
Cohesion: 0.13
Nodes (7): HostedModel, ModelHost, Entry, .oneAtATime, FakeModel, .isLoadedNow, ModelHostTests

### Community 45 - "NookTimer"
Cohesion: 0.13
Nodes (10): NookTimer, .isActive, .isRunning, Kind, focus, .icon, rest, timer (+2 more)

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 48 - "Foundation"
Cohesion: 0.12
Nodes (4): Foundation, LLMCheck, UpdateCheck, LiveText

### Community 50 - "DictateTab"
Cohesion: 0.17
Nodes (7): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount, Tip

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.14
Nodes (5): MenuItem, MenuReader, .query, TopMenu, .body

### Community 53 - "NotchModel"
Cohesion: 0.08
Nodes (15): NotchModel, .earWidth, Flash, charging, lowBattery, timerDone, .sharesMusic, .showsEars (+7 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "GlowView"
Cohesion: 0.18
Nodes (7): BreathingGlow, GlowView, .barRect, .barWidth, .color, .edge, .motion

### Community 56 - "SettingsTab"
Cohesion: 0.16
Nodes (7): TimeLeft, LevelBar, .body, SettingsTab, .body, .textModelStatus, .modelDetail

### Community 57 - "NotchPanel"
Cohesion: 0.10
Nodes (4): NotchPanel, .canBecomeKey, .canBecomeMain, .screenFrame

### Community 60 - "DictationText"
Cohesion: 0.33
Nodes (4): AVFoundation, DictationText, ServiceManagement, SwiftUI

### Community 61 - "DictationFormatterTests"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 62 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 63 - "SystemControls"
Cohesion: 0.15
Nodes (6): .sound, SystemControls, .canSetBluetooth, Device, .id, Output

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 67 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 68 - "StatusItems.swift"
Cohesion: 0.12
Nodes (14): CoreAudio, CoreWLAN, IOBluetooth, .body, BluetoothGlyph, .body, ClockText, .body (+6 more)

### Community 69 - "env"
Cohesion: 0.33
Nodes (6): env, CRISPASR_SHA, LLAMA_TAG, LLM_REPO, MODEL_URL, MRA_SHA

### Community 70 - "build"
Cohesion: 0.50
Nodes (4): runs-on, timeout-minutes, jobs, build

### Community 71 - "with"
Cohesion: 0.50
Nodes (4): with, key, name, path

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 74 - "ClipboardHistory"
Cohesion: 0.12
Nodes (8): ClipboardHistory, Clip, NookData, .folder, ClipboardCard, .body, ClipRow, .body

### Community 75 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 77 - "LockedFlag"
Cohesion: 0.20
Nodes (8): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value

### Community 78 - "NookNotes"
Cohesion: 0.26
Nodes (9): NookNotes, .note, .openCount, Saved, Todo, TodoRow, .body, TodosCard (+1 more)

### Community 79 - "House UI checklist"
Cohesion: 0.11
Nodes (17): FlowRow, hangQuote(), Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE (+9 more)

### Community 80 - "AppDelegate"
Cohesion: 0.10
Nodes (4): AppDelegate, LoginItem, .isOn, MainView

### Community 81 - "NookTimer"
Cohesion: 0.05
Nodes (18): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol, .content, NextMeeting, Access (+10 more)

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "NowPlaying"
Cohesion: 0.09
Nodes (14): .body, NowPlaying, .available, Command, next, pause, play, previous (+6 more)

### Community 84 - "with"
Cohesion: 0.06
Nodes (44): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+36 more)

### Community 85 - "inputs"
Cohesion: 0.14
Nodes (14): default, description, required, extra_run, teacher_run, on, push, workflow_dispatch (+6 more)

### Community 86 - "FileTray"
Cohesion: 0.18
Nodes (10): FileTray, Item, FilesCard, .body, .dropHint, FileTile, .body, TrayTab (+2 more)

### Community 87 - "rewrite-train.yml"
Cohesion: 0.18
Nodes (10): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, name, permissions (+2 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 91 - "Page"
Cohesion: 0.25
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

### Community 92 - "json"
Cohesion: 0.26
Nodes (8): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request()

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

### Community 97 - "Motion"
Cohesion: 0.12
Nodes (13): MenuBarHider, .isHidden, Motion, bars, breathe, .detail, .glows, .id (+5 more)

### Community 98 - ".render"
Cohesion: 0.29
Nodes (5): History, Entry, HistoryActivity, dp(), rounded()

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "os"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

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

### Community 105 - "PageHeader"
Cohesion: 0.27
Nodes (7): PageHeader, .body, Panel, Token, .body, .body, .body

### Community 106 - "SettingsScreen"
Cohesion: 0.16
Nodes (3): Page, SettingsScreen, TestActions

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 110 - "AppKit"
Cohesion: 0.14
Nodes (6): AppKit, ApplicationServices, Combine, EventKit, FirstClickHostingView, Security

### Community 112 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 120 - "SettingsPage"
Cohesion: 0.08
Nodes (23): SettingsPage, closed, dictation, general, home, menuBar, notch, tabs (+15 more)

### Community 125 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 126 - "PillPanel"
Cohesion: 0.15
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

### Community 130 - "Kind"
Cohesion: 0.21
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 131 - "Updater"
Cohesion: 0.07
Nodes (23): UpdateRow, .body, .detail, .title, .body, Updater, .automatic, Build (+15 more)

### Community 132 - "Snippets"
Cohesion: 0.31
Nodes (3): Snippets, Entry, SnippetsTests

### Community 133 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 135 - "ControlCard"
Cohesion: 0.24
Nodes (9): ControlCard, .bluetooth, DeviceRow, .body, OutputRow, .body, PaneLink, .body (+1 more)

### Community 136 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 137 - "NotchTabs.swift"
Cohesion: 0.11
Nodes (27): AccentSwatches, .body, ClosedOptions, .body, ClosedPreview, EarPicker, .body, GeneralOptions (+19 more)

### Community 138 - ".init"
Cohesion: 0.11
Nodes (18): FocusLength, .id, long, short, .title, .work, HapticStrength, .id (+10 more)

### Community 139 - "RecordButton"
Cohesion: 0.16
Nodes (8): RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING, Spring

### Community 140 - "PillModel"
Cohesion: 0.16
Nodes (8): One component system, every state, PillModel, Phase, hidden, listening, message, working, Waveform

### Community 141 - "Permissions"
Cohesion: 0.18
Nodes (4): Permissions, .micStatus, done, .body

### Community 142 - "MenusTab"
Cohesion: 0.22
Nodes (7): MenuRow, .body, MenusTab, .header, .itemList, .results, .searchField

### Community 143 - "XCTestCase"
Cohesion: 0.22
Nodes (3): LiveTextTests, FormatterNamesTests, XCTest

### Community 144 - "ClosedNotch"
Cohesion: 0.18
Nodes (12): .body, ClosedNotch, .musicEars, .musicShared, .rightEar, .timerEars, EarView, .body (+4 more)

### Community 145 - "BarsView"
Cohesion: 0.22
Nodes (4): .rest, MusicBars, BarsView, .intrinsicContentSize

### Community 148 - "publish-text-model.yml"
Cohesion: 0.20
Nodes (8): env, TAG, TRAIN_RUN, name, permissions, actions, contents, eval_gguf.sh script

### Community 149 - "SidebarFooter"
Cohesion: 0.40
Nodes (4): SidebarFooter, .body, .dot, .line

### Community 150 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 153 - "Audio.swift"
Cohesion: 0.29
Nodes (3): AudioToolbox, MicWatcher, Wav

### Community 154 - "RecordButton"
Cohesion: 0.15
Nodes (4): divider(), LevelMeter, matchSystemBars(), Palette

### Community 155 - ".body"
Cohesion: 0.24
Nodes (7): FrostedBlur, .body, GlassFill, .body, NotchFill, .body, .body

### Community 157 - "ControlsPanel"
Cohesion: 0.28
Nodes (5): ControlsPanel, .body, .power, .wifi, .wifiIcon

### Community 158 - "Phase"
Cohesion: 0.29
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 159 - "publish"
Cohesion: 0.50
Nodes (4): jobs, publish, runs-on, timeout-minutes

### Community 160 - "extra_run2"
Cohesion: 0.50
Nodes (4): default, description, required, extra_run2

### Community 161 - "MusicSides"
Cohesion: 0.29
Nodes (7): MusicSides, brief, .detail, .id, share, takeOver, .title

### Community 164 - "Style"
Cohesion: 0.33
Nodes (6): Style, black, .detail, glass, .id, .title

### Community 165 - "Pane"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

### Community 167 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

## Knowledge Gaps
- **399 isolated node(s):** `.wifiIcon`, `.body`, `home`, `menus`, `tray` (+394 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 987 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **45 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `ModelStore`, `AppKit`, `AppDelegate`, `NookTimer`, `DictateTab`, `SidebarFooter`, `Hotkey`, `NotchPanel`, `PillPanel`, `Phase`, `Recorder`?**
  _High betweenness centrality (0.175) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchSettings` (e.g. with `.init()` and `.startReaders()`) actually correct?**
  _`NotchSettings` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.wifiIcon`, `.body`, `home` to the rest of the system?**
  _399 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.11052631578947368 - nodes in this community are weakly interconnected._
- **Why does `View` connect `CardLabel` to `Updater`, `HistoryEntry`, `ClosedNotch`, `ControlCard`, `NotchTabs.swift`, `PillModel`, `MenusTab`, `ClosedNotch`, `SidebarFooter`, `.body`, `ControlsPanel`, `SetupCard`, `PillModel`, `ToolsTab.swift`, `Design.swift`, `StatusButtonStyle`, `DictateTab`, `SettingsTab`, `StatusItems.swift`, `ClipboardHistory`, `NookNotes`, `AppDelegate`, `FileTray`, `PageHeader`?**
  _High betweenness centrality (0.164) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **Should `DictationFormatter` be split into smaller, more focused modules?**
  _Cohesion score 0.08705882352941176 - nodes in this community are weakly interconnected._