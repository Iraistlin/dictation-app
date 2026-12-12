# Graph Report - dictation-app  (2026-12-12)

## Corpus Check
- 60 files · ~41,364 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 19 file(s) not represented in the graph (top: .xml 13, (none) 3, .keystore 1)

## Summary
- 777 nodes · 1329 edges · 36 communities (25 shown, 11 thin omitted)
- Extraction: 96% EXTRACTED · 4% INFERRED · 0% AMBIGUOUS · INFERRED: 51 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `b7a4bb6d`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Recorder
- HotkeyChoice
- Engine
- Dictator
- steps
- DictationFormatter
- Recorder.kt
- History
- AppSettings
- Dictation
- CLAUDE.md
- mac.yml
- Engine
- steps
- steps
- DictationFormatterTests
- gen_rewrites.py
- Package.swift
- cleanup-train.yml
- gen_data.py
- with
- cleanup_eval.py
- rewrite-train.yml
- like_eval.py
- train.py
- json
- re

## God Nodes (most connected - your core abstractions)
1. `MainActivity` - 32 edges
2. `DictationScreen` - 30 edges
3. `DictationFormatter` - 28 edges
4. `HotkeyChoice` - 20 edges
5. `AppSettings` - 19 edges
6. `DictationFormatterTests` - 17 edges
7. `SettingsScreen` - 17 edges
8. `DictationFormatterTest` - 16 edges
9. `Recorder` - 16 edges
10. `Mics` - 15 edges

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

## Communities (36 total, 11 thin omitted)

### Community 0 - "Recorder"
Cohesion: 0.08
Nodes (13): AVFoundation, CoreAudio, Foundation, Mic, Mics, Recorder, .isRecording, .peakLevel (+5 more)

### Community 1 - "HotkeyChoice"
Cohesion: 0.06
Nodes (25): AppKit, Combine, Hotkey, AppSettings, .cleanMode, .hotkey, .micUID, .playSounds (+17 more)

### Community 2 - "Engine"
Cohesion: 0.07
Nodes (12): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN, Engine (+4 more)

### Community 3 - "Dictator"
Cohesion: 0.11
Nodes (16): DictationFormatter, Break, Command, Kind, MARK, NEWLINE, OPEN, PARAGRAPH (+8 more)

### Community 4 - "steps"
Cohesion: 0.05
Nodes (43): runs-on, steps, timeout-minutes, concurrency, cancel-in-progress, group, env, CRISPASR_SHA (+35 more)

### Community 5 - "DictationFormatter"
Cohesion: 0.09
Nodes (5): SettingsActivity, Listener, Page, SettingsScreen, TestActions

### Community 6 - "Recorder.kt"
Cohesion: 0.08
Nodes (11): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, Recorder (+3 more)

### Community 7 - "History"
Cohesion: 0.07
Nodes (4): History, Entry, HistoryActivity, TextWatcher

### Community 8 - "AppSettings"
Cohesion: 0.09
Nodes (13): dp(), iconButton(), LevelMeter, Palette, pill(), RecordButton, Mode, DISABLED (+5 more)

### Community 9 - "Dictation"
Cohesion: 0.50
Nodes (3): Dictation, Getting the app, Measured

### Community 12 - "mac.yml"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 15 - "Engine"
Cohesion: 0.09
Nodes (3): TextWatcher, ScreenshotTest, Config

### Community 16 - "steps"
Cohesion: 0.06
Nodes (39): runs-on, steps, timeout-minutes, concurrency, cancel-in-progress, group, env, CRISPASR_SHA (+31 more)

### Community 17 - "steps"
Cohesion: 0.05
Nodes (37): flags, name, concurrency, cancel-in-progress, group, GH_TOKEN, name, runs-on (+29 more)

### Community 23 - "DictationFormatterTests"
Cohesion: 0.10
Nodes (3): DictationText, DictationFormatterTests, XCTest

### Community 24 - "gen_rewrites.py"
Cohesion: 0.21
Nodes (6): chat(), main(), note_prompt(), rewrite_prompt(), run(), rows()

### Community 26 - "cleanup-train.yml"
Cohesion: 0.09
Nodes (26): name, runs-on, steps, strategy, timeout-minutes, jobs, baselines, train (+18 more)

### Community 27 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 28 - "with"
Cohesion: 0.08
Nodes (33): name, runs-on, steps, strategy, timeout-minutes, jobs, baselines, teacher (+25 more)

### Community 29 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 30 - "rewrite-train.yml"
Cohesion: 0.06
Nodes (27): concurrency, cancel-in-progress, group, name, on, push, workflow_dispatch, permissions (+19 more)

### Community 31 - "like_eval.py"
Cohesion: 0.27
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 32 - "train.py"
Cohesion: 0.19
Nodes (5): batches(), encode(), loss_fn(), read(), val_loss()

### Community 33 - "json"
Cohesion: 0.30
Nodes (6): ask(), cmd_judge(), cmd_run(), main(), read_dictations(), user_text()

### Community 35 - "re"
Cohesion: 0.33
Nodes (5): check(), names(), numbers(), shape(), spelled()

## Knowledge Gaps
- **48 isolated node(s):** `AVFoundation`, `CoreAudio`, `Foundation`, `.isRecording`, `.peakLevel` (+43 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 318 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **11 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `MainActivity` connect `Engine` to `Engine`, `Recorder.kt`, `History`?**
  _High betweenness centrality (0.066) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `DictationScreen` (e.g. with `Palette` and `rounded()`) actually correct?**
  _`DictationScreen` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `AVFoundation`, `CoreAudio`, `Foundation` to the rest of the system?**
  _48 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Recorder` be split into smaller, more focused modules?**
  _Cohesion score 0.08250355618776671 - nodes in this community are weakly interconnected._
- **Are the 4 inferred relationships involving `DictationFormatter` (e.g. with `Notes for Copilot` and `DictationFormatterTest`) actually correct?**
  _`DictationFormatter` has 4 INFERRED edges - model-reasoned connections that need verification._
- **Should `HotkeyChoice` be split into smaller, more focused modules?**
  _Cohesion score 0.06039488966318235 - nodes in this community are weakly interconnected._
- **Should `Engine` be split into smaller, more focused modules?**
  _Cohesion score 0.06821787414066631 - nodes in this community are weakly interconnected._