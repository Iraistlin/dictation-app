# Graph Report - dictation-app  (2026-12-15)

## Corpus Check
- 145 files · ~121,865 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 27 file(s) not represented in the graph (top: .xml 18, (none) 5, .keystore 1)

## Summary
- 2970 nodes · 5859 edges · 179 communities (136 shown, 43 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 409 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `57c56439`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- String
- TextModel
- Actions
- DictationFormatter
- steps
- CaseIterable
- SystemControls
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
- ModelHost
- NotchMotion
- Inserter
- Task
- CGFloat
- graph.yml
- mac.yml
- .missingNumbers
- dictllm.c
- FakeModel
- NookTimer
- rewrite-retry-eval.yml
- publish-text-model.yml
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
- House UI checklist
- FileTray
- NextMeeting
- like_eval.py
- Command
- steps
- inputs
- DictationText
- rewrite-train.yml
- gen_rewrites.py
- json
- Dictator
- FlowLayout
- Motion
- resume_run
- with
- build.yml
- jobs
- EngineError
- .render
- publish
- .init
- on
- Engine
- .swiftlint.yml
- env
- PageHeader
- .refresh
- env
- Mics
- .isRequest
- AppKit
- AppSettings
- test_helper.py
- Ear
- SettingsScreen
- DictationScreen
- SettingsPage
- Holder
- Kind
- Tab
- NextMeeting
- API
- Updater
- TimerCard
- BarsView
- StatusStrip
- Type
- Tone
- XCTestCase
- HistoryTools.kt
- Palette
- .startReaders
- Permissions
- Accent
- Phase
- Haptics
- model
- GlassFill
- with
- .shootNotch
- NotchTabs.swift
- CleanupGuardTests
- ObservableObject
- ControlCard
- GlowStrength
- API
- CameraView
- OtherCopies
- Track
- Hotkey
- SettingsTab
- DictationPlace
- SettingsTab
- .tail
- NowPlaying
- MusicSides
- Preferred
- Command
- Pane
- Style
- VisualEffect
- Snippets
- env
- teacher
- .now
- baselines
- .write
- teacher_run

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 94 edges
2. `NotchModel` - 56 edges
3. `MainActivity` - 38 edges
4. `DictationScreen` - 38 edges
5. `ModelStore` - 38 edges
6. `NowPlaying` - 37 edges
7. `Dictator` - 37 edges
8. `LLM` - 36 edges
9. `MenuReader` - 35 edges
10. `AppSettings` - 34 edges

## Surprising Connections (you probably didn't know these)
- `Known gaps` --references--> `ModelHost`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/DictationText/ModelHost.swift
- `Adding things` --references--> `Task`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/LLM.swift
- `Layers` --references--> `SettingsTab`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/SettingsTab.swift
- `One component system, every state` --references--> `Panel`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Components.swift
- `House UI checklist` --references--> `Palette`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (179 total, 43 thin omitted)

### Community 0 - "String"
Cohesion: 0.12
Nodes (8): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 3 - "DictationFormatter"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "CaseIterable"
Cohesion: 0.15
Nodes (12): HapticStrength, .id, light, medium, strong, .title, OpenStyle, .detail (+4 more)

### Community 6 - "SystemControls"
Cohesion: 0.14
Nodes (7): .body, .sound, SystemControls, .canSetBluetooth, Device, .id, Output

### Community 8 - "Ui.kt"
Cohesion: 0.09
Nodes (18): afterTextChanged(), TextWatcher, ButtonKind, FILLED, OUTLINED, TEXT, TONAL, divider() (+10 more)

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
Cohesion: 0.12
Nodes (8): .usualRewrite, LLM, .hasModel, .hostName, .isLoaded, .isLoadedNow, .modelURL, .residentBytes

### Community 20 - "Test"
Cohesion: 0.07
Nodes (10): CommonWords, NameFixer, Piece, WordLearner, Suggestion, CleanupGuardTest, HistoryToolsTest, NameFixerTest (+2 more)

### Community 21 - "CardLabel"
Cohesion: 0.12
Nodes (18): BatteryCard, .body, CardLabel, .body, ControlButton, .body, HomeTab, .body (+10 more)

### Community 22 - "NotchSettings"
Cohesion: 0.06
Nodes (35): NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch, FocusLength, .id (+27 more)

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
Cohesion: 0.09
Nodes (14): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL, .progress (+6 more)

### Community 27 - "AppDelegate"
Cohesion: 0.10
Nodes (3): AppDelegate, LoginItem, .isOn

### Community 30 - "Recorder"
Cohesion: 0.09
Nodes (9): Recorder, .isRecording, Link, .peakLevel, RecorderError, .errorDescription, noMic, startFailed (+1 more)

### Community 31 - "String"
Cohesion: 0.22
Nodes (7): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty

### Community 32 - "HistoryEntry"
Cohesion: 0.05
Nodes (19): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+11 more)

### Community 33 - "Recorder.kt"
Cohesion: 0.10
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 34 - "PillModel"
Cohesion: 0.09
Nodes (22): .body, .keySymbol, .peek, KeyCap, .body, PillModel, Phase, hidden (+14 more)

### Community 35 - "ModelHost"
Cohesion: 0.20
Nodes (5): HostedModel, ModelHost, Entry, .oneAtATime, NSLock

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
Cohesion: 0.10
Nodes (7): AdaptiveLabelStyle, DS, HangingQuote, .body, HoverGrow, .split, .body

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
Cohesion: 0.22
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
Cohesion: 0.16
Nodes (9): AudioToolbox, CoreAudio, CoreWLAN, IOBluetooth, MicWatcher, .body, BluetoothGlyph, .body (+1 more)

### Community 49 - "NotchGeometry"
Cohesion: 0.22
Nodes (3): NotchGeometry, .summary, .screenFrame

### Community 50 - "DictateTab"
Cohesion: 0.17
Nodes (7): DictateTab, .askBox, .notesShown, .recording, .wordCount, Tip, .body

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.08
Nodes (17): MenuItem, MenuReader, .query, Status, loading, noAccess, noMenus, ready (+9 more)

### Community 53 - "NotchModel"
Cohesion: 0.11
Nodes (11): NotchModel, .earWidth, .sharesMusic, .showsEars, .showsMusic, .showsPeek, .showsTimer, .order (+3 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 56 - "SetupCard"
Cohesion: 0.07
Nodes (25): Layers, MainView, .body, Page, dictate, history, .icon, .id (+17 more)

### Community 57 - "NotchPanel"
Cohesion: 0.15
Nodes (3): NotchPanel, .canBecomeKey, .canBecomeMain

### Community 60 - "PillPanel"
Cohesion: 0.19
Nodes (4): Demo, PillPanel, .canBecomeKey, .canBecomeMain

### Community 61 - ".shootNotch"
Cohesion: 0.16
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
Nodes (22): ClosedNotch, .leftEar, .musicEars, .musicShared, .rightEar, .timerEars, CoverArt, .body (+14 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "Leftovers"
Cohesion: 0.16
Nodes (5): Leftovers, Item, Scan, Mover, .realBundleURL

### Community 74 - "ClipboardHistory"
Cohesion: 0.12
Nodes (8): ClipboardHistory, Clip, NookData, .folder, ClipboardCard, .body, ClipRow, .body

### Community 75 - "TextTask"
Cohesion: 0.07
Nodes (20): CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL, EMPTY, RewriteCheck (+12 more)

### Community 76 - "os"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

### Community 77 - "LockedFlag"
Cohesion: 0.20
Nodes (8): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, LockedFlag, .value

### Community 78 - "GlowView"
Cohesion: 0.16
Nodes (9): GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion, .sparkWidth (+1 more)

### Community 79 - "House UI checklist"
Cohesion: 0.16
Nodes (9): FlowRow, hangQuote(), LevelMeter, Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched), One component system, every state (+1 more)

### Community 80 - "FileTray"
Cohesion: 0.19
Nodes (10): FileTray, Item, FilesCard, .body, .dropHint, FileTile, .body, TrayTab (+2 more)

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "Command"
Cohesion: 0.25
Nodes (6): Command, next, pause, play, previous, toggle

### Community 84 - "steps"
Cohesion: 0.27
Nodes (11): steps, RESUME, continue-on-error, env, if, name, run, timeout-minutes (+3 more)

### Community 85 - "inputs"
Cohesion: 0.14
Nodes (14): default, description, required, default, description, required, extra_run, extra_run2 (+6 more)

### Community 86 - "DictationText"
Cohesion: 0.11
Nodes (8): AVFoundation, DictationText, Foundation, LLMCheck, UpdateCheck, ServiceManagement, SwiftUI, XCTest

### Community 87 - "rewrite-train.yml"
Cohesion: 0.12
Nodes (16): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, jobs, train (+8 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "json"
Cohesion: 0.26
Nodes (8): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request()

### Community 91 - "FlowLayout"
Cohesion: 0.27
Nodes (3): FlowLayout, Row, .body

### Community 92 - "Motion"
Cohesion: 0.13
Nodes (13): MenuBarHider, .isHidden, Motion, bars, breathe, .detail, .glows, .id (+5 more)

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

### Community 97 - "EngineError"
Cohesion: 0.29
Nodes (7): EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed

### Community 98 - ".render"
Cohesion: 0.31
Nodes (3): History, Entry, HistoryActivity

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 102 - "Engine"
Cohesion: 0.12
Nodes (3): Download, Engine, Result

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - "PageHeader"
Cohesion: 0.27
Nodes (8): PageHeader, .body, Panel, Token, .body, View, .body, .body

### Community 106 - ".refresh"
Cohesion: 0.16
Nodes (10): .body, BatteryBadge, .body, ClockText, .body, .body, SystemStatus, .macOSMajor (+2 more)

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 110 - "AppKit"
Cohesion: 0.11
Nodes (8): AppKit, ApplicationServices, Combine, EventKit, ImageIO, cover(), MediaPlayer, Security

### Community 111 - "AppSettings"
Cohesion: 0.07
Nodes (27): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+19 more)

### Community 112 - "test_helper.py"
Cohesion: 0.14
Nodes (3): ask(), prompt(), read_line()

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 116 - "SettingsScreen"
Cohesion: 0.17
Nodes (3): Page, SettingsScreen, TestActions

### Community 120 - "SettingsPage"
Cohesion: 0.12
Nodes (15): SettingsPage, closed, dictation, general, home, menuBar, notch, tabs (+7 more)

### Community 122 - "Holder"
Cohesion: 0.20
Nodes (3): AppKitGlass, Holder, .isFlipped

### Community 125 - "Kind"
Cohesion: 0.23
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "Tab"
Cohesion: 0.15
Nodes (11): Tab, dictation, home, .icon, .id, menus, settings, .size (+3 more)

### Community 127 - "NextMeeting"
Cohesion: 0.23
Nodes (5): NextMeeting, Access, denied, granted, unknown

### Community 130 - "API"
Cohesion: 0.15
Nodes (7): API, LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

### Community 131 - "Updater"
Cohesion: 0.07
Nodes (22): UpdateRow, .body, .detail, .title, Updater, .automatic, Build, .currentBuild (+14 more)

### Community 132 - "TimerCard"
Cohesion: 0.12
Nodes (19): NookNotes, .note, .openCount, Saved, Todo, NoteCard, NoteEditor, .body (+11 more)

### Community 133 - "BarsView"
Cohesion: 0.17
Nodes (5): .rest, BreathingGlow, MusicBars, BarsView, .intrinsicContentSize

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
Cohesion: 0.11
Nodes (10): matchSystemBars(), Palette, RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING (+2 more)

### Community 140 - ".startReaders"
Cohesion: 0.18
Nodes (4): Flash, charging, lowBattery, timerDone

### Community 141 - "Permissions"
Cohesion: 0.15
Nodes (5): Permissions, .micStatus, done, .body, .body

### Community 142 - "Accent"
Cohesion: 0.12
Nodes (16): Accent, blue, .color, custom, graphite, green, .id, orange (+8 more)

### Community 143 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 145 - "model"
Cohesion: 0.25
Nodes (9): strategy, model, shard, name, quant, repo, fail-fast, matrix (+1 more)

### Community 146 - "GlassFill"
Cohesion: 0.11
Nodes (17): NotchShape, .animatableData, BottomRounded, FrostedBlur, .body, GlassFill, .body, .edgeLight (+9 more)

### Community 148 - "with"
Cohesion: 0.22
Nodes (9): with, github-token, key, merge-multiple, name, path, pattern, retention-days (+1 more)

### Community 149 - ".shootNotch"
Cohesion: 0.22
Nodes (3): BatteryState, .detail, .symbol

### Community 150 - "NotchTabs.swift"
Cohesion: 0.11
Nodes (24): ClosedOptions, .body, ClosedPreview, .body, EarPicker, .body, GeneralOptions, .body (+16 more)

### Community 153 - "ControlCard"
Cohesion: 0.17
Nodes (13): ControlCard, ControlsPanel, .bluetooth, .power, .wifi, .wifiIcon, DeviceRow, .body (+5 more)

### Community 154 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 156 - "CameraView"
Cohesion: 0.22
Nodes (4): CameraPreview, CameraView, MirrorCard, .body

### Community 158 - "Track"
Cohesion: 0.33
Nodes (3): .body, Track, trackTime()

### Community 161 - "SettingsTab"
Cohesion: 0.40
Nodes (3): TimeLeft, .textModelStatus, .modelDetail

### Community 162 - "DictationPlace"
Cohesion: 0.29
Nodes (7): DictationPlace, bottom, .detail, .id, notch, pointer, .title

### Community 163 - "SettingsTab"
Cohesion: 0.33
Nodes (3): LevelBar, .body, SettingsTab

### Community 164 - ".tail"
Cohesion: 0.22
Nodes (3): LiveText, LiveTextTests, FormatterNamesTests

### Community 165 - "NowPlaying"
Cohesion: 0.19
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 166 - "MusicSides"
Cohesion: 0.29
Nodes (7): MusicSides, brief, .detail, .id, share, takeOver, .title

### Community 167 - "Preferred"
Cohesion: 0.33
Nodes (5): Preferred, .id, spotify, system, .title

### Community 168 - "Command"
Cohesion: 0.33
Nodes (6): Command, next, pause, play, previous, toggle

### Community 169 - "Pane"
Cohesion: 0.33
Nodes (6): Pane, battery, bluetooth, sound, .url, wifi

### Community 170 - "Style"
Cohesion: 0.33
Nodes (6): Style, black, .detail, glass, .id, .title

### Community 173 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 174 - "teacher"
Cohesion: 0.40
Nodes (5): teacher, if, name, runs-on, timeout-minutes

### Community 176 - "baselines"
Cohesion: 0.50
Nodes (4): name, runs-on, timeout-minutes, baselines

### Community 178 - "teacher_run"
Cohesion: 0.50
Nodes (4): teacher_run, default, description, required

## Knowledge Gaps
- **453 isolated node(s):** `libraryMissing`, `symbolMissing`, `modelMissing`, `openFailed`, `transcribeFailed` (+448 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1060 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **43 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `Hotkey`, `SetupCard`, `.init`, `AppKit`, `Phase`, `DictateTab`, `.shootNotch`, `.shootNotch`, `Engine`, `ModelStore`, `AppDelegate`, `PillPanel`, `ObservableObject`, `Recorder`?**
  _High betweenness centrality (0.153) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchSettings` (e.g. with `.init()` and `.startReaders()`) actually correct?**
  _`NotchSettings` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `libraryMissing`, `symbolMissing`, `modelMissing` to the rest of the system?**
  _453 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `String` be split into smaller, more focused modules?**
  _Cohesion score 0.12121212121212122 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `Hotkey`, `Recorder.kt`, `Actions`, `.render`, `TextModel`, `Engine`, `MainActivity.kt`, `Palette`, `Mics`, `DictationScreen`?**
  _High betweenness centrality (0.127) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **Should `DictationFormatter` be split into smaller, more focused modules?**
  _Cohesion score 0.08705882352941176 - nodes in this community are weakly interconnected._