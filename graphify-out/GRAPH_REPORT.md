# Graph Report - dictation-app  (2026-12-12)

## Corpus Check
- 51 files · ~35,261 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 22 file(s) not represented in the graph (top: .xml 17, (none) 2, .keystore 1)
- WARNING: 22 of 74 files seen (30%) have no supported extractor and are missing from this graph entirely. It may look complete while representing only part of the codebase.

## Summary
- 1090 nodes · 2055 edges · 68 communities (40 shown, 28 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 133 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `a5a05c14`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .fix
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
- Dictator
- LLM
- String
- Dictator
- SettingsActivity
- steps
- gen_rewrites.py
- Package.swift
- steps
- gen_data.py
- with
- cleanup_eval.py
- Recorder
- like_eval.py
- train.py
- HistoryActivity.kt
- dictllm.c
- re
- History
- SettingsScreen.kt
- Foundation
- CleanupGuardTests
- State
- Phase
- PillPanel
- Type
- MainActivity
- .onCreate
- .copy
- .showProblem
- SidebarFooter
- View
- .body
- Tone
- Bool
- .write
- Package.swift
- TextWatcher
- publish
- on
- Mode
- FlowRow
- env
- build
- with
- Listener
- build-llm.sh script

## God Nodes (most connected - your core abstractions)
1. `DictationScreen` - 39 edges
2. `MainActivity` - 32 edges
3. `Dictator` - 31 edges
4. `AppSettings` - 28 edges
5. `Recorder` - 28 edges
6. `DictationFormatter` - 27 edges
7. `ModelStore` - 27 edges
8. `DictationFormatter` - 24 edges
9. `LLM` - 22 edges
10. `HotkeyChoice` - 20 edges

## Surprising Connections (you probably didn't know these)
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `Notes for Copilot` --references--> `Inserter`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Inserter.swift
- `Notes for Copilot` --references--> `Hotkey`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Hotkey.swift
- `Notes for Copilot` --references--> `Dictator`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Dictator.swift
- `.meta` --references--> `HistoryEntry`  [INFERRED]
  mac/Sources/Dictation/MainView.swift → mac/Sources/Dictation/History.swift

## Import Cycles
- None detected.

## Communities (68 total, 28 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.13
Nodes (7): CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "AppSettings"
Cohesion: 0.14
Nodes (13): AppSettings, .cleanMode, .hotkey, .micUID, .playSounds, .restoreClipboard, .setupDone, .smartCleanup (+5 more)

### Community 3 - "Dictator"
Cohesion: 0.10
Nodes (17): DictationFormatter, Break, Command, Config, Kind, MARK, NEWLINE, OPEN (+9 more)

### Community 4 - "steps"
Cohesion: 0.05
Nodes (43): runs-on, steps, timeout-minutes, concurrency, cancel-in-progress, group, env, CRISPASR_SHA (+35 more)

### Community 5 - "SettingsScreen"
Cohesion: 0.13
Nodes (3): Page, SettingsScreen, TestActions

### Community 6 - "Recorder.kt"
Cohesion: 0.06
Nodes (13): Engine, Result, Mics, Kind, BLUETOOTH, PHONE, USB, WIRED (+5 more)

### Community 8 - "Ui.kt"
Cohesion: 0.16
Nodes (3): face(), iconButton(), oval()

### Community 9 - "Dictation"
Cohesion: 0.50
Nodes (3): Dictation, Getting the app, Measured

### Community 12 - "mac.yml"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 16 - "steps"
Cohesion: 0.08
Nodes (19): DictationFormatter, Command, Config, Kind, mark, newline, open, paragraph (+11 more)

### Community 17 - "Dictator"
Cohesion: 0.08
Nodes (10): Notes for Copilot, Dictator, Phase, idle, recording, working, Hotkey, PillPanel (+2 more)

### Community 18 - "LLM"
Cohesion: 0.07
Nodes (22): LLM, API, .hasModel, LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing (+14 more)

### Community 19 - "String"
Cohesion: 0.24
Nodes (6): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, empty

### Community 20 - "Dictator"
Cohesion: 0.20
Nodes (3): divider(), LevelMeter, Palette

### Community 23 - "steps"
Cohesion: 0.20
Nodes (12): steps, GH_REPO, GH_TOKEN, steps, continue-on-error, env, id, if (+4 more)

### Community 24 - "gen_rewrites.py"
Cohesion: 0.09
Nodes (10): Engine, API, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing (+2 more)

### Community 25 - "Package.swift"
Cohesion: 0.09
Nodes (10): History, .url, HistoryEntry, .body, ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow (+2 more)

### Community 26 - "steps"
Cohesion: 0.16
Nodes (6): .lastRecordingURL, ModelStore, .hasModel, .modelSizeText, .modelURL, .supportDir

### Community 28 - "with"
Cohesion: 0.08
Nodes (21): .keySymbol, .body, .body, KeyCap, .body, PillModel, Phase, hidden (+13 more)

### Community 30 - "Recorder"
Cohesion: 0.05
Nodes (13): Mic, Mics, Recorder, .isRecording, Link, .peakLevel, RecorderError, .errorDescription (+5 more)

### Community 31 - "like_eval.py"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 35 - "re"
Cohesion: 0.09
Nodes (17): Page, dictate, history, .icon, .id, settings, words, HotkeyChoice (+9 more)

### Community 37 - "SettingsScreen.kt"
Cohesion: 0.15
Nodes (10): HistoryRow, .body, .meta, SetupCard, .allSet, .doneCount, .downloadFraction, .modelDetail (+2 more)

### Community 38 - "Foundation"
Cohesion: 0.07
Nodes (13): AppKit, ApplicationServices, AudioToolbox, AVFoundation, Combine, CoreAudio, DictationText, Foundation (+5 more)

### Community 40 - "State"
Cohesion: 0.29
Nodes (5): State, downloading, failed, missing, ready

### Community 41 - "Phase"
Cohesion: 0.22
Nodes (7): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, bundle.sh script

### Community 44 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 45 - "MainActivity"
Cohesion: 0.16
Nodes (17): DictateTab, .body, .recording, .wordCount, LevelBar, .body, MainView, .body (+9 more)

### Community 47 - ".onCreate"
Cohesion: 0.50
Nodes (6): dp(), label(), pill(), rounded(), style(), tag()

### Community 51 - "SidebarFooter"
Cohesion: 0.40
Nodes (4): SidebarFooter, .body, .dot, .line

### Community 52 - "View"
Cohesion: 0.33
Nodes (3): HistoryTab, .filtered, .groups

### Community 53 - ".body"
Cohesion: 0.24
Nodes (4): LoginItem, .isOn, .body, .body

### Community 55 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 56 - "Bool"
Cohesion: 0.40
Nodes (5): ButtonKind, FILLED, OUTLINED, TEXT, TONAL

### Community 62 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 67 - "Mode"
Cohesion: 0.33
Nodes (6): Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING

### Community 69 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, LLAMA_TAG, LLM_REPO, MODEL_URL

### Community 70 - "build"
Cohesion: 0.50
Nodes (4): runs-on, timeout-minutes, jobs, build

### Community 71 - "with"
Cohesion: 0.50
Nodes (4): with, key, name, path

## Knowledge Gaps
- **151 isolated node(s):** `rightOption`, `rightCommand`, `fn`, `.id`, `.label` (+146 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 404 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **28 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `Foundation`, `MainActivity`, `SidebarFooter`, `Package.swift`, `steps`, `gen_data.py`, `with`, `Recorder`?**
  _High betweenness centrality (0.303) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `DictationScreen` (e.g. with `FlowRow` and `oval()`) actually correct?**
  _`DictationScreen` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `rightOption`, `rightCommand`, `fn` to the rest of the system?**
  _151 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.fix` be split into smaller, more focused modules?**
  _Cohesion score 0.12701612903225806 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `cleanup_eval.py` to `DictationScreen`, `MainActivity.kt`, `.onDownload`, `PillPanel`, `Dictator`, `.showProblem`?**
  _High betweenness centrality (0.219) - this node is a cross-community bridge._
- **Are the 6 inferred relationships involving `Dictator` (e.g. with `Notes for Copilot` and `AppDelegate`) actually correct?**
  _`Dictator` has 6 INFERRED edges - model-reasoned connections that need verification._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.14285714285714285 - nodes in this community are weakly interconnected._