# Graph Report - dictation-app  (2026-12-14)

## Corpus Check
- 142 files · ~116,321 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 2850 nodes · 5615 edges · 159 communities (123 shown, 36 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 400 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `053a8338`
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
- Ui.kt
- Dictation
- How Zach actually dictates
- What the Mac version can reuse
- MainActivity
- Equatable
- NookDriver.swift
- LLM
- Test
- CardLabel
- Tab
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
- NotchTabs.swift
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
- StatusItems.swift
- ToolsTab.swift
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
- ControlCard
- on
- cleanup_eval.py
- Inserter
- StatusItems.swift
- env
- look
- NookNotes
- Side by side: our app vs Wispr Flow vs Eloquent
- Hotkey
- ClipboardHistory
- TextTask
- .runMic
- ModelHost
- GlowView
- House UI checklist
- NotchMotion
- NextMeeting
- like_eval.py
- NowPlaying
- steps
- inputs
- XCTestCase
- rewrite-train.yml
- gen_rewrites.py
- json
- Dictator
- Page
- Motion
- resume_run
- with
- build.yml
- jobs
- re
- .render
- publish
- View
- on
- Engine
- .swiftlint.yml
- env
- PageHeader
- Snippets
- env
- Mics
- .isRequest
- AppKit
- ControlsPanel
- test_helper.py
- Ear
- SettingsScreen
- HistoryTools.kt
- SettingsPage
- os
- Kind
- .fix
- CameraView
- DS
- Updater
- SettingsTab
- State
- NotchShape
- EarView
- model
- Design.swift
- Identifiable
- Palette
- with
- Permissions
- .body
- .tail
- NotchRoot
- ObservableObject
- Foundation
- VisualEffect
- NotchGeometry
- Track
- teacher
- baselines
- Accent
- teacher_run
- EngineError
- env
- Snippets

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 88 edges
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
- `One component system, every state` --references--> `Panel`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Components.swift
- `House UI checklist` --references--> `RecordButton`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `One component system, every state` --references--> `RecordButton`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `House UI checklist` --references--> `LevelMeter`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (159 total, 36 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.18
Nodes (7): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry

### Community 1 - "AppSettings"
Cohesion: 0.07
Nodes (27): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+19 more)

### Community 2 - "DictationScreen"
Cohesion: 0.11
Nodes (7): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "HistoryEntry"
Cohesion: 0.06
Nodes (19): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+11 more)

### Community 6 - "NotchView.swift"
Cohesion: 0.19
Nodes (8): CoverArt, .body, EarWidthKey, NotchChips, NotchStyle, OpenNotch, .body, View

### Community 8 - "Ui.kt"
Cohesion: 0.09
Nodes (17): afterTextChanged(), TextWatcher, ButtonKind, FILLED, OUTLINED, TEXT, TONAL, dp() (+9 more)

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
Cohesion: 0.07
Nodes (30): Status, loading, noAccess, noMenus, ready, DictationFormatter, Command, Config (+22 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (39): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+31 more)

### Community 18 - "LLM"
Cohesion: 0.10
Nodes (8): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, .modelURL, .residentBytes

### Community 20 - "Test"
Cohesion: 0.07
Nodes (10): CommonWords, NameFixer, Piece, WordLearner, Suggestion, CleanupGuardTest, HistoryToolsTest, NameFixerTest (+2 more)

### Community 21 - "CardLabel"
Cohesion: 0.13
Nodes (18): BatteryCard, .body, CardLabel, .body, ControlButton, .body, HomeTab, .body (+10 more)

### Community 22 - "Tab"
Cohesion: 0.13
Nodes (11): Tab, dictation, home, .icon, .id, menus, settings, .size (+3 more)

### Community 23 - "steps"
Cohesion: 0.23
Nodes (16): steps, steps, steps, steps, continue-on-error, id, if, name (+8 more)

### Community 24 - "Engine"
Cohesion: 0.08
Nodes (12): Phase, idle, .isRecording, recording, working, Engine, API, .hostName (+4 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.13
Nodes (9): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+1 more)

### Community 27 - "AppDelegate"
Cohesion: 0.05
Nodes (10): AppDelegate, LoginItem, .isOn, MicWatcher, Leftovers, Item, Scan, Mover (+2 more)

### Community 30 - "Recorder"
Cohesion: 0.11
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "String"
Cohesion: 0.14
Nodes (8): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty, CleanupGuardTests

### Community 32 - "SystemControls"
Cohesion: 0.16
Nodes (6): .sound, SystemControls, .canSetBluetooth, Device, .id, Output

### Community 33 - "Recorder.kt"
Cohesion: 0.10
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "PillModel"
Cohesion: 0.08
Nodes (26): .body, .keySymbol, Tip, .body, ClosedNotch, .leftEar, .musicEars, .musicShared (+18 more)

### Community 35 - "FileTray"
Cohesion: 0.19
Nodes (10): FileTray, Item, FilesCard, .body, .dropHint, FileTile, .body, TrayTab (+2 more)

### Community 36 - "NotchSettings"
Cohesion: 0.06
Nodes (27): MenuBarHider, .isHidden, NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch (+19 more)

### Community 37 - "NotchTabs.swift"
Cohesion: 0.11
Nodes (27): AccentSwatches, .body, ClosedOptions, .body, ClosedPreview, EarPicker, .body, GeneralOptions (+19 more)

### Community 38 - "Task"
Cohesion: 0.09
Nodes (20): LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed, Task, casual (+12 more)

### Community 39 - "FlowLayout"
Cohesion: 0.27
Nodes (3): FlowLayout, Row, .body

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 41 - "mac.yml"
Cohesion: 0.18
Nodes (9): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, collect(), build-llm.sh script (+1 more)

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "FakeModel"
Cohesion: 0.21
Nodes (3): FakeModel, .isLoadedNow, ModelHostTests

### Community 45 - "NookTimer"
Cohesion: 0.13
Nodes (10): NookTimer, .isActive, .isRunning, Kind, focus, .icon, rest, timer (+2 more)

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 47 - "publish-text-model.yml"
Cohesion: 0.06
Nodes (33): env, GH_TOKEN, TAG, TRAIN_RUN, tag, train_run, jobs, publish (+25 more)

### Community 48 - "StatusItems.swift"
Cohesion: 0.13
Nodes (14): AudioToolbox, CoreAudio, CoreWLAN, IOBluetooth, .body, BluetoothGlyph, .body, ClockText (+6 more)

### Community 49 - "ToolsTab.swift"
Cohesion: 0.15
Nodes (13): MirrorCard, .body, NoteCard, .body, NoteEditor, .body, NoteWindow, TimerCard (+5 more)

### Community 50 - "DictateTab"
Cohesion: 0.19
Nodes (6): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.14
Nodes (5): MenuItem, MenuReader, .query, TopMenu, .searchField

### Community 53 - "NotchModel"
Cohesion: 0.09
Nodes (15): NotchModel, .earWidth, Flash, charging, lowBattery, timerDone, .sharesMusic, .showsEars (+7 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "GlowView"
Cohesion: 0.17
Nodes (5): .rest, BreathingGlow, MusicBars, BarsView, .intrinsicContentSize

### Community 56 - "SetupCard"
Cohesion: 0.24
Nodes (6): SetupCard, .allSet, .doneCount, .downloadFraction, StepRow, .body

### Community 57 - "NotchPanel"
Cohesion: 0.11
Nodes (4): FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain

### Community 60 - "DictationText"
Cohesion: 0.22
Nodes (5): AVFoundation, DictationText, ServiceManagement, SwiftUI, XCTest

### Community 61 - ".shootNotch"
Cohesion: 0.17
Nodes (6): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens

### Community 62 - "publish"
Cohesion: 0.17
Nodes (12): publish, publish-look, permissions, contents, if, if, needs, permissions (+4 more)

### Community 63 - "ControlCard"
Cohesion: 0.22
Nodes (9): ControlCard, .bluetooth, DeviceRow, .body, OutputRow, .body, PaneLink, .body (+1 more)

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 67 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 69 - "env"
Cohesion: 0.33
Nodes (6): env, CRISPASR_SHA, LLAMA_TAG, LLM_REPO, MODEL_URL, MRA_SHA

### Community 70 - "look"
Cohesion: 0.25
Nodes (8): runs-on, timeout-minutes, jobs, build, look, needs, runs-on, timeout-minutes

### Community 71 - "NookNotes"
Cohesion: 0.28
Nodes (9): NookNotes, .note, .openCount, Saved, Todo, TodoRow, .body, TodosCard (+1 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 74 - "ClipboardHistory"
Cohesion: 0.12
Nodes (8): ClipboardHistory, Clip, NookData, .folder, ClipboardCard, .body, ClipRow, .body

### Community 75 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 77 - "ModelHost"
Cohesion: 0.12
Nodes (13): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, HostedModel, LockedFlag (+5 more)

### Community 78 - "GlowView"
Cohesion: 0.19
Nodes (8): GlowView, .barWidth, .color, .edge, .full, .motion, .sparkWidth, .strength

### Community 79 - "House UI checklist"
Cohesion: 0.09
Nodes (21): FlowRow, hangQuote(), Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE (+13 more)

### Community 80 - "NotchMotion"
Cohesion: 0.17
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 81 - "NextMeeting"
Cohesion: 0.12
Nodes (7): .content, NextMeeting, Access, denied, granted, unknown, Meeting

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "NowPlaying"
Cohesion: 0.11
Nodes (11): NowPlaying, .available, Command, next, pause, play, previous, toggle (+3 more)

### Community 84 - "steps"
Cohesion: 0.27
Nodes (11): steps, RESUME, continue-on-error, env, if, name, run, timeout-minutes (+3 more)

### Community 85 - "inputs"
Cohesion: 0.14
Nodes (14): default, description, required, default, description, required, extra_run, extra_run2 (+6 more)

### Community 86 - "XCTestCase"
Cohesion: 0.20
Nodes (3): LiveTextTests, FormatterNamesTests, WordLearnerTests

### Community 87 - "rewrite-train.yml"
Cohesion: 0.12
Nodes (16): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, jobs, train (+8 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "json"
Cohesion: 0.26
Nodes (8): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request()

### Community 90 - "Dictator"
Cohesion: 0.12
Nodes (4): Dictator, PillPanel, .canBecomeKey, .canBecomeMain

### Community 91 - "Page"
Cohesion: 0.13
Nodes (14): MainView, .body, Page, dictate, history, .icon, .id, settings (+6 more)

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

### Community 97 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 98 - ".render"
Cohesion: 0.35
Nodes (3): History, Entry, HistoryActivity

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "View"
Cohesion: 0.23
Nodes (8): View, MenuRow, .body, MenusTab, .body, .header, .itemList, .results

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

### Community 106 - "Snippets"
Cohesion: 0.27
Nodes (3): Snippets, Entry, SnippetsTests

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 110 - "AppKit"
Cohesion: 0.12
Nodes (7): AppKit, ApplicationServices, Combine, EventKit, Haptics, Actuator, Security

### Community 111 - "ControlsPanel"
Cohesion: 0.17
Nodes (11): ControlsPanel, .body, .power, .wifi, .wifiIcon, Pane, battery, bluetooth (+3 more)

### Community 112 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 116 - "SettingsScreen"
Cohesion: 0.10
Nodes (5): SettingsActivity, Listener, Page, SettingsScreen, TestActions

### Community 117 - "HistoryTools.kt"
Cohesion: 0.21
Nodes (3): HistoryTools, Item, Stats

### Community 120 - "SettingsPage"
Cohesion: 0.09
Nodes (20): Layers, SettingsPage, closed, dictation, general, home, menuBar, notch (+12 more)

### Community 122 - "os"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

### Community 125 - "Kind"
Cohesion: 0.21
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 130 - "DS"
Cohesion: 0.28
Nodes (3): DS, .split, .body

### Community 131 - "Updater"
Cohesion: 0.07
Nodes (22): UpdateRow, .body, .detail, .title, Updater, .automatic, Build, .currentBuild (+14 more)

### Community 132 - "SettingsTab"
Cohesion: 0.28
Nodes (4): TimeLeft, SettingsTab, .textModelStatus, .modelDetail

### Community 133 - "State"
Cohesion: 0.22
Nodes (5): State, downloading, failed, missing, ready

### Community 135 - "EarView"
Cohesion: 0.29
Nodes (8): .body, .rightEar, EarView, .body, TimerText, .body, BatteryBadge, .body

### Community 136 - "model"
Cohesion: 0.25
Nodes (9): strategy, model, shard, name, quant, repo, fail-fast, matrix (+1 more)

### Community 138 - "Identifiable"
Cohesion: 0.04
Nodes (53): FocusLength, .id, long, short, .title, .work, GlowStrength, bold (+45 more)

### Community 139 - "Palette"
Cohesion: 0.09
Nodes (12): divider(), LevelMeter, matchSystemBars(), Palette, RecordButton, Mode, DISABLED, IDLE (+4 more)

### Community 140 - "with"
Cohesion: 0.22
Nodes (9): with, github-token, key, merge-multiple, name, path, pattern, retention-days (+1 more)

### Community 141 - "Permissions"
Cohesion: 0.18
Nodes (4): Permissions, .micStatus, done, .body

### Community 142 - ".body"
Cohesion: 0.33
Nodes (3): LevelBar, .body, .body

### Community 146 - "NotchRoot"
Cohesion: 0.16
Nodes (10): FrostedBlur, .body, GlassFill, .body, NotchFill, .body, NotchRoot, .body (+2 more)

### Community 149 - "ObservableObject"
Cohesion: 0.14
Nodes (5): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol

### Community 152 - "Foundation"
Cohesion: 0.14
Nodes (4): Foundation, LLMCheck, Demo, UpdateCheck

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

### Community 170 - "EngineError"
Cohesion: 0.15
Nodes (12): RecorderError, .errorDescription, noMic, startFailed, timedOut, EngineError, .errorDescription, libraryMissing (+4 more)

### Community 173 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

## Knowledge Gaps
- **410 isolated node(s):** `peek`, `hover`, `.id`, `.title`, `.detail` (+405 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1010 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **36 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `Hotkey`, `Page`, `AppKit`, `DictateTab`, `.shootNotch`, `ObservableObject`, `Engine`, `ModelStore`, `AppDelegate`, `NotchGeometry`, `Recorder`?**
  _High betweenness centrality (0.116) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchSettings` (e.g. with `.init()` and `.startReaders()`) actually correct?**
  _`NotchSettings` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `peek`, `hover`, `.id` to the rest of the system?**
  _410 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.0659536541889483 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `Recorder.kt`, `DictationScreen`, `.render`, `Engine`, `MainActivity.kt`, `Hotkey`, `Palette`, `TextTask`, `Mics`?**
  _High betweenness centrality (0.091) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **Should `DictationScreen` be split into smaller, more focused modules?**
  _Cohesion score 0.10837438423645321 - nodes in this community are weakly interconnected._