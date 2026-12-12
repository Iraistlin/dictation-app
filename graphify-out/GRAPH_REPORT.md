# Graph Report - dictation-app  (2026-12-12)

## Corpus Check
- 53 files · ~36,197 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 22 file(s) not represented in the graph (top: .xml 17, (none) 2, .keystore 1)
- WARNING: 22 of 76 files seen (29%) have no supported extractor and are missing from this graph entirely. It may look complete while representing only part of the codebase.

## Summary
- 1107 nodes · 2087 edges · 76 communities (42 shown, 34 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 132 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `c773c1f9`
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
- History
- MainView.swift
- Foundation
- CleanupGuardTests
- Hotkey
- Phase
- Engine.kt
- Type
- PageHeader
- AppKit
- PillModel
- .copy
- SettingsTab
- PillPanel
- View
- .body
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
- Outcome

## God Nodes (most connected - your core abstractions)
1. `DictationScreen` - 39 edges
2. `MainActivity` - 32 edges
3. `Dictator` - 30 edges
4. `AppSettings` - 29 edges
5. `ModelStore` - 27 edges
6. `DictationFormatter` - 27 edges
7. `Recorder` - 27 edges
8. `DictationFormatter` - 24 edges
9. `LLM` - 22 edges
10. `HotkeyChoice` - 20 edges

## Surprising Connections (you probably didn't know these)
- `Notes for Copilot` --references--> `Dictator`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Dictator.swift
- `Notes for Copilot` --references--> `Inserter`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Inserter.swift
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `Notes for Copilot` --references--> `Hotkey`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Hotkey.swift
- `AppDelegate` --calls--> `Dictator`  [INFERRED]
  mac/Sources/Dictation/AppDelegate.swift → mac/Sources/Dictation/Dictator.swift

## Import Cycles
- None detected.

## Communities (76 total, 34 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.13
Nodes (7): CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "AppSettings"
Cohesion: 0.13
Nodes (14): AppSettings, .cleanMode, .hotkey, .micUID, .playSounds, .restoreClipboard, .setupDone, .smartCleanup (+6 more)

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
Cohesion: 0.08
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
Cohesion: 0.24
Nodes (6): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, empty

### Community 23 - "steps"
Cohesion: 0.20
Nodes (12): steps, GH_REPO, GH_TOKEN, steps, continue-on-error, env, id, if (+4 more)

### Community 24 - "gen_rewrites.py"
Cohesion: 0.09
Nodes (10): Engine, API, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing (+2 more)

### Community 25 - "Package.swift"
Cohesion: 0.08
Nodes (13): History, .url, HistoryEntry, HistoryRow, .body, .meta, .body, ActiveWindow (+5 more)

### Community 26 - "steps"
Cohesion: 0.11
Nodes (11): .lastRecordingURL, ModelStore, .hasModel, .modelSizeText, .modelURL, State, downloading, failed (+3 more)

### Community 28 - "with"
Cohesion: 0.15
Nodes (14): .keySymbol, .body, Tip, .body, KeyCap, .body, PillView, .content (+6 more)

### Community 30 - "Recorder"
Cohesion: 0.12
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 33 - "HistoryActivity.kt"
Cohesion: 0.13
Nodes (3): HistoryActivity, TextWatcher, rounded()

### Community 35 - "re"
Cohesion: 0.14
Nodes (10): HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode, .label, rightCommand (+2 more)

### Community 37 - "MainView.swift"
Cohesion: 0.12
Nodes (16): DictateTab, .recording, .wordCount, MainView, .body, SetupCard, .allSet, .doneCount (+8 more)

### Community 38 - "Foundation"
Cohesion: 0.07
Nodes (10): AudioToolbox, AVFoundation, CoreAudio, DictationText, Foundation, LLMCheck, VoiceEdit, VoiceEditTests (+2 more)

### Community 41 - "Phase"
Cohesion: 0.22
Nodes (7): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, bundle.sh script

### Community 44 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 45 - "PageHeader"
Cohesion: 0.24
Nodes (8): .body, PageHeader, .body, Panel, Token, .body, WordsTab, .body

### Community 46 - "AppKit"
Cohesion: 0.22
Nodes (5): AppKit, ApplicationServices, Combine, ServiceManagement, SwiftUI

### Community 47 - "PillModel"
Cohesion: 0.20
Nodes (6): PillModel, Phase, hidden, listening, message, working

### Community 49 - "SettingsTab"
Cohesion: 0.24
Nodes (5): LevelBar, .body, SettingsTab, .body, .body

### Community 51 - "PillPanel"
Cohesion: 0.28
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

### Community 52 - "View"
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

### Community 75 - "Outcome"
Cohesion: 0.50
Nodes (4): Outcome, copied, pasted, pastedAndCopied

## Knowledge Gaps
- **152 isolated node(s):** `idle`, `recording`, `working`, `ApplicationServices`, `pasted` (+147 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 408 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **34 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `MainView.swift`, `Hotkey`, `Phase`, `AppKit`, `PillModel`, `PillPanel`, `Package.swift`, `steps`, `gen_data.py`, `.deliver`?**
  _High betweenness centrality (0.300) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `DictationScreen` (e.g. with `FlowRow` and `oval()`) actually correct?**
  _`DictationScreen` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `idle`, `recording`, `working` to the rest of the system?**
  _152 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.fix` be split into smaller, more focused modules?**
  _Cohesion score 0.12701612903225806 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `cleanup_eval.py` to `DictationScreen`, `MainActivity.kt`, `Hotkey`, `Engine.kt`, `.onDestroy`?**
  _High betweenness centrality (0.242) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `Dictator` (e.g. with `Notes for Copilot` and `AppDelegate`) actually correct?**
  _`Dictator` has 5 INFERRED edges - model-reasoned connections that need verification._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.13333333333333333 - nodes in this community are weakly interconnected._