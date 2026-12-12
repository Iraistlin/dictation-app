# Graph Report - dictation-app  (2026-12-12)

## Corpus Check
- 49 files · ~32,777 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 22 file(s) not represented in the graph (top: .xml 17, (none) 2, .keystore 1)
- WARNING: 22 of 72 files seen (31%) have no supported extractor and are missing from this graph entirely. It may look complete while representing only part of the codebase.

## Summary
- 1045 nodes · 1957 edges · 78 communities (49 shown, 29 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 130 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `0fbdc034`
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
- Ui.kt
- Dictation
- CLAUDE.md
- mac.yml
- Engine
- steps
- steps
- LLM
- String
- Palette
- SettingsActivity
- steps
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
- merge.py
- re
- History
- SetupCard
- Foundation
- AppKit
- RecorderError
- mac.yml
- CleanupGuardTests
- .onCreate
- Type
- PageHeader
- Page
- style
- Permissions
- Audio.swift
- .flashCopied
- MainView.swift
- HistoryTab
- Bool
- VisualEffect
- Tone
- ButtonKind
- DictateTab
- Dictation for Mac
- Package.swift
- .render
- dictllm.c
- publish
- on
- PillView
- Mode
- FlowRow
- env
- build
- with
- Task
- build-llm.sh script
- API
- State
- LLMError

## God Nodes (most connected - your core abstractions)
1. `DictationScreen` - 39 edges
2. `MainActivity` - 32 edges
3. `Dictator` - 31 edges
4. `Recorder` - 28 edges
5. `ModelStore` - 27 edges
6. `AppSettings` - 26 edges
7. `DictationFormatter` - 25 edges
8. `DictationFormatter` - 24 edges
9. `LLM` - 22 edges
10. `Engine` - 20 edges

## Surprising Connections (you probably didn't know these)
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `Notes for Copilot` --references--> `Inserter`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Inserter.swift
- `Notes for Copilot` --references--> `Dictator`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Dictator.swift
- `Notes for Copilot` --references--> `Hotkey`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Hotkey.swift
- `.body` --calls--> `.content`  [INFERRED]
  mac/Sources/Dictation/MainView.swift → mac/Sources/Dictation/Pill.swift

## Import Cycles
- None detected.

## Communities (78 total, 29 thin omitted)

### Community 1 - "HotkeyChoice"
Cohesion: 0.14
Nodes (13): AppSettings, .cleanMode, .hotkey, .micUID, .playSounds, .restoreClipboard, .setupDone, .smartCleanup (+5 more)

### Community 3 - "Dictator"
Cohesion: 0.10
Nodes (17): DictationFormatter, Break, Command, Config, Kind, MARK, NEWLINE, OPEN (+9 more)

### Community 4 - "steps"
Cohesion: 0.05
Nodes (43): runs-on, steps, timeout-minutes, concurrency, cancel-in-progress, group, env, CRISPASR_SHA (+35 more)

### Community 5 - "DictationFormatter"
Cohesion: 0.20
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
Cohesion: 0.09
Nodes (18): DictationFormatter, Command, Config, Kind, mark, newline, open, paragraph (+10 more)

### Community 17 - "steps"
Cohesion: 0.06
Nodes (16): Notes for Copilot, Dictator, Phase, idle, recording, working, Hotkey, PillModel (+8 more)

### Community 18 - "LLM"
Cohesion: 0.21
Nodes (3): LLM, .hasModel, .modelURL

### Community 19 - "String"
Cohesion: 0.24
Nodes (6): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, empty

### Community 20 - "Palette"
Cohesion: 0.22
Nodes (3): divider(), LevelMeter, Palette

### Community 23 - "steps"
Cohesion: 0.20
Nodes (12): steps, GH_REPO, GH_TOKEN, steps, continue-on-error, env, id, if (+4 more)

### Community 24 - "gen_rewrites.py"
Cohesion: 0.09
Nodes (10): Engine, API, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing (+2 more)

### Community 25 - "Package.swift"
Cohesion: 0.08
Nodes (13): History, .url, HistoryEntry, HistoryRow, .body, .meta, .body, ActiveWindow (+5 more)

### Community 26 - "cleanup-train.yml"
Cohesion: 0.16
Nodes (6): .lastRecordingURL, ModelStore, .hasModel, .modelSizeText, .modelURL, .supportDir

### Community 27 - "gen_data.py"
Cohesion: 0.11
Nodes (3): AppDelegate, MicWatcher, MainView

### Community 28 - "with"
Cohesion: 0.24
Nodes (11): Tip, .body, KeyCap, .body, .content, PulsingDot, .body, ThinkingDots (+3 more)

### Community 30 - "rewrite-train.yml"
Cohesion: 0.11
Nodes (5): Recorder, .isRecording, Link, .peakLevel, SettingsTab

### Community 31 - "like_eval.py"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 32 - "train.py"
Cohesion: 0.26
Nodes (3): dp(), RecordButton, Spring

### Community 35 - "re"
Cohesion: 0.14
Nodes (10): HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode, .label, rightCommand (+2 more)

### Community 37 - "SetupCard"
Cohesion: 0.22
Nodes (7): SetupCard, .allSet, .doneCount, .downloadFraction, .modelDetail, StepRow, .body

### Community 38 - "Foundation"
Cohesion: 0.16
Nodes (4): DictationText, Foundation, LLMCheck, XCTest

### Community 39 - "AppKit"
Cohesion: 0.22
Nodes (5): AppKit, ApplicationServices, Combine, ServiceManagement, SwiftUI

### Community 40 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 41 - "mac.yml"
Cohesion: 0.22
Nodes (7): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, bundle.sh script

### Community 44 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 45 - "PageHeader"
Cohesion: 0.20
Nodes (9): LevelBar, .body, PageHeader, .body, Panel, .body, Token, .body (+1 more)

### Community 46 - "Page"
Cohesion: 0.22
Nodes (7): Page, dictate, history, .icon, .id, settings, words

### Community 47 - "style"
Cohesion: 0.70
Nodes (4): label(), pill(), style(), tag()

### Community 48 - "Permissions"
Cohesion: 0.16
Nodes (4): Permissions, .micStatus, .body, .body

### Community 49 - "Audio.swift"
Cohesion: 0.29
Nodes (4): AudioToolbox, AVFoundation, CoreAudio, Wav

### Community 51 - "MainView.swift"
Cohesion: 0.29
Nodes (6): .body, SidebarFooter, .body, .dot, .line, WordsTab

### Community 52 - "HistoryTab"
Cohesion: 0.33
Nodes (3): HistoryTab, .filtered, .groups

### Community 55 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 56 - "ButtonKind"
Cohesion: 0.40
Nodes (5): ButtonKind, FILLED, OUTLINED, TEXT, TONAL

### Community 57 - "DictateTab"
Cohesion: 0.40
Nodes (4): DictateTab, .body, .recording, .wordCount

### Community 62 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "PillView"
Cohesion: 0.29
Nodes (3): .keySymbol, PillView, .body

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

### Community 72 - "Task"
Cohesion: 0.17
Nodes (12): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+4 more)

### Community 75 - "State"
Cohesion: 0.29
Nodes (5): State, downloading, failed, missing, ready

### Community 76 - "LLMError"
Cohesion: 0.33
Nodes (6): LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

## Knowledge Gaps
- **150 isolated node(s):** `.cleanMode`, `.hotkey`, `.micUID`, `.playSounds`, `.restoreClipboard` (+145 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 400 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **29 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `steps` to `Foundation`, `MainView.swift`, `Package.swift`, `DictateTab`, `cleanup-train.yml`, `gen_data.py`, `rewrite-train.yml`?**
  _High betweenness centrality (0.332) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `DictationScreen` (e.g. with `FlowRow` and `oval()`) actually correct?**
  _`DictationScreen` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.cleanMode`, `.hotkey`, `.micUID` to the rest of the system?**
  _150 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `HotkeyChoice` be split into smaller, more focused modules?**
  _Cohesion score 0.14166666666666666 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `cleanup_eval.py` to `Engine`, `MainActivity.kt`, `.onCreate`, `steps`, `.flashCopied`?**
  _High betweenness centrality (0.272) - this node is a cross-community bridge._
- **Are the 6 inferred relationships involving `Dictator` (e.g. with `Notes for Copilot` and `AppDelegate`) actually correct?**
  _`Dictator` has 6 INFERRED edges - model-reasoned connections that need verification._
- **Should `Engine` be split into smaller, more focused modules?**
  _Cohesion score 0.13333333333333333 - nodes in this community are weakly interconnected._