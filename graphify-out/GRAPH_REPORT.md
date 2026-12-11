# Graph Report - dictation-app  (2026-12-11)

## Corpus Check
- 42 files · ~24,618 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 18 file(s) not represented in the graph (top: .xml 13, (none) 2, .keystore 1)

## Summary
- 645 nodes · 1155 edges · 33 communities (19 shown, 14 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 56 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `2e2dc19d`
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
- Dictator
- steps
- SettingsTab
- AppDelegate
- .runMic
- DictationFormatterTests
- Audio.swift
- Permissions
- MainView.swift
- HistoryTab
- Bool
- Package.swift

## God Nodes (most connected - your core abstractions)
1. `MainActivity` - 32 edges
2. `DictationScreen` - 30 edges
3. `Recorder` - 28 edges
4. `Dictator` - 27 edges
5. `DictationFormatter` - 25 edges
6. `AppSettings` - 24 edges
7. `HotkeyChoice` - 20 edges
8. `AppDelegate` - 18 edges
9. `SettingsScreen` - 17 edges
10. `Recorder` - 16 edges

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

## Communities (33 total, 14 thin omitted)

### Community 0 - "Recorder"
Cohesion: 0.06
Nodes (12): Mic, Mics, Recorder, .isRecording, Link, .peakLevel, RecorderError, .errorDescription (+4 more)

### Community 1 - "HotkeyChoice"
Cohesion: 0.07
Nodes (23): Combine, AppSettings, .cleanMode, .hotkey, .micUID, .playSounds, .restoreClipboard, .setupDone (+15 more)

### Community 2 - "Engine"
Cohesion: 0.06
Nodes (12): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN, Engine (+4 more)

### Community 3 - "Dictator"
Cohesion: 0.13
Nodes (17): DictationFormatter, Break, Command, Kind, MARK, NEWLINE, OPEN, PARAGRAPH (+9 more)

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
Cohesion: 0.08
Nodes (4): History, Entry, HistoryActivity, TextWatcher

### Community 8 - "AppSettings"
Cohesion: 0.08
Nodes (13): dp(), iconButton(), LevelMeter, Palette, pill(), RecordButton, Mode, DISABLED (+5 more)

### Community 9 - "Dictation"
Cohesion: 0.50
Nodes (3): Dictation, Getting the app, Measured

### Community 12 - "mac.yml"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 15 - "Engine"
Cohesion: 0.10
Nodes (3): TextWatcher, ScreenshotTest, Config

### Community 16 - "Dictator"
Cohesion: 0.08
Nodes (8): Wav, Dictator, .lastRecordingURL, Phase, idle, recording, working, Hotkey

### Community 17 - "steps"
Cohesion: 0.06
Nodes (39): runs-on, steps, timeout-minutes, concurrency, cancel-in-progress, group, env, CRISPASR_SHA (+31 more)

### Community 23 - "SettingsTab"
Cohesion: 0.14
Nodes (12): DictateTab, .body, .recording, .body, SettingsTab, SetupCard, .allSet, .modelDetail (+4 more)

### Community 26 - "DictationFormatterTests"
Cohesion: 0.21
Nodes (4): DictationFormatterTests, Case, ParseError, XCTest

### Community 27 - "Audio.swift"
Cohesion: 0.24
Nodes (6): AudioToolbox, AVFoundation, CoreAudio, DictationText, Foundation, MicWatcher

### Community 28 - "Permissions"
Cohesion: 0.24
Nodes (3): Permissions, .micStatus, .body

### Community 29 - "MainView.swift"
Cohesion: 0.29
Nodes (3): AppKit, ServiceManagement, SwiftUI

## Knowledge Gaps
- **58 isolated node(s):** `PackageDescription`, `ServiceManagement`, `.micStatus`, `.isOn`, `AudioToolbox` (+53 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 248 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **14 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `DictationScreen` connect `Engine` to `AppSettings`, `Engine`?**
  _High betweenness centrality (0.251) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `DictationScreen` (e.g. with `Palette` and `rounded()`) actually correct?**
  _`DictationScreen` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PackageDescription`, `ServiceManagement`, `.micStatus` to the rest of the system?**
  _58 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Recorder` be split into smaller, more focused modules?**
  _Cohesion score 0.0611764705882353 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `Engine` to `Engine`, `Recorder.kt`, `History`?**
  _High betweenness centrality (0.150) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `Recorder` (e.g. with `Dictator` and `SettingsTab`) actually correct?**
  _`Recorder` has 3 INFERRED edges - model-reasoned connections that need verification._
- **Should `HotkeyChoice` be split into smaller, more focused modules?**
  _Cohesion score 0.07386363636363637 - nodes in this community are weakly interconnected._