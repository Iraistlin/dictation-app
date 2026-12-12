# Graph Report - dictation-app  (2026-12-12)

## Corpus Check
- 62 files · ~41,244 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 22 file(s) not represented in the graph (top: .xml 17, (none) 2, .keystore 1)
- WARNING: 22 of 87 files seen (25%) have no supported extractor and are missing from this graph entirely. It may look complete while representing only part of the codebase.

## Summary
- 1188 nodes · 2256 edges · 76 communities (45 shown, 31 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 136 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `794cc88b`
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
- ModelStore
- gen_data.py
- with
- MainActivity
- Recorder
- Inserter
- train.py
- HistoryActivity.kt
- dictllm.c
- re
- Snippets
- View
- .isRequest
- CleanupGuardTests
- History
- Phase
- .stopAndTranscribe
- Type
- DictateTab
- .body
- AppDelegate.swift
- .setStatus
- DictationFormatterTests
- HistoryTab
- VisualEffect
- LevelMeter
- Page
- Tone
- State
- .write
- Package.swift
- publish
- on
- RecorderError
- FlowRow
- env
- build
- with
- Side by side: our app vs Wispr Flow vs Eloquent
- build-llm.sh script
- .missingNumbers
- .entries
- DictationText
- XCTestCase
- Foundation

## God Nodes (most connected - your core abstractions)
1. `DictationScreen` - 39 edges
2. `Dictator` - 35 edges
3. `ModelStore` - 35 edges
4. `AppSettings` - 32 edges
5. `MainActivity` - 32 edges
6. `Recorder` - 29 edges
7. `DictationFormatter` - 25 edges
8. `LLM` - 25 edges
9. `DictationFormatter` - 25 edges
10. `Engine` - 21 edges

## Surprising Connections (you probably didn't know these)
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `Notes for Copilot` --references--> `Inserter`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Inserter.swift
- `Notes for Copilot` --references--> `Dictator`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Dictator.swift
- `Notes for Copilot` --references--> `Hotkey`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Hotkey.swift
- `.meta` --references--> `HistoryEntry`  [INFERRED]
  mac/Sources/Dictation/MainView.swift → mac/Sources/Dictation/History.swift

## Import Cycles
- None detected.

## Communities (76 total, 31 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.13
Nodes (8): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "AppSettings"
Cohesion: 0.11
Nodes (17): Combine, AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .playSounds, .restoreClipboard (+9 more)

### Community 3 - "Dictator"
Cohesion: 0.10
Nodes (18): DictationFormatter, Break, Command, Config, Kind, MARK, NEWLINE, OPEN (+10 more)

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
Nodes (15): ButtonKind, FILLED, OUTLINED, TEXT, TONAL, divider(), dp(), face() (+7 more)

### Community 9 - "Dictation"
Cohesion: 0.50
Nodes (3): Dictation, Getting the app, Measured

### Community 12 - "mac.yml"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 16 - "steps"
Cohesion: 0.12
Nodes (17): DictationFormatter, Command, Config, Kind, mark, newline, open, paragraph (+9 more)

### Community 17 - "Dictator"
Cohesion: 0.05
Nodes (18): AppKit, ApplicationServices, Notes for Copilot, Dictator, Phase, idle, recording, working (+10 more)

### Community 18 - "LLM"
Cohesion: 0.07
Nodes (24): LLM, API, .hasModel, LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing (+16 more)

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
Cohesion: 0.06
Nodes (17): History, .stats, .url, HistoryEntry, .item, ActiveWindow, .canBecomeKey, .canBecomeMain (+9 more)

### Community 26 - "ModelStore"
Cohesion: 0.12
Nodes (8): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .modelSizeText, .modelURL, .progress, .supportDir

### Community 28 - "with"
Cohesion: 0.13
Nodes (16): .keySymbol, .body, StatsRow, .body, Tip, .body, KeyCap, .body (+8 more)

### Community 30 - "Recorder"
Cohesion: 0.12
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 32 - "train.py"
Cohesion: 0.15
Nodes (8): RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING, Spring

### Community 33 - "HistoryActivity.kt"
Cohesion: 0.13
Nodes (3): HistoryActivity, TextWatcher, rounded()

### Community 35 - "re"
Cohesion: 0.14
Nodes (10): HotkeyChoice, .deviceMask, .flag, fn, .id, .keyCode, .label, rightCommand (+2 more)

### Community 36 - "Snippets"
Cohesion: 0.35
Nodes (3): Snippets, Entry, SnippetsTests

### Community 37 - "View"
Cohesion: 0.13
Nodes (18): LevelBar, .body, .body, PageHeader, .body, Panel, SettingsTab, .textModelStatus (+10 more)

### Community 41 - "Phase"
Cohesion: 0.22
Nodes (7): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, bundle.sh script

### Community 44 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 45 - "DictateTab"
Cohesion: 0.13
Nodes (12): DictateTab, .askBox, .notesShown, .recording, .wordCount, SetupCard, .allSet, .doneCount (+4 more)

### Community 46 - ".body"
Cohesion: 0.16
Nodes (4): Permissions, .micStatus, .body, .body

### Community 47 - "AppDelegate.swift"
Cohesion: 0.33
Nodes (3): LoginItem, .isOn, ServiceManagement

### Community 49 - "DictationFormatterTests"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 51 - "HistoryTab"
Cohesion: 0.17
Nodes (7): HistoryRow, .body, .meta, HistoryTab, .body, .filtered, .groups

### Community 54 - "Page"
Cohesion: 0.22
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

### Community 55 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 57 - "State"
Cohesion: 0.33
Nodes (5): State, downloading, failed, missing, ready

### Community 62 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "RecorderError"
Cohesion: 0.22
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 69 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, LLAMA_TAG, LLM_REPO, MODEL_URL

### Community 70 - "build"
Cohesion: 0.50
Nodes (4): runs-on, timeout-minutes, jobs, build

### Community 71 - "with"
Cohesion: 0.50
Nodes (4): with, key, name, path

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 76 - "DictationText"
Cohesion: 0.27
Nodes (3): DictationText, LLMCheck, XCTest

### Community 77 - "XCTestCase"
Cohesion: 0.22
Nodes (3): LiveText, LiveTextTests, FormatterNamesTests

### Community 79 - "Foundation"
Cohesion: 0.12
Nodes (6): AudioToolbox, AVFoundation, CoreAudio, Foundation, MicWatcher, Wav

## Knowledge Gaps
- **161 isolated node(s):** `PackageDescription`, `.entry`, `.cleanMode`, `.hotkey`, `.liveText` (+156 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 430 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **31 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `View`, `DictateTab`, `gen_rewrites.py`, `Package.swift`, `ModelStore`, `gen_data.py`, `Recorder`?**
  _High betweenness centrality (0.277) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `DictationScreen` (e.g. with `FlowRow` and `oval()`) actually correct?**
  _`DictationScreen` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PackageDescription`, `.entry`, `.cleanMode` to the rest of the system?**
  _161 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.fix` be split into smaller, more focused modules?**
  _Cohesion score 0.1268939393939394 - nodes in this community are weakly interconnected._
- **Why does `SidebarFooter` connect `View` to `Dictator`, `String`, `with`, `AppSettings`?**
  _High betweenness centrality (0.224) - this node is a cross-community bridge._
- **Are the 6 inferred relationships involving `Dictator` (e.g. with `Notes for Copilot` and `AppDelegate`) actually correct?**
  _`Dictator` has 6 INFERRED edges - model-reasoned connections that need verification._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.11052631578947368 - nodes in this community are weakly interconnected._