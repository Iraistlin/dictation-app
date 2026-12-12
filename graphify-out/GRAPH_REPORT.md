# Graph Report - dictation-app  (2026-12-12)

## Corpus Check
- 60 files · ~41,708 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 19 file(s) not represented in the graph (top: .xml 13, (none) 3, .keystore 1)

## Summary
- 950 nodes · 1643 edges · 62 communities (42 shown, 20 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 82 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `8e0d9e78`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Recorder
- HotkeyChoice
- DictationScreen
- Dictator
- steps
- DictationFormatter
- Recorder.kt
- MainActivity.kt
- Ui.kt
- Dictation
- CLAUDE.md
- mac.yml
- Engine
- steps
- steps
- AppDelegate
- MainActivity
- Dictator
- SettingsActivity
- steps
- gen_rewrites.py
- Package.swift
- cleanup-train.yml
- gen_data.py
- model
- cleanup_eval.py
- rewrite-train.yml
- like_eval.py
- train.py
- json
- merge.py
- re
- History
- AppSettings
- Engine
- dp
- SettingsTab
- Phase
- AppDelegate.swift
- PillPanel
- Permissions
- Hotkey
- .showProblem
- .onCreate
- steps
- with
- SetupCard
- Mode
- View
- Tone
- DictateTab
- train
- on
- PillModel
- Listener
- baselines
- teacher

## God Nodes (most connected - your core abstractions)
1. `MainActivity` - 32 edges
2. `DictationScreen` - 30 edges
3. `Dictator` - 28 edges
4. `DictationFormatter` - 28 edges
5. `Recorder` - 27 edges
6. `AppSettings` - 24 edges
7. `HotkeyChoice` - 20 edges
8. `AppDelegate` - 18 edges
9. `SettingsScreen` - 17 edges
10. `DictationFormatterTests` - 17 edges

## Surprising Connections (you probably didn't know these)
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `Notes for Copilot` --references--> `DictationFormatter`  [INFERRED]
  .github/copilot-instructions.md → textcore/src/main/kotlin/app/dictation/text/DictationFormatter.kt
- `Notes for Copilot` --references--> `Recorder`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/Recorder.kt
- `Notes for Copilot` --references--> `History`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/History.kt
- `Notes for Copilot` --references--> `Engine`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/Engine.kt

## Import Cycles
- None detected.

## Communities (62 total, 20 thin omitted)

### Community 0 - "Recorder"
Cohesion: 0.06
Nodes (15): AudioToolbox, CoreAudio, Mic, Mics, Recorder, .isRecording, Link, .peakLevel (+7 more)

### Community 1 - "HotkeyChoice"
Cohesion: 0.13
Nodes (10): HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode, .label, rightCommand (+2 more)

### Community 3 - "Dictator"
Cohesion: 0.11
Nodes (16): DictationFormatter, Break, Command, Kind, MARK, NEWLINE, OPEN, PARAGRAPH (+8 more)

### Community 4 - "steps"
Cohesion: 0.05
Nodes (43): runs-on, steps, timeout-minutes, concurrency, cancel-in-progress, group, env, CRISPASR_SHA (+35 more)

### Community 6 - "Recorder.kt"
Cohesion: 0.09
Nodes (11): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, Recorder (+3 more)

### Community 7 - "MainActivity.kt"
Cohesion: 0.07
Nodes (4): History, Entry, HistoryActivity, TextWatcher

### Community 8 - "Ui.kt"
Cohesion: 0.17
Nodes (4): iconButton(), Palette, pill(), rounded()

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
Cohesion: 0.26
Nodes (6): chat(), main(), note_prompt(), rewrite_prompt(), run(), user_text()

### Community 26 - "cleanup-train.yml"
Cohesion: 0.06
Nodes (38): name, runs-on, steps, strategy, timeout-minutes, concurrency, cancel-in-progress, group (+30 more)

### Community 27 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 28 - "model"
Cohesion: 0.25
Nodes (9): strategy, model, shard, name, quant, repo, fail-fast, matrix (+1 more)

### Community 29 - "cleanup_eval.py"
Cohesion: 0.18
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 30 - "rewrite-train.yml"
Cohesion: 0.15
Nodes (11): concurrency, cancel-in-progress, group, env, TEACHER, jobs, name, permissions (+3 more)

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
Cohesion: 0.33
Nodes (5): check(), names(), numbers(), shape(), spelled()

### Community 36 - "History"
Cohesion: 0.16
Nodes (5): Foundation, History, .url, HistoryEntry, .body

### Community 37 - "AppSettings"
Cohesion: 0.16
Nodes (12): AppSettings, .cleanMode, .hotkey, .micUID, .playSounds, .restoreClipboard, .setupDone, .smartSpacing (+4 more)

### Community 38 - "Engine"
Cohesion: 0.16
Nodes (3): Engine, Result, Notes for Copilot

### Community 39 - "dp"
Cohesion: 0.21
Nodes (3): dp(), LevelMeter, RecordButton

### Community 40 - "SettingsTab"
Cohesion: 0.19
Nodes (7): HistoryTab, MainView, .body, SettingsTab, WordsTab, .body, SwiftUI

### Community 41 - "Phase"
Cohesion: 0.17
Nodes (9): Phase, idle, recording, working, Phase, hidden, listening, message (+1 more)

### Community 42 - "AppDelegate.swift"
Cohesion: 0.20
Nodes (6): AppKit, AVFoundation, Combine, LoginItem, .isOn, ServiceManagement

### Community 43 - "PillPanel"
Cohesion: 0.22
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

### Community 44 - "Permissions"
Cohesion: 0.24
Nodes (3): Permissions, .micStatus, .body

### Community 48 - "steps"
Cohesion: 0.52
Nodes (7): steps, if, name, run, uses, steps, steps

### Community 49 - "with"
Cohesion: 0.29
Nodes (7): with, key, merge-multiple, name, path, pattern, retention-days

### Community 50 - "SetupCard"
Cohesion: 0.33
Nodes (5): SetupCard, .allSet, .modelDetail, StepRow, .body

### Community 51 - "Mode"
Cohesion: 0.33
Nodes (6): Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING

### Community 52 - "View"
Cohesion: 0.40
Nodes (4): Bars, .body, PillView, .body

### Community 53 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 54 - "DictateTab"
Cohesion: 0.50
Nodes (3): DictateTab, .body, .recording

### Community 55 - "train"
Cohesion: 0.40
Nodes (5): train, if, needs, runs-on, timeout-minutes

### Community 56 - "on"
Cohesion: 0.40
Nodes (5): on, push, workflow_dispatch, branches, paths

### Community 60 - "baselines"
Cohesion: 0.50
Nodes (4): name, runs-on, timeout-minutes, baselines

### Community 61 - "teacher"
Cohesion: 0.50
Nodes (4): teacher, name, runs-on, timeout-minutes

## Knowledge Gaps
- **66 isolated node(s):** `NORMAL`, `LIVE`, `WARN`, `GOOD`, `IDLE` (+61 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 394 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **20 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `DictationScreen` connect `DictationScreen` to `dp`, `Ui.kt`, `.showProblem`, `Engine`, `MainActivity`, `Tone`, `.onDownload`?**
  _High betweenness centrality (0.127) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `DictationScreen` (e.g. with `Palette` and `rounded()`) actually correct?**
  _`DictationScreen` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `NORMAL`, `LIVE`, `WARN` to the rest of the system?**
  _66 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Recorder` be split into smaller, more focused modules?**
  _Cohesion score 0.05714285714285714 - nodes in this community are weakly interconnected._
- **Why does `Dictator` connect `Dictator` to `Recorder`, `Phase`, `PillPanel`, `Hotkey`, `AppDelegate`, `DictateTab`, `steps`, `PillModel`?**
  _High betweenness centrality (0.085) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `Dictator` (e.g. with `AppDelegate` and `.applicationDidFinishLaunching()`) actually correct?**
  _`Dictator` has 5 INFERRED edges - model-reasoned connections that need verification._
- **Should `HotkeyChoice` be split into smaller, more focused modules?**
  _Cohesion score 0.13333333333333333 - nodes in this community are weakly interconnected._