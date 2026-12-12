# Graph Report - dictation-app  (2026-12-12)

## Corpus Check
- 57 files · ~37,500 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 22 file(s) not represented in the graph (top: .xml 17, (none) 2, .keystore 1)
- WARNING: 22 of 80 files seen (28%) have no supported extractor and are missing from this graph entirely. It may look complete while representing only part of the codebase.

## Summary
- 1149 nodes · 2182 edges · 71 communities (43 shown, 28 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 141 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `50f2e541`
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
- MainActivity.kt
- Ui.kt
- Dictation
- CLAUDE.md
- mac.yml
- Engine
- steps
- Dictator
- LLM
- String
- Mic
- .runMic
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
- Snippets
- View
- Foundation
- CleanupGuardTests
- History
- Phase
- Engine.kt
- Type
- SetupCard
- PillModel
- .body
- PillPanel
- HistoryTab
- Page
- Tone
- Bool
- .start
- .write
- Package.swift
- VisualEffect
- publish
- on
- RecorderError
- Mode
- FlowRow
- env
- build
- with
- Phase
- build-llm.sh script

## God Nodes (most connected - your core abstractions)
1. `DictationScreen` - 39 edges
2. `MainActivity` - 32 edges
3. `AppSettings` - 30 edges
4. `Dictator` - 30 edges
5. `DictationFormatter` - 27 edges
6. `ModelStore` - 27 edges
7. `Recorder` - 27 edges
8. `DictationFormatter` - 24 edges
9. `LLM` - 22 edges
10. `HistoryEntry` - 21 edges

## Surprising Connections (you probably didn't know these)
- `Notes for Copilot` --references--> `Dictator`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Dictator.swift
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `Notes for Copilot` --references--> `Inserter`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Inserter.swift
- `Notes for Copilot` --references--> `Hotkey`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Hotkey.swift
- `.meta` --references--> `HistoryEntry`  [INFERRED]
  mac/Sources/Dictation/MainView.swift → mac/Sources/Dictation/History.swift

## Import Cycles
- None detected.

## Communities (71 total, 28 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.13
Nodes (7): CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "AppSettings"
Cohesion: 0.12
Nodes (15): AppSettings, .cleanMode, .hotkey, .micUID, .playSounds, .restoreClipboard, .setupDone, .smartCleanup (+7 more)

### Community 3 - "Dictator"
Cohesion: 0.10
Nodes (17): DictationFormatter, Break, Command, Config, Kind, MARK, NEWLINE, OPEN (+9 more)

### Community 4 - "steps"
Cohesion: 0.05
Nodes (43): runs-on, steps, timeout-minutes, concurrency, cancel-in-progress, group, env, CRISPASR_SHA (+35 more)

### Community 6 - "Recorder.kt"
Cohesion: 0.08
Nodes (11): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, Recorder (+3 more)

### Community 7 - "MainActivity.kt"
Cohesion: 0.07
Nodes (4): TextWatcher, SettingsActivity, Listener, TestActions

### Community 8 - "Ui.kt"
Cohesion: 0.11
Nodes (11): divider(), dp(), face(), iconButton(), label(), LevelMeter, oval(), Palette (+3 more)

### Community 9 - "Dictation"
Cohesion: 0.50
Nodes (3): Dictation, Getting the app, Measured

### Community 12 - "mac.yml"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 16 - "steps"
Cohesion: 0.08
Nodes (19): DictationFormatter, Command, Config, Kind, mark, newline, open, paragraph (+11 more)

### Community 18 - "LLM"
Cohesion: 0.07
Nodes (22): LLM, API, .hasModel, LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing (+14 more)

### Community 19 - "String"
Cohesion: 0.22
Nodes (6): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, empty

### Community 23 - "steps"
Cohesion: 0.20
Nodes (12): steps, GH_REPO, GH_TOKEN, steps, continue-on-error, env, id, if (+4 more)

### Community 24 - "gen_rewrites.py"
Cohesion: 0.09
Nodes (10): Engine, API, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing (+2 more)

### Community 25 - "Package.swift"
Cohesion: 0.05
Nodes (20): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+12 more)

### Community 26 - "steps"
Cohesion: 0.11
Nodes (11): .lastRecordingURL, ModelStore, .hasModel, .modelSizeText, .modelURL, State, downloading, failed (+3 more)

### Community 27 - "gen_data.py"
Cohesion: 0.11
Nodes (4): AppDelegate, LoginItem, .isOn, MicWatcher

### Community 28 - "with"
Cohesion: 0.14
Nodes (13): .keySymbol, .body, .body, KeyCap, .body, PillView, .content, PulsingDot (+5 more)

### Community 30 - "Recorder"
Cohesion: 0.12
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "like_eval.py"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 33 - "HistoryActivity.kt"
Cohesion: 0.13
Nodes (3): HistoryActivity, TextWatcher, rounded()

### Community 35 - "re"
Cohesion: 0.09
Nodes (12): Notes for Copilot, Hotkey, HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode (+4 more)

### Community 36 - "Snippets"
Cohesion: 0.29
Nodes (4): .line, Snippets, Entry, SnippetsTests

### Community 37 - "View"
Cohesion: 0.17
Nodes (17): .body, LevelBar, .body, MainView, .body, PageHeader, .body, Panel (+9 more)

### Community 38 - "Foundation"
Cohesion: 0.05
Nodes (15): AppKit, ApplicationServices, AudioToolbox, AVFoundation, Combine, CoreAudio, DictationText, Foundation (+7 more)

### Community 41 - "Phase"
Cohesion: 0.22
Nodes (7): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, bundle.sh script

### Community 44 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 45 - "SetupCard"
Cohesion: 0.15
Nodes (10): DictateTab, .recording, .wordCount, SetupCard, .allSet, .doneCount, .downloadFraction, .modelDetail (+2 more)

### Community 47 - "PillModel"
Cohesion: 0.33
Nodes (5): Phase, hidden, listening, message, working

### Community 48 - ".body"
Cohesion: 0.16
Nodes (4): Permissions, .micStatus, .body, .body

### Community 51 - "PillPanel"
Cohesion: 0.19
Nodes (4): PillModel, PillPanel, .canBecomeKey, .canBecomeMain

### Community 52 - "HistoryTab"
Cohesion: 0.33
Nodes (3): HistoryTab, .filtered, .groups

### Community 54 - "Page"
Cohesion: 0.25
Nodes (7): Page, dictate, history, .icon, .id, settings, words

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

### Community 66 - "RecorderError"
Cohesion: 0.33
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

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

### Community 72 - "Phase"
Cohesion: 0.40
Nodes (4): Phase, idle, recording, working

## Knowledge Gaps
- **153 isolated node(s):** `.cal`, `dictate`, `history`, `words`, `settings` (+148 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 414 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **28 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `re`, `View`, `Foundation`, `Phase`, `SetupCard`, `.deliver`, `PillPanel`, `Package.swift`, `steps`, `gen_data.py`?**
  _High betweenness centrality (0.296) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `DictationScreen` (e.g. with `FlowRow` and `oval()`) actually correct?**
  _`DictationScreen` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.cal`, `dictate`, `history` to the rest of the system?**
  _153 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.fix` be split into smaller, more focused modules?**
  _Cohesion score 0.13333333333333333 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `cleanup_eval.py` to `DictationScreen`, `re`, `Engine.kt`, `MainActivity.kt`?**
  _High betweenness centrality (0.211) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `Dictator` (e.g. with `Notes for Copilot` and `AppDelegate`) actually correct?**
  _`Dictator` has 5 INFERRED edges - model-reasoned connections that need verification._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.11764705882352941 - nodes in this community are weakly interconnected._