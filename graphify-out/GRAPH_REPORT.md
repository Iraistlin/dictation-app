# Graph Report - dictation-app  (2026-12-14)

## Corpus Check
- 142 files · ~115,151 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 2826 nodes · 5566 edges · 177 communities (131 shown, 46 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 398 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `c008dda7`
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
- DictationFormatter
- NookDriver.swift
- LLM
- SettingsScreen.kt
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
- FileTray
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
- publish-text-model.yml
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
- .shootNotch
- publish
- SystemControls
- on
- cleanup_eval.py
- HotkeyChoice
- StatusItems.swift
- env
- look
- AppDelegate
- Side by side: our app vs Wispr Flow vs Eloquent
- .applicationDidFinishLaunching
- ClipboardHistory
- TextModel
- .runMic
- ModelHost
- NookNotes
- House UI checklist
- Equatable
- NextMeeting
- like_eval.py
- NowPlaying
- steps
- inputs
- CleanupGuard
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
- API
- .render
- publish
- os
- on
- Engine
- .swiftlint.yml
- env
- PageHeader
- MenusTab
- env
- Mics
- CleanupGuardTests
- AppKit
- .format
- test_helper.py
- Ear
- SettingsActivity
- SettingsPage
- API
- OpenDelay
- Mover
- Kind
- Updater
- Type
- Tone
- TextTask
- TimerCard
- model
- NotchTabs.swift
- Identifiable
- RecordButton
- with
- Permissions
- RewriteCheck
- XCTestCase
- ClosedNotch
- BarsView
- NotchGeometry
- DS
- ObservableObject
- DictationFormatterTests
- LockedFlag
- .fillIn
- FocusLength
- RecordButton
- .body
- CameraView
- NotchGeometry
- Track
- OtherCopies
- teacher
- Status
- Kind
- baselines
- TextTasksTest
- Bool
- MusicSides
- Accent
- teacher_run
- TextWatcher
- EngineError
- Access
- env
- Snippets
- VisualEffect
- Listener

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 87 edges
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
- `House UI checklist` --references--> `FlowLayout`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `One component system, every state` --references--> `FlowLayout`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `The rules` --references--> `FlowLayout`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift

## Import Cycles
- None detected.

## Communities (177 total, 46 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.10
Nodes (8): CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests, WordLearnerTests

### Community 1 - "AppSettings"
Cohesion: 0.08
Nodes (25): Layers, MainView, .body, SidebarFooter, .body, .dot, .line, .body (+17 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "HistoryEntry"
Cohesion: 0.05
Nodes (20): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+12 more)

### Community 6 - "NotchView.swift"
Cohesion: 0.18
Nodes (9): CoverArt, .body, EarWidthKey, NotchChips, .body, NotchStyle, OpenNotch, .body (+1 more)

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
Cohesion: 0.20
Nodes (10): DictationFormatter, Piece, dash, join, lineBreak, mark, open, word (+2 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.12
Nodes (37): act(), alive(), all(), attr(), backdrop(), click(), clickThrough(), closeNotch() (+29 more)

### Community 18 - "LLM"
Cohesion: 0.14
Nodes (7): LLM, .hasModel, .hostName, .isLoaded, .isLoadedNow, .modelURL, .residentBytes

### Community 20 - "Test"
Cohesion: 0.06
Nodes (13): HistoryTools, Item, Stats, CommonWords, NameFixer, Piece, WordLearner, Suggestion (+5 more)

### Community 21 - "CardLabel"
Cohesion: 0.17
Nodes (14): BatteryCard, .body, CardLabel, .body, ControlButton, HomeTab, .body, MeetingCard (+6 more)

### Community 22 - "Tab"
Cohesion: 0.13
Nodes (11): Tab, dictation, home, .icon, .id, menus, settings, .size (+3 more)

### Community 23 - "steps"
Cohesion: 0.23
Nodes (16): steps, steps, steps, steps, continue-on-error, id, if, name (+8 more)

### Community 24 - "Engine"
Cohesion: 0.11
Nodes (11): Phase, idle, .isRecording, recording, working, Engine, .hostName, .isLoaded (+3 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (14): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+6 more)

### Community 27 - "Leftovers"
Cohesion: 0.22
Nodes (3): Leftovers, Item, Scan

### Community 30 - "Recorder"
Cohesion: 0.10
Nodes (5): Recorder, .isRecording, Link, .peakLevel, Wav

### Community 31 - "String"
Cohesion: 0.18
Nodes (9): .wordList, WordList, CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol (+1 more)

### Community 32 - "SetupCard"
Cohesion: 0.24
Nodes (6): SetupCard, .allSet, .doneCount, .downloadFraction, StepRow, .body

### Community 33 - "Recorder.kt"
Cohesion: 0.11
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "PillModel"
Cohesion: 0.10
Nodes (20): .body, .keySymbol, .body, .leftEar, .peek, KeyCap, .body, Phase (+12 more)

### Community 35 - "FileTray"
Cohesion: 0.18
Nodes (10): FileTray, Item, FilesCard, .body, .dropHint, FileTile, .body, TrayTab (+2 more)

### Community 36 - "NotchSettings"
Cohesion: 0.07
Nodes (24): NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch, .haptics, .hidden (+16 more)

### Community 37 - "ToolsTab.swift"
Cohesion: 0.23
Nodes (7): MirrorCard, .body, NoteEditor, .body, NoteWindow, ToolsTab, .body

### Community 38 - "Task"
Cohesion: 0.13
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 39 - "Design.swift"
Cohesion: 0.13
Nodes (4): AdaptiveLabelStyle, FlowLayout, Row, HoverGrow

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
Cohesion: 0.23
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

### Community 48 - "Foundation"
Cohesion: 0.13
Nodes (6): AudioToolbox, CoreAudio, CoreWLAN, Foundation, IOBluetooth, LLMCheck

### Community 50 - "DictateTab"
Cohesion: 0.15
Nodes (8): DictateTab, .askBox, .body, .notesShown, .recording, .usualRewrite, .wordCount, Tip

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.13
Nodes (5): MenuItem, MenuReader, .query, TopMenu, .body

### Community 53 - "NotchModel"
Cohesion: 0.07
Nodes (23): NotchModel, .earWidth, Flash, charging, lowBattery, timerDone, .sharesMusic, .showsEars (+15 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "GlowView"
Cohesion: 0.20
Nodes (7): BreathingGlow, GlowView, .barRect, .barWidth, .color, .edge, .motion

### Community 56 - "SettingsTab"
Cohesion: 0.16
Nodes (7): TimeLeft, LevelBar, .body, SettingsTab, .body, .textModelStatus, .modelDetail

### Community 57 - "NotchPanel"
Cohesion: 0.10
Nodes (4): FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain

### Community 60 - "DictationText"
Cohesion: 0.19
Nodes (4): AVFoundation, DictationText, SwiftUI, XCTest

### Community 61 - ".shootNotch"
Cohesion: 0.22
Nodes (6): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens

### Community 62 - "publish"
Cohesion: 0.17
Nodes (12): publish, publish-look, permissions, contents, if, if, needs, permissions (+4 more)

### Community 63 - "SystemControls"
Cohesion: 0.07
Nodes (26): ControlCard, ControlsPanel, .bluetooth, .body, .power, .sound, .wifi, .wifiIcon (+18 more)

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 67 - "HotkeyChoice"
Cohesion: 0.06
Nodes (19): ApplicationServices, Notes for Copilot, Hotkey, Inserter, .hasAccessibility, Outcome, copied, pasted (+11 more)

### Community 68 - "StatusItems.swift"
Cohesion: 0.12
Nodes (12): .body, BluetoothGlyph, .body, ClockText, .body, StatusButtonStyle, StatusStrip, .body (+4 more)

### Community 69 - "env"
Cohesion: 0.33
Nodes (6): env, CRISPASR_SHA, LLAMA_TAG, LLM_REPO, MODEL_URL, MRA_SHA

### Community 70 - "look"
Cohesion: 0.25
Nodes (8): runs-on, timeout-minutes, jobs, build, look, needs, runs-on, timeout-minutes

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - ".applicationDidFinishLaunching"
Cohesion: 0.19
Nodes (3): LoginItem, .isOn, MicWatcher

### Community 74 - "ClipboardHistory"
Cohesion: 0.11
Nodes (8): ClipboardHistory, Clip, NookData, .folder, ClipboardCard, .body, ClipRow, .body

### Community 77 - "ModelHost"
Cohesion: 0.20
Nodes (5): HostedModel, ModelHost, Entry, .oneAtATime, NSLock

### Community 78 - "NookNotes"
Cohesion: 0.26
Nodes (9): NookNotes, .note, .openCount, Saved, Todo, TodoRow, .body, TodosCard (+1 more)

### Community 79 - "House UI checklist"
Cohesion: 0.15
Nodes (11): FlowRow, hangQuote(), Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched), One component system, every state, The rules (+3 more)

### Community 80 - "Equatable"
Cohesion: 0.29
Nodes (3): Snippets, Entry, SnippetsTests

### Community 81 - "NextMeeting"
Cohesion: 0.16
Nodes (3): .content, NextMeeting, Meeting

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "NowPlaying"
Cohesion: 0.12
Nodes (11): NowPlaying, .available, Command, next, pause, play, previous, toggle (+3 more)

### Community 84 - "steps"
Cohesion: 0.27
Nodes (11): steps, RESUME, continue-on-error, env, if, name, run, timeout-minutes (+3 more)

### Community 85 - "inputs"
Cohesion: 0.14
Nodes (14): default, description, required, default, description, required, extra_run, extra_run2 (+6 more)

### Community 86 - "CleanupGuard"
Cohesion: 0.22
Nodes (7): CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL, EMPTY

### Community 87 - "rewrite-train.yml"
Cohesion: 0.12
Nodes (16): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, jobs, train (+8 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 90 - "Dictator"
Cohesion: 0.12
Nodes (4): Dictator, PillPanel, .canBecomeKey, .canBecomeMain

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

### Community 97 - "API"
Cohesion: 0.15
Nodes (7): API, LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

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

### Community 106 - "MenusTab"
Cohesion: 0.22
Nodes (7): MenuRow, .body, MenusTab, .header, .itemList, .results, .searchField

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 110 - "AppKit"
Cohesion: 0.14
Nodes (6): AppKit, Combine, EventKit, Haptics, Actuator, ServiceManagement

### Community 111 - ".format"
Cohesion: 0.26
Nodes (3): Command, Config, Word

### Community 112 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 120 - "SettingsPage"
Cohesion: 0.20
Nodes (10): SettingsPage, closed, dictation, general, home, menuBar, notch, tabs (+2 more)

### Community 125 - "OpenDelay"
Cohesion: 0.11
Nodes (18): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+10 more)

### Community 130 - "Kind"
Cohesion: 0.17
Nodes (6): StrayFiles, Kind, model, releaseZip, StrayFilesTests, FormatterNamesTests

### Community 131 - "Updater"
Cohesion: 0.07
Nodes (22): .body, .detail, UpdateCheck, Updater, .automatic, Build, .currentBuild, State (+14 more)

### Community 132 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 133 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 134 - "TextTask"
Cohesion: 0.15
Nodes (11): TextTask, CASUAL, CLEANUP, FORMAL, FRIENDLY, INSTRUCT, KEYPOINTS, LONG (+3 more)

### Community 135 - "TimerCard"
Cohesion: 0.15
Nodes (9): .body, PressGrow, NoteCard, .body, TimerCard, .body, .idle, ToolCard (+1 more)

### Community 136 - "model"
Cohesion: 0.25
Nodes (9): strategy, model, shard, name, quant, repo, fail-fast, matrix (+1 more)

### Community 137 - "NotchTabs.swift"
Cohesion: 0.13
Nodes (30): View, AccentSwatches, .body, ClosedOptions, .body, ClosedPreview, EarPicker, .body (+22 more)

### Community 138 - "Identifiable"
Cohesion: 0.07
Nodes (28): HapticStrength, .id, light, medium, strong, .title, Motion, bars (+20 more)

### Community 139 - "RecordButton"
Cohesion: 0.16
Nodes (8): RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING, Spring

### Community 140 - "with"
Cohesion: 0.22
Nodes (9): with, github-token, key, merge-multiple, name, path, pattern, retention-days (+1 more)

### Community 141 - "Permissions"
Cohesion: 0.18
Nodes (4): Permissions, .micStatus, done, .body

### Community 144 - "ClosedNotch"
Cohesion: 0.33
Nodes (7): .rightEar, EarView, .body, TimerText, .body, BatteryBadge, .body

### Community 145 - "BarsView"
Cohesion: 0.29
Nodes (3): MusicBars, BarsView, .intrinsicContentSize

### Community 146 - "NotchGeometry"
Cohesion: 0.22
Nodes (3): NotchShape, .animatableData, .body

### Community 149 - "ObservableObject"
Cohesion: 0.18
Nodes (6): IOKit.ps, BatteryMonitor, BatteryState, .detail, .symbol, .body

### Community 150 - "DictationFormatterTests"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 151 - "LockedFlag"
Cohesion: 0.20
Nodes (8): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value

### Community 153 - "FocusLength"
Cohesion: 0.29
Nodes (7): FocusLength, .id, long, .rest, short, .title, .work

### Community 154 - "RecordButton"
Cohesion: 0.15
Nodes (4): divider(), LevelMeter, matchSystemBars(), Palette

### Community 155 - ".body"
Cohesion: 0.16
Nodes (10): FrostedBlur, .body, GlassFill, .body, NotchFill, .body, NotchMotion, .openIn (+2 more)

### Community 158 - "Track"
Cohesion: 0.33
Nodes (3): .body, Track, trackTime()

### Community 160 - "teacher"
Cohesion: 0.40
Nodes (5): teacher, if, name, runs-on, timeout-minutes

### Community 161 - "Status"
Cohesion: 0.40
Nodes (5): Status, loading, noAccess, noMenus, ready

### Community 162 - "Kind"
Cohesion: 0.22
Nodes (9): Kind, dash, join, mark, newline, open, paragraph, paren (+1 more)

### Community 163 - "baselines"
Cohesion: 0.50
Nodes (4): name, runs-on, timeout-minutes, baselines

### Community 165 - "Bool"
Cohesion: 0.43
Nodes (3): MenuBarHider, .isHidden, .body

### Community 166 - "MusicSides"
Cohesion: 0.29
Nodes (7): MusicSides, brief, .detail, .id, share, takeOver, .title

### Community 167 - "Accent"
Cohesion: 0.22
Nodes (8): Accent, blue, .color, graphite, .id, system, .title, violet

### Community 168 - "teacher_run"
Cohesion: 0.50
Nodes (4): teacher_run, default, description, required

### Community 170 - "EngineError"
Cohesion: 0.15
Nodes (12): RecorderError, .errorDescription, noMic, startFailed, timedOut, EngineError, .errorDescription, libraryMissing (+4 more)

### Community 172 - "Access"
Cohesion: 0.40
Nodes (4): Access, denied, granted, unknown

### Community 173 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

## Knowledge Gaps
- **403 isolated node(s):** `.canBecomeKey`, `.canBecomeMain`, `.center`, `.entry`, `.cleanMode` (+398 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1001 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **46 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `AppSettings`, `HotkeyChoice`, `AppDelegate`, `.applicationDidFinishLaunching`, `AppKit`, `DictateTab`, `NotchModel`, `Engine`, `NotchPanel`, `ModelStore`, `.shootNotch`, `Recorder`?**
  _High betweenness centrality (0.126) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchSettings` (e.g. with `.init()` and `.startReaders()`) actually correct?**
  _`NotchSettings` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.canBecomeKey`, `.canBecomeMain`, `.center` to the rest of the system?**
  _403 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.fix` be split into smaller, more focused modules?**
  _Cohesion score 0.09743589743589744 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `Recorder.kt`, `DictationScreen`, `.render`, `HotkeyChoice`, `Engine`, `MainActivity.kt`, `TextModel`, `Mics`, `RecordButton`?**
  _High betweenness centrality (0.094) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.0812807881773399 - nodes in this community are weakly interconnected._