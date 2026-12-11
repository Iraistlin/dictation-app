# Graph Report - dictation-app  (2026-12-11)

## Corpus Check
- 21 files · ~10,912 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 17 file(s) not represented in the graph (top: .xml 13, (none) 2, .keystore 1)

## Summary
- 370 nodes · 743 edges · 17 communities (10 shown, 7 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 41 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `492061ea`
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
- DictationScreen
- ScreenshotTest.kt
- Mics
- .onCreate

## God Nodes (most connected - your core abstractions)
1. `MainActivity` - 32 edges
2. `DictationScreen` - 30 edges
3. `DictationFormatter` - 28 edges
4. `SettingsScreen` - 17 edges
5. `Recorder` - 16 edges
6. `DictationFormatterTest` - 16 edges
7. `Mics` - 15 edges
8. `SettingsActivity` - 13 edges
9. `Actions` - 11 edges
10. `ScreenshotTest` - 11 edges

## Surprising Connections (you probably didn't know these)
- `Notes for Copilot` --references--> `Recorder`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/Recorder.kt
- `Notes for Copilot` --references--> `DictationFormatter`  [INFERRED]
  .github/copilot-instructions.md → textcore/src/main/kotlin/app/dictation/text/DictationFormatter.kt
- `Notes for Copilot` --references--> `History`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/History.kt
- `Notes for Copilot` --references--> `Engine`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/Engine.kt
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt

## Import Cycles
- None detected.

## Communities (17 total, 7 thin omitted)

### Community 2 - "MainActivity"
Cohesion: 0.13
Nodes (5): Engine, Result, MainActivity, Listener, Notes for Copilot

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
Cohesion: 0.07
Nodes (4): History, Entry, HistoryActivity, TextWatcher

### Community 8 - "Ui.kt"
Cohesion: 0.09
Nodes (13): dp(), iconButton(), LevelMeter, Palette, pill(), RecordButton, Mode, DISABLED (+5 more)

### Community 9 - "Dictation"
Cohesion: 0.50
Nodes (3): Dictation, Getting the app, Measured

### Community 12 - "DictationScreen"
Cohesion: 0.11
Nodes (7): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN

### Community 16 - "Mics"
Cohesion: 0.24
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

## Knowledge Gaps
- **18 isolated node(s):** `GOOD`, `LIVE`, `NORMAL`, `WARN`, `BLUETOOTH` (+13 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 112 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **7 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `MainActivity` connect `MainActivity` to `Recorder.kt`, `HistoryActivity.kt`, `DictationScreen`, `Mics`, `.onCreate`?**
  _High betweenness centrality (0.184) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `DictationScreen` (e.g. with `Palette` and `rounded()`) actually correct?**
  _`DictationScreen` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `GOOD`, `LIVE`, `NORMAL` to the rest of the system?**
  _18 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `MainActivity` be split into smaller, more focused modules?**
  _Cohesion score 0.12834224598930483 - nodes in this community are weakly interconnected._
- **Why does `DictationScreen` connect `DictationScreen` to `Ui.kt`, `MainActivity`, `ScreenshotTest.kt`?**
  _High betweenness centrality (0.157) - this node is a cross-community bridge._
- **Are the 4 inferred relationships involving `DictationFormatter` (e.g. with `Notes for Copilot` and `DictationFormatterTest`) actually correct?**
  _`DictationFormatter` has 4 INFERRED edges - model-reasoned connections that need verification._
- **Should `build.yml` be split into smaller, more focused modules?**
  _Cohesion score 0.0507399577167019 - nodes in this community are weakly interconnected._