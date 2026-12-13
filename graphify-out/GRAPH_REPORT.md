# Graph Report - dictation-app  (2026-12-13)

## Corpus Check
- 85 files · ~65,456 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 23 file(s) not represented in the graph (top: .xml 17, (none) 3, .keystore 1)
- WARNING: 23 of 114 files seen (20%) have no supported extractor and are missing from this graph entirely. It may look complete while representing only part of the codebase.

## Summary
- 1565 nodes · 2896 edges · 102 communities (64 shown, 38 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 171 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `f1478549`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Mic
- AppSettings
- DictationScreen
- DictationFormatter
- steps
- SettingsScreen.kt
- Recorder.kt
- Ui.kt
- Dictation
- View
- What the Mac version can reuse
- ScreenshotTest.kt
- DictationFormatter
- Dictator
- Mics
- Mics
- Recorder
- FlowLayout
- steps
- Engine
- Palette
- ModelStore
- AppDelegate
- View
- API
- Recorder
- Inserter
- RecordButton
- HistoryActivity.kt
- .runMic
- HotkeyChoice
- steps
- MainView.swift
- Audio.swift
- AppKit
- RecorderError
- MainView.swift
- Hotkey
- Engine
- Type
- PageHeader
- Page
- publish-text-model.yml
- Permissions
- with
- .flashCopied
- SidebarFooter
- EngineError
- train
- VisualEffect
- Tone
- ButtonKind
- DictateTab
- Dictation for Mac
- Package.swift
- House UI checklist
- Engine
- History
- on
- cleanup_eval.py
- SidebarFooter
- Phase
- env
- build
- with
- Side by side: our app vs Wispr Flow vs Eloquent
- build-llm.sh script
- .missingNumbers
- .entries
- DictationText
- .tail
- Foundation
- Mic
- .runMic
- like_eval.py
- SettingsActivity
- teacher
- inputs
- HistoryEntry
- rewrite-train.yml
- gen_rewrites.py
- re
- baselines
- RecorderError
- rewrite_eval.py
- PillPanel
- extra_run2
- teacher_run
- .write
- VisualEffect

## God Nodes (most connected - your core abstractions)
1. `DictationScreen` - 38 edges
2. `Dictator` - 35 edges
3. `ModelStore` - 35 edges
4. `AppSettings` - 32 edges
5. `MainActivity` - 32 edges
6. `Recorder` - 29 edges
7. `DictationFormatter` - 26 edges
8. `LLM` - 25 edges
9. `DictationFormatter` - 25 edges
10. `HistoryEntry` - 21 edges

## Surprising Connections (you probably didn't know these)
- `House UI checklist` --references--> `Palette`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `Type`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `pill()`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `iconButton()`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `RecordButton`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (102 total, 38 thin omitted)

### Community 0 - "Mic"
Cohesion: 0.12
Nodes (8): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "AppSettings"
Cohesion: 0.11
Nodes (17): Combine, AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .playSounds, .restoreClipboard (+9 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.10
Nodes (18): DictationFormatter, Break, Command, Config, Kind, MARK, NEWLINE, OPEN (+10 more)

### Community 4 - "steps"
Cohesion: 0.05
Nodes (44): runs-on, steps, timeout-minutes, concurrency, cancel-in-progress, group, env, CRISPASR_SHA (+36 more)

### Community 5 - "SettingsScreen.kt"
Cohesion: 0.14
Nodes (3): Page, SettingsScreen, rounded()

### Community 6 - "Recorder.kt"
Cohesion: 0.08
Nodes (11): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, Recorder (+3 more)

### Community 8 - "Ui.kt"
Cohesion: 0.12
Nodes (13): ButtonKind, FILLED, OUTLINED, TEXT, TONAL, dp(), face(), iconButton() (+5 more)

### Community 9 - "Dictation"
Cohesion: 0.29
Nodes (6): Builds, Dictation, How a dictation flows, Measured, Memory and disk, Where things are

### Community 11 - "View"
Cohesion: 0.15
Nodes (15): View, PageHeader, .body, Panel, .body, .body, StatsRow, .body (+7 more)

### Community 12 - "What the Mac version can reuse"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 16 - "DictationFormatter"
Cohesion: 0.07
Nodes (24): DictationFormatter, Command, Config, Kind, mark, newline, open, paragraph (+16 more)

### Community 18 - "Mics"
Cohesion: 0.07
Nodes (24): LLM, API, .hasModel, LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing (+16 more)

### Community 19 - "Mics"
Cohesion: 0.24
Nodes (6): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, empty

### Community 20 - "Recorder"
Cohesion: 0.08
Nodes (10): Snippets, Entry, CommonWords, NameFixer, Piece, WordLearner, Suggestion, NameFixerTest (+2 more)

### Community 22 - "FlowLayout"
Cohesion: 0.06
Nodes (16): AppKit, ApplicationServices, AdaptiveLabelStyle, DS, FlowLayout, Row, HangingQuote, .body (+8 more)

### Community 23 - "steps"
Cohesion: 0.20
Nodes (12): steps, GH_REPO, GH_TOKEN, steps, continue-on-error, env, id, if (+4 more)

### Community 25 - "Palette"
Cohesion: 0.20
Nodes (3): divider(), LevelMeter, Palette

### Community 26 - "ModelStore"
Cohesion: 0.10
Nodes (13): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .modelSizeText, .modelURL, .progress, State (+5 more)

### Community 27 - "AppDelegate"
Cohesion: 0.12
Nodes (3): AppDelegate, MicWatcher, MainView

### Community 28 - "View"
Cohesion: 0.22
Nodes (6): .keySymbol, Phase, hidden, listening, message, working

### Community 30 - "Recorder"
Cohesion: 0.12
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 32 - "RecordButton"
Cohesion: 0.16
Nodes (8): RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING, Spring

### Community 35 - "HotkeyChoice"
Cohesion: 0.09
Nodes (18): Page, dictate, history, .icon, .id, settings, snippets, words (+10 more)

### Community 36 - "steps"
Cohesion: 0.36
Nodes (9): steps, RESUME, env, if, name, run, uses, steps (+1 more)

### Community 37 - "MainView.swift"
Cohesion: 0.10
Nodes (18): HistoryTab, .groups, LevelBar, .body, .body, SettingsTab, .body, .textModelStatus (+10 more)

### Community 41 - "MainView.swift"
Cohesion: 0.22
Nodes (7): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, bundle.sh script

### Community 43 - "Engine"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 44 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 45 - "PageHeader"
Cohesion: 0.17
Nodes (8): PillModel, PillView, .content, PulsingDot, .body, ThinkingDots, .body, Waveform

### Community 46 - "Page"
Cohesion: 0.14
Nodes (5): LoginItem, .isOn, Permissions, .micStatus, ServiceManagement

### Community 47 - "publish-text-model.yml"
Cohesion: 0.06
Nodes (33): env, GH_TOKEN, TAG, TRAIN_RUN, tag, train_run, jobs, publish (+25 more)

### Community 49 - "with"
Cohesion: 0.22
Nodes (9): with, github-token, key, merge-multiple, name, path, pattern, retention-days (+1 more)

### Community 50 - ".flashCopied"
Cohesion: 0.21
Nodes (5): DictateTab, .askBox, .notesShown, .recording, .wordCount

### Community 51 - "SidebarFooter"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "EngineError"
Cohesion: 0.29
Nodes (7): EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed

### Community 53 - "train"
Cohesion: 0.40
Nodes (5): train, if, needs, runs-on, timeout-minutes

### Community 54 - "VisualEffect"
Cohesion: 0.14
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 60 - "House UI checklist"
Cohesion: 0.21
Nodes (7): FlowRow, hangQuote(), graphify, UI, Before you ship a UI change, House UI checklist, The rules

### Community 62 - "History"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "cleanup_eval.py"
Cohesion: 0.18
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 67 - "SidebarFooter"
Cohesion: 0.40
Nodes (4): SidebarFooter, .body, .dot, .line

### Community 68 - "Phase"
Cohesion: 0.40
Nodes (4): Phase, idle, recording, working

### Community 69 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, LLAMA_TAG, LLM_REPO, MODEL_URL

### Community 70 - "build"
Cohesion: 0.50
Nodes (4): runs-on, timeout-minutes, jobs, build

### Community 71 - "with"
Cohesion: 0.50
Nodes (4): with, key, name, path

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 79 - "Foundation"
Cohesion: 0.14
Nodes (5): AudioToolbox, AVFoundation, CoreAudio, Foundation, LLMCheck

### Community 82 - "like_eval.py"
Cohesion: 0.27
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "SettingsActivity"
Cohesion: 0.15
Nodes (3): SettingsActivity, Listener, TestActions

### Community 84 - "teacher"
Cohesion: 0.15
Nodes (14): strategy, teacher, model, shard, name, quant, repo, fail-fast (+6 more)

### Community 85 - "inputs"
Cohesion: 0.14
Nodes (14): default, description, required, extra_run, resume_run, on, push, workflow_dispatch (+6 more)

### Community 86 - "HistoryEntry"
Cohesion: 0.07
Nodes (16): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+8 more)

### Community 87 - "rewrite-train.yml"
Cohesion: 0.15
Nodes (11): concurrency, cancel-in-progress, group, env, TEACHER, jobs, name, permissions (+3 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "re"
Cohesion: 0.30
Nodes (5): check(), names(), numbers(), shape(), spelled()

### Community 90 - "baselines"
Cohesion: 0.50
Nodes (4): name, runs-on, timeout-minutes, baselines

### Community 91 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 92 - "rewrite_eval.py"
Cohesion: 0.33
Nodes (5): ask(), cmd_judge(), cmd_run(), main(), read_dictations()

### Community 93 - "PillPanel"
Cohesion: 0.28
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

### Community 94 - "extra_run2"
Cohesion: 0.50
Nodes (4): default, description, required, extra_run2

### Community 95 - "teacher_run"
Cohesion: 0.50
Nodes (4): teacher_run, default, description, required

## Knowledge Gaps
- **160 isolated node(s):** `NORMAL`, `LIVE`, `WARN`, `GOOD`, `DISPLAY` (+155 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 574 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **38 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `SidebarFooter`, `Phase`, `.deliver`, `PageHeader`, `Permissions`, `.flashCopied`, `FlowLayout`, `ModelStore`, `AppDelegate`, `PillPanel`, `Recorder`?**
  _High betweenness centrality (0.184) - this node is a cross-community bridge._
- **Are the 4 inferred relationships involving `DictationScreen` (e.g. with `oval()` and `Palette`) actually correct?**
  _`DictationScreen` has 4 INFERRED edges - model-reasoned connections that need verification._
- **What connects `NORMAL`, `LIVE`, `WARN` to the rest of the system?**
  _160 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Mic` be split into smaller, more focused modules?**
  _Cohesion score 0.12121212121212122 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `ButtonKind` to `DictationScreen`, `MainActivity.kt`, `Hotkey`, `Permissions`, `Engine`?**
  _High betweenness centrality (0.167) - this node is a cross-community bridge._
- **Are the 6 inferred relationships involving `Dictator` (e.g. with `Notes for Copilot` and `AppDelegate`) actually correct?**
  _`Dictator` has 6 INFERRED edges - model-reasoned connections that need verification._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.11052631578947368 - nodes in this community are weakly interconnected._