# Graph Report - dictation-app  (2026-12-14)

## Corpus Check
- 142 files · ~116,541 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 2855 nodes · 5624 edges · 174 communities (135 shown, 39 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 399 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `5c9f67eb`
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
- Updater
- on
- cleanup_eval.py
- SettingsActivity
- SidebarFooter
- env
- look
- NookNotes
- Side by side: our app vs Wispr Flow vs Eloquent
- Leftovers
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
- AppSettings
- test_helper.py
- Ear
- SettingsScreen
- HistoryTools.kt
- SettingsPage
- os
- Kind
- .fix
- CameraView
- API
- UpdateError
- SettingsTab
- State
- NotchShape
- HistoryTab
- model
- Design.swift
- Identifiable
- Palette
- with
- Permissions
- .body
- .startReaders
- Mover
- PillModel
- NotchRoot
- API
- ObservableObject
- LockedFlag
- String
- Foundation
- Type
- GlowStrength
- CleanupGuardTests
- Command
- NotchGeometry
- Track
- MusicSides
- teacher
- OtherCopies
- State
- baselines
- .fillIn
- Haptics
- Tone
- Accent
- teacher_run
- Status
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
- `Known gaps` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `One component system, every state` --references--> `Panel`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Components.swift
- `Layers` --references--> `SettingsTab`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/SettingsTab.swift
- `House UI checklist` --references--> `LevelMeter`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `One component system, every state` --references--> `LevelMeter`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (174 total, 39 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.27
Nodes (3): .body, CommonWords, WordLearner

### Community 1 - "AppSettings"
Cohesion: 0.11
Nodes (12): .wordList, HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode, .label (+4 more)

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
Cohesion: 0.17
Nodes (10): .leftEar, CoverArt, .body, EarWidthKey, NotchChips, .body, NotchStyle, OpenNotch (+2 more)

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

### Community 16 - "Equatable"
Cohesion: 0.10
Nodes (22): DictationFormatter, Command, Config, Kind, dash, join, mark, newline (+14 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (39): act(), alive(), all(), attr(), backdrop(), chips(), click(), clickThrough() (+31 more)

### Community 18 - "LLM"
Cohesion: 0.12
Nodes (8): LLM, .hasModel, .hostName, .isLoaded, .isLoadedNow, .modelURL, .residentBytes, LLMCheck

### Community 20 - "Test"
Cohesion: 0.07
Nodes (10): CommonWords, NameFixer, Piece, WordLearner, Suggestion, CleanupGuardTest, HistoryToolsTest, NameFixerTest (+2 more)

### Community 21 - "CardLabel"
Cohesion: 0.13
Nodes (18): BatteryCard, .body, CardLabel, .body, ControlButton, .body, HomeTab, .body (+10 more)

### Community 22 - "Tab"
Cohesion: 0.15
Nodes (11): Tab, dictation, home, .icon, .id, menus, settings, .size (+3 more)

### Community 23 - "steps"
Cohesion: 0.23
Nodes (16): steps, steps, steps, steps, continue-on-error, id, if, name (+8 more)

### Community 24 - "Engine"
Cohesion: 0.15
Nodes (6): Engine, .hostName, .isLoaded, .isLoadedNow, .residentBytes, Result

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.13
Nodes (9): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+1 more)

### Community 27 - "AppDelegate"
Cohesion: 0.09
Nodes (4): AppDelegate, LoginItem, .isOn, MicWatcher

### Community 30 - "Recorder"
Cohesion: 0.09
Nodes (5): Recorder, .isRecording, Link, .peakLevel, Wav

### Community 31 - "String"
Cohesion: 0.22
Nodes (7): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 32 - "SystemControls"
Cohesion: 0.06
Nodes (28): ControlCard, ControlsPanel, .bluetooth, .body, .power, .sound, .wifi, .wifiIcon (+20 more)

### Community 33 - "Recorder.kt"
Cohesion: 0.10
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "PillModel"
Cohesion: 0.08
Nodes (22): One component system, every state, .keySymbol, Tip, .body, .peek, KeyCap, .body, Phase (+14 more)

### Community 35 - "FileTray"
Cohesion: 0.18
Nodes (10): FileTray, Item, FilesCard, .body, .dropHint, FileTile, .body, TrayTab (+2 more)

### Community 36 - "NotchSettings"
Cohesion: 0.06
Nodes (31): MenuBarHider, .isHidden, NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch (+23 more)

### Community 37 - "NotchTabs.swift"
Cohesion: 0.12
Nodes (26): AccentSwatches, .body, ClosedOptions, .body, ClosedPreview, .body, EarPicker, .body (+18 more)

### Community 38 - "Task"
Cohesion: 0.13
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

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
Cohesion: 0.10
Nodes (17): .body, .rightEar, EarView, .body, TimerText, .body, BatteryBadge, .body (+9 more)

### Community 49 - "ToolsTab.swift"
Cohesion: 0.17
Nodes (11): MirrorCard, .body, NoteEditor, .body, NoteWindow, TimerCard, .body, ToolCard (+3 more)

### Community 50 - "DictateTab"
Cohesion: 0.19
Nodes (6): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.13
Nodes (5): MenuItem, MenuReader, .query, TopMenu, .body

### Community 53 - "NotchModel"
Cohesion: 0.12
Nodes (11): NotchModel, .earWidth, .sharesMusic, .showsEars, .showsMusic, .showsPeek, .showsTimer, .order (+3 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "GlowView"
Cohesion: 0.29
Nodes (3): MusicBars, BarsView, .intrinsicContentSize

### Community 56 - "SetupCard"
Cohesion: 0.24
Nodes (6): SetupCard, .allSet, .doneCount, .downloadFraction, StepRow, .body

### Community 57 - "NotchPanel"
Cohesion: 0.10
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

### Community 63 - "Updater"
Cohesion: 0.19
Nodes (6): .body, Updater, .automatic, Build, .currentBuild, Security

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 68 - "SidebarFooter"
Cohesion: 0.18
Nodes (7): SidebarFooter, .body, .dot, .line, DictationFormatterTests, Case, ParseError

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
Cohesion: 0.27
Nodes (3): Leftovers, Item, Scan

### Community 74 - "ClipboardHistory"
Cohesion: 0.11
Nodes (8): ClipboardHistory, Clip, NookData, .folder, ClipboardCard, .body, ClipRow, .body

### Community 75 - "TextTask"
Cohesion: 0.05
Nodes (22): TextModel, Failed, CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL (+14 more)

### Community 77 - "ModelHost"
Cohesion: 0.20
Nodes (5): HostedModel, ModelHost, Entry, .oneAtATime, NSLock

### Community 78 - "GlowView"
Cohesion: 0.16
Nodes (10): BreathingGlow, GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion (+2 more)

### Community 79 - "House UI checklist"
Cohesion: 0.14
Nodes (10): FlowRow, hangQuote(), Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched), The rules, DS (+2 more)

### Community 80 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 81 - "NextMeeting"
Cohesion: 0.12
Nodes (7): .content, NextMeeting, Access, denied, granted, unknown, Meeting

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
Cohesion: 0.05
Nodes (17): Notes for Copilot, Dictator, Phase, idle, .isRecording, recording, working, Hotkey (+9 more)

### Community 91 - "Page"
Cohesion: 0.25
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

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
Cohesion: 0.29
Nodes (5): History, Entry, HistoryActivity, dp(), rounded()

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "View"
Cohesion: 0.22
Nodes (7): MenuRow, .body, MenusTab, .header, .itemList, .results, .searchField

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
Cohesion: 0.24
Nodes (8): PageHeader, .body, Panel, .body, Token, .body, .body, .body

### Community 106 - "Snippets"
Cohesion: 0.31
Nodes (3): Snippets, Entry, SnippetsTests

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 110 - "AppKit"
Cohesion: 0.14
Nodes (8): AppKit, ApplicationServices, AudioToolbox, Combine, CoreAudio, CoreWLAN, EventKit, IOBluetooth

### Community 111 - "AppSettings"
Cohesion: 0.12
Nodes (15): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+7 more)

### Community 112 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 116 - "SettingsScreen"
Cohesion: 0.19
Nodes (3): Page, SettingsScreen, TestActions

### Community 117 - "HistoryTools.kt"
Cohesion: 0.21
Nodes (3): HistoryTools, Item, Stats

### Community 120 - "SettingsPage"
Cohesion: 0.20
Nodes (10): SettingsPage, closed, dictation, general, home, menuBar, notch, tabs (+2 more)

### Community 122 - "os"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

### Community 125 - "Kind"
Cohesion: 0.21
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 127 - "CameraView"
Cohesion: 0.18
Nodes (3): CameraPreview, CameraView, VisualEffect

### Community 130 - "API"
Cohesion: 0.15
Nodes (7): API, LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

### Community 131 - "UpdateError"
Cohesion: 0.10
Nodes (9): .detail, UpdateCheck, UpdateError, badReply, .errorDescription, notOurs, readOnly, signature (+1 more)

### Community 132 - "SettingsTab"
Cohesion: 0.28
Nodes (4): TimeLeft, SettingsTab, .textModelStatus, .modelDetail

### Community 133 - "State"
Cohesion: 0.22
Nodes (5): State, downloading, failed, missing, ready

### Community 135 - "HistoryTab"
Cohesion: 0.21
Nodes (8): Layers, HistoryTab, .groups, MainView, .body, .body, SnippetsTab, WordsTab

### Community 136 - "model"
Cohesion: 0.25
Nodes (9): strategy, model, shard, name, quant, repo, fail-fast, matrix (+1 more)

### Community 137 - "Design.swift"
Cohesion: 0.16
Nodes (5): AdaptiveLabelStyle, HoverGrow, View, StatsRow, .body

### Community 138 - "Identifiable"
Cohesion: 0.05
Nodes (43): FocusLength, .id, long, .rest, short, .title, .work, HapticStrength (+35 more)

### Community 139 - "Palette"
Cohesion: 0.10
Nodes (11): divider(), LevelMeter, Palette, RecordButton, Mode, DISABLED, IDLE, LISTENING (+3 more)

### Community 140 - "with"
Cohesion: 0.22
Nodes (9): with, github-token, key, merge-multiple, name, path, pattern, retention-days (+1 more)

### Community 141 - "Permissions"
Cohesion: 0.18
Nodes (4): Permissions, .micStatus, done, .body

### Community 142 - ".body"
Cohesion: 0.33
Nodes (3): LevelBar, .body, .body

### Community 143 - ".startReaders"
Cohesion: 0.17
Nodes (4): Flash, charging, lowBattery, timerDone

### Community 145 - "PillModel"
Cohesion: 0.18
Nodes (8): ClosedNotch, .musicEars, .musicShared, .timerEars, NotchRoot, .flare, .radius, PillModel

### Community 146 - "NotchRoot"
Cohesion: 0.24
Nodes (7): FrostedBlur, .body, GlassFill, .body, NotchFill, .body, .body

### Community 149 - "ObservableObject"
Cohesion: 0.16
Nodes (6): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol, .body

### Community 150 - "LockedFlag"
Cohesion: 0.20
Nodes (8): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value

### Community 151 - "String"
Cohesion: 0.33
Nodes (4): NameFixer, Piece, Suggestion, .entry

### Community 152 - "Foundation"
Cohesion: 0.12
Nodes (3): Foundation, LiveText, LiveTextTests

### Community 153 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 154 - "GlowStrength"
Cohesion: 0.20
Nodes (9): GlowStrength, bold, .core, .id, normal, .radius, .rim, subtle (+1 more)

### Community 156 - "Command"
Cohesion: 0.25
Nodes (6): Command, next, pause, play, previous, toggle

### Community 158 - "Track"
Cohesion: 0.23
Nodes (4): TrackProgress, .body, Track, trackTime()

### Community 159 - "MusicSides"
Cohesion: 0.29
Nodes (7): MusicSides, brief, .detail, .id, share, takeOver, .title

### Community 160 - "teacher"
Cohesion: 0.40
Nodes (5): teacher, if, name, runs-on, timeout-minutes

### Community 162 - "State"
Cohesion: 0.29
Nodes (7): State, available, checking, failed, idle, installing, upToDate

### Community 163 - "baselines"
Cohesion: 0.50
Nodes (4): name, runs-on, timeout-minutes, baselines

### Community 166 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 167 - "Accent"
Cohesion: 0.22
Nodes (8): Accent, blue, .color, graphite, .id, system, .title, violet

### Community 168 - "teacher_run"
Cohesion: 0.50
Nodes (4): teacher_run, default, description, required

### Community 169 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

### Community 170 - "EngineError"
Cohesion: 0.15
Nodes (12): RecorderError, .errorDescription, noMic, startFailed, timedOut, EngineError, .errorDescription, libraryMissing (+4 more)

### Community 173 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

## Knowledge Gaps
- **412 isolated node(s):** `.flare`, `.radius`, `.musicEars`, `.musicShared`, `.timerEars` (+407 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1014 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **39 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `SidebarFooter`, `AppKit`, `DictateTab`, `ObservableObject`, `Engine`, `NotchPanel`, `ModelStore`, `AppDelegate`, `.shootNotch`, `Recorder`?**
  _High betweenness centrality (0.131) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchSettings` (e.g. with `.init()` and `.startReaders()`) actually correct?**
  _`NotchSettings` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.flare`, `.radius`, `.musicEars` to the rest of the system?**
  _412 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.1111111111111111 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `Recorder.kt`, `DictationScreen`, `.render`, `Engine`, `MainActivity.kt`, `TextTask`, `Mics`, `Dictator`?**
  _High betweenness centrality (0.098) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **Should `DictationScreen` be split into smaller, more focused modules?**
  _Cohesion score 0.11904761904761904 - nodes in this community are weakly interconnected._