# Graph Report - dictation-app  (2026-12-12)

## Corpus Check
- 60 files · ~42,574 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 19 file(s) not represented in the graph (top: .xml 13, (none) 3, .keystore 1)

## Summary
- 961 nodes · 1651 edges · 59 communities (36 shown, 23 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 82 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `464422f0`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Recorder
- AppSettings
- DictationScreen
- Dictator
- steps
- SettingsScreen
- Recorder.kt
- Ui.kt
- Dictation
- CLAUDE.md
- mac.yml
- Engine
- steps
- steps
- AppDelegate
- Dictator
- SettingsActivity
- steps
- gen_rewrites.py
- Package.swift
- steps
- gen_data.py
- with
- cleanup_eval.py
- rewrite-train.yml
- like_eval.py
- train.py
- json
- merge.py
- re
- History
- HistoryActivity.kt
- Mic
- HotkeyChoice
- Phase
- Hotkey
- PillPanel
- RecorderError
- MainActivity
- Permissions
- .onCreate
- .copy
- AppDelegate.swift
- SetupCard
- Audio.swift
- View
- Tone
- DictateTab
- Listener
- Bool
- .write

## God Nodes (most connected - your core abstractions)
1. `MainActivity` - 32 edges
2. `DictationScreen` - 30 edges
3. `Dictator` - 28 edges
4. `DictationFormatter` - 28 edges
5. `Recorder` - 27 edges
6. `AppSettings` - 24 edges
7. `HotkeyChoice` - 20 edges
8. `AppDelegate` - 18 edges
9. `DictationFormatterTests` - 17 edges
10. `SettingsScreen` - 17 edges

## Surprising Connections (you probably didn't know these)
- `Notes for Copilot` --references--> `DictationFormatter`  [INFERRED]
  .github/copilot-instructions.md → textcore/src/main/kotlin/app/dictation/text/DictationFormatter.kt
- `Notes for Copilot` --references--> `Recorder`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/Recorder.kt
- `Notes for Copilot` --references--> `History`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/History.kt
- `Notes for Copilot` --references--> `Engine`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/Engine.kt
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt

## Import Cycles
- None detected.

## Communities (59 total, 23 thin omitted)

### Community 0 - "Recorder"
Cohesion: 0.13
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 1 - "AppSettings"
Cohesion: 0.16
Nodes (12): AppSettings, .cleanMode, .hotkey, .micUID, .playSounds, .restoreClipboard, .setupDone, .smartSpacing (+4 more)

### Community 3 - "Dictator"
Cohesion: 0.11
Nodes (16): DictationFormatter, Break, Command, Kind, MARK, NEWLINE, OPEN, PARAGRAPH (+8 more)

### Community 4 - "steps"
Cohesion: 0.05
Nodes (43): runs-on, steps, timeout-minutes, concurrency, cancel-in-progress, group, env, CRISPASR_SHA (+35 more)

### Community 5 - "SettingsScreen"
Cohesion: 0.15
Nodes (3): Page, SettingsScreen, TestActions

### Community 6 - "Recorder.kt"
Cohesion: 0.08
Nodes (11): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, Recorder (+3 more)

### Community 8 - "Ui.kt"
Cohesion: 0.07
Nodes (15): History, Entry, dp(), iconButton(), LevelMeter, Palette, pill(), RecordButton (+7 more)

### Community 9 - "Dictation"
Cohesion: 0.50
Nodes (3): Dictation, Getting the app, Measured

### Community 12 - "mac.yml"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 16 - "steps"
Cohesion: 0.05
Nodes (40): runs-on, steps, timeout-minutes, concurrency, cancel-in-progress, group, env, CRISPASR_SHA (+32 more)

### Community 17 - "steps"
Cohesion: 0.05
Nodes (37): flags, name, concurrency, cancel-in-progress, group, GH_TOKEN, name, runs-on (+29 more)

### Community 23 - "steps"
Cohesion: 0.10
Nodes (3): DictationText, DictationFormatterTests, XCTest

### Community 24 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 26 - "steps"
Cohesion: 0.09
Nodes (26): name, runs-on, steps, strategy, timeout-minutes, jobs, baselines, train (+18 more)

### Community 27 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 28 - "with"
Cohesion: 0.06
Nodes (40): name, runs-on, steps, strategy, timeout-minutes, jobs, baselines, teacher (+32 more)

### Community 29 - "cleanup_eval.py"
Cohesion: 0.18
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 30 - "rewrite-train.yml"
Cohesion: 0.06
Nodes (32): concurrency, cancel-in-progress, group, name, on, push, workflow_dispatch, permissions (+24 more)

### Community 31 - "like_eval.py"
Cohesion: 0.27
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 32 - "train.py"
Cohesion: 0.14
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 33 - "json"
Cohesion: 0.33
Nodes (5): ask(), cmd_judge(), cmd_run(), main(), read_dictations()

### Community 35 - "re"
Cohesion: 0.30
Nodes (5): check(), names(), numbers(), shape(), spelled()

### Community 36 - "History"
Cohesion: 0.16
Nodes (5): Foundation, History, .url, HistoryEntry, .body

### Community 39 - "Mic"
Cohesion: 0.23
Nodes (3): Mic, Mics, .body

### Community 40 - "HotkeyChoice"
Cohesion: 0.13
Nodes (10): HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode, .label, rightCommand (+2 more)

### Community 41 - "Phase"
Cohesion: 0.17
Nodes (9): Phase, idle, recording, working, Phase, hidden, listening, message (+1 more)

### Community 43 - "PillPanel"
Cohesion: 0.19
Nodes (4): PillModel, PillPanel, .canBecomeKey, .canBecomeMain

### Community 44 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 45 - "MainActivity"
Cohesion: 0.14
Nodes (4): Engine, Result, MainActivity, Notes for Copilot

### Community 46 - "Permissions"
Cohesion: 0.24
Nodes (3): Permissions, .micStatus, .body

### Community 49 - "AppDelegate.swift"
Cohesion: 0.29
Nodes (4): AppKit, AVFoundation, Combine, ServiceManagement

### Community 50 - "SetupCard"
Cohesion: 0.33
Nodes (5): SetupCard, .allSet, .modelDetail, StepRow, .body

### Community 51 - "Audio.swift"
Cohesion: 0.40
Nodes (3): AudioToolbox, CoreAudio, MicWatcher

### Community 52 - "View"
Cohesion: 0.14
Nodes (11): HistoryTab, MainView, .body, SettingsTab, WordsTab, .body, Bars, .body (+3 more)

### Community 53 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 54 - "DictateTab"
Cohesion: 0.50
Nodes (3): DictateTab, .body, .recording

## Knowledge Gaps
- **66 isolated node(s):** `AudioToolbox`, `CoreAudio`, `.isRecording`, `.peakLevel`, `.errorDescription` (+61 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 400 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **23 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `DictationScreen` connect `DictationScreen` to `Ui.kt`, `MainActivity`, `Engine`, `.copy`, `.onCreate`, `.refreshMic`, `Tone`?**
  _High betweenness centrality (0.125) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `DictationScreen` (e.g. with `Palette` and `rounded()`) actually correct?**
  _`DictationScreen` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `AudioToolbox`, `CoreAudio`, `.isRecording` to the rest of the system?**
  _66 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Recorder` be split into smaller, more focused modules?**
  _Cohesion score 0.12857142857142856 - nodes in this community are weakly interconnected._
- **Why does `Dictator` connect `Dictator` to `Recorder`, `Phase`, `Hotkey`, `PillPanel`, `AppDelegate`, `DictateTab`, `steps`, `.deliver`?**
  _High betweenness centrality (0.083) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `Dictator` (e.g. with `AppDelegate` and `.applicationDidFinishLaunching()`) actually correct?**
  _`Dictator` has 5 INFERRED edges - model-reasoned connections that need verification._
- **Should `DictationScreen` be split into smaller, more focused modules?**
  _Cohesion score 0.1471861471861472 - nodes in this community are weakly interconnected._