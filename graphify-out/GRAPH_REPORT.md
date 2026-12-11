# Graph Report - dictation-app  (2026-12-11)

## Corpus Check
- 34 files · ~16,472 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 6 file(s) not represented in the graph (top: (none) 2, .keystore 1, .xml 1)

## Summary
- 610 nodes · 1063 edges · 30 communities (13 shown, 17 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 74 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `27dccf3e`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- MainActivity.kt
- DictationFormatter
- Engine
- Dictator
- steps
- DictationFormatter
- History
- AppSettings
- Dictation
- CLAUDE.md
- mac.yml
- Engine
- Recorder
- ModelStore
- AppDelegate
- History
- Inserter
- TextWatcher
- Recorder
- Dictation for Mac
- Package.swift

## God Nodes (most connected - your core abstractions)
1. `Dictator` - 29 edges
2. `MainActivity` - 28 edges
3. `DictationFormatter` - 27 edges
4. `ModelStore` - 26 edges
5. `DictationFormatter` - 26 edges
6. `AppSettings` - 24 edges
7. `Engine` - 20 edges
8. `HotkeyChoice` - 18 edges
9. `DictationFormatterTests` - 18 edges
10. `AppDelegate` - 17 edges

## Surprising Connections (you probably didn't know these)
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `Notes for Copilot` --references--> `Inserter`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Inserter.swift
- `Notes for Copilot` --references--> `Dictator`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Dictator.swift
- `Notes for Copilot` --references--> `Hotkey`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Hotkey.swift
- `MainActivity` --calls--> `Recorder`  [INFERRED]
  app/src/main/java/app/dictation/MainActivity.kt → app/src/main/java/app/dictation/Recorder.kt

## Import Cycles
- None detected.

## Communities (30 total, 17 thin omitted)

### Community 1 - "DictationFormatter"
Cohesion: 0.11
Nodes (17): DictationFormatter, Break, Command, Config, Kind, MARK, NEWLINE, OPEN (+9 more)

### Community 3 - "Dictator"
Cohesion: 0.05
Nodes (20): Notes for Copilot, Dictator, Phase, idle, recording, working, Hotkey, Bars (+12 more)

### Community 4 - "steps"
Cohesion: 0.05
Nodes (41): runs-on, steps, timeout-minutes, concurrency, cancel-in-progress, group, env, CRISPASR_SHA (+33 more)

### Community 5 - "DictationFormatter"
Cohesion: 0.08
Nodes (18): DictationFormatter, Command, Config, Kind, mark, newline, open, paragraph (+10 more)

### Community 8 - "AppSettings"
Cohesion: 0.05
Nodes (37): Combine, DictateTab, .body, .recording, HistoryTab, MainView, .body, SettingsTab (+29 more)

### Community 9 - "Dictation"
Cohesion: 0.50
Nodes (3): Dictation, Getting the app, Measured

### Community 12 - "mac.yml"
Cohesion: 0.05
Nodes (42): runs-on, steps, timeout-minutes, concurrency, cancel-in-progress, group, env, CRISPASR_SHA (+34 more)

### Community 15 - "Engine"
Cohesion: 0.07
Nodes (11): Engine, API, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing (+3 more)

### Community 16 - "Recorder"
Cohesion: 0.07
Nodes (11): CoreAudio, Mic, Mics, Recorder, .isRecording, .peakLevel, RecorderError, .errorDescription (+3 more)

### Community 17 - "ModelStore"
Cohesion: 0.07
Nodes (15): Permissions, .micStatus, .lastRecordingURL, .body, .body, ModelStore, .hasModel, .modelSizeText (+7 more)

### Community 18 - "AppDelegate"
Cohesion: 0.08
Nodes (9): AppKit, ApplicationServices, AVFoundation, DictationText, AppDelegate, LoginItem, .isOn, ServiceManagement (+1 more)

### Community 19 - "History"
Cohesion: 0.13
Nodes (5): Foundation, History, .url, HistoryEntry, .body

### Community 20 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

## Knowledge Gaps
- **77 isolated node(s):** `PackageDescription`, `ServiceManagement`, `.micStatus`, `.isOn`, `CoreAudio` (+72 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 259 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **17 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `Recorder`, `ModelStore`, `AppDelegate`, `AppSettings`?**
  _High betweenness centrality (0.339) - this node is a cross-community bridge._
- **Are the 6 inferred relationships involving `Dictator` (e.g. with `Notes for Copilot` and `AppDelegate`) actually correct?**
  _`Dictator` has 6 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PackageDescription`, `ServiceManagement`, `.micStatus` to the rest of the system?**
  _77 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `MainActivity.kt` be split into smaller, more focused modules?**
  _Cohesion score 0.10333333333333333 - nodes in this community are weakly interconnected._
- **Why does `Notes for Copilot` connect `Dictator` to `MainActivity.kt`, `Inserter`?**
  _High betweenness centrality (0.280) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `MainActivity` (e.g. with `Recorder` and `Notes for Copilot`) actually correct?**
  _`MainActivity` has 2 INFERRED edges - model-reasoned connections that need verification._
- **Should `DictationFormatter` be split into smaller, more focused modules?**
  _Cohesion score 0.10549645390070922 - nodes in this community are weakly interconnected._