# Graph Report - dictation-app  (2026-12-11)

## Corpus Check
- 22 files · ~11,232 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 17 file(s) not represented in the graph (top: .xml 13, (none) 2, .keystore 1)

## Summary
- 376 nodes · 748 edges · 18 communities (10 shown, 8 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 41 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `304231d7`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .format
- MainActivity
- DictationFormatter
- build.yml
- SettingsScreen.kt
- Recorder.kt
- HistoryActivity.kt
- Ui.kt
- Dictation
- CLAUDE.md
- What the Mac version can reuse
- ScreenshotTest.kt
- Mics
- .onCreate

## God Nodes (most connected - your core abstractions)
1. `MainActivity` - 32 edges
2. `DictationScreen` - 30 edges
3. `DictationFormatter` - 28 edges
4. `SettingsScreen` - 17 edges
5. `DictationFormatterTest` - 16 edges
6. `Recorder` - 16 edges
7. `Mics` - 15 edges
8. `SettingsActivity` - 13 edges
9. `Actions` - 11 edges
10. `ScreenshotTest` - 11 edges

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

## Communities (18 total, 8 thin omitted)

### Community 2 - "MainActivity"
Cohesion: 0.07
Nodes (12): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN, Engine (+4 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.20
Nodes (14): DictationFormatter, Break, Command, Kind, MARK, NEWLINE, OPEN, PARAGRAPH (+6 more)

### Community 4 - "build.yml"
Cohesion: 0.05
Nodes (43): runs-on, steps, timeout-minutes, concurrency, cancel-in-progress, group, env, CRISPASR_SHA (+35 more)

### Community 5 - "SettingsScreen.kt"
Cohesion: 0.09
Nodes (5): SettingsActivity, Listener, Page, SettingsScreen, TestActions

### Community 6 - "Recorder.kt"
Cohesion: 0.10
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 7 - "HistoryActivity.kt"
Cohesion: 0.13
Nodes (4): History, Entry, HistoryActivity, TextWatcher

### Community 8 - "Ui.kt"
Cohesion: 0.09
Nodes (13): dp(), iconButton(), LevelMeter, Palette, pill(), RecordButton, Mode, DISABLED (+5 more)

### Community 9 - "Dictation"
Cohesion: 0.50
Nodes (3): Dictation, Getting the app, Measured

### Community 12 - "What the Mac version can reuse"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 16 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

## Knowledge Gaps
- **18 isolated node(s):** `GOOD`, `LIVE`, `NORMAL`, `WARN`, `BLUETOOTH` (+13 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 117 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **8 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `MainActivity` connect `MainActivity` to `MainActivity.kt`, `Recorder.kt`, `HistoryActivity.kt`, `Mics`, `.onCreate`?**
  _High betweenness centrality (0.179) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `DictationScreen` (e.g. with `Palette` and `rounded()`) actually correct?**
  _`DictationScreen` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `GOOD`, `LIVE`, `NORMAL` to the rest of the system?**
  _18 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `MainActivity.kt` be split into smaller, more focused modules?**
  _Cohesion score 0.08866995073891626 - nodes in this community are weakly interconnected._
- **Why does `DictationScreen` connect `MainActivity` to `Ui.kt`, `ScreenshotTest.kt`?**
  _High betweenness centrality (0.152) - this node is a cross-community bridge._
- **Are the 4 inferred relationships involving `DictationFormatter` (e.g. with `Notes for Copilot` and `DictationFormatterTest`) actually correct?**
  _`DictationFormatter` has 4 INFERRED edges - model-reasoned connections that need verification._
- **Should `MainActivity` be split into smaller, more focused modules?**
  _Cohesion score 0.06821787414066631 - nodes in this community are weakly interconnected._