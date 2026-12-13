# Graph Report - dictation-app  (2026-12-13)

## Corpus Check
- 84 files · ~63,794 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 23 file(s) not represented in the graph (top: .xml 17, (none) 3, .keystore 1)
- WARNING: 23 of 113 files seen (20%) have no supported extractor and are missing from this graph entirely. It may look complete while representing only part of the codebase.

## Summary
- 1541 nodes · 2828 edges · 103 communities (70 shown, 33 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 148 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `1b0e469b`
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
- Test
- .run
- steps
- gen_rewrites.py
- HistoryEntry
- ModelStore
- gen_data.py
- with
- MainActivity
- Recorder
- Inserter
- train.py
- .render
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
- rewrite-retry-eval.yml
- publish-text-model.yml
- Hotkey
- DictationFormatterTests
- gen_data.py
- PillModel
- AppKit
- train.py
- Tone
- .setStatus
- json
- .write
- Package.swift
- PillPanel
- SetupCard
- publish
- on
- cleanup_eval.py
- ButtonKind
- Phase
- env
- build
- with
- Side by side: our app vs Wispr Flow vs Eloquent
- build-llm.sh script
- .entries
- DictationText
- Foundation
- Mic
- .runMic
- like_eval.py
- teacher
- teacher
- inputs
- HistoryTools
- rewrite-train.yml
- gen_rewrites.py
- re
- History
- RecorderError
- rewrite_eval.py
- resume_run
- .write
- steps
- with
- SettingsTab
- HistoryActivity.kt
- train
- baselines
- teacher_run

## God Nodes (most connected - your core abstractions)
1. `DictationScreen` - 39 edges
2. `Dictator` - 35 edges
3. `ModelStore` - 35 edges
4. `AppSettings` - 32 edges
5. `MainActivity` - 32 edges
6. `Recorder` - 29 edges
7. `DictationFormatter` - 26 edges
8. `LLM` - 25 edges
9. `DictationFormatter` - 25 edges
10. `Engine` - 21 edges

## Surprising Connections (you probably didn't know these)
- `Notes for Copilot` --references--> `Dictator`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Dictator.swift
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `Notes for Copilot` --references--> `Inserter`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Inserter.swift
- `Notes for Copilot` --references--> `Hotkey`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Hotkey.swift
- `AppDelegate` --calls--> `Dictator`  [INFERRED]
  mac/Sources/Dictation/AppDelegate.swift → mac/Sources/Dictation/Dictator.swift

## Import Cycles
- None detected.

## Communities (103 total, 33 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.13
Nodes (8): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "AppSettings"
Cohesion: 0.12
Nodes (16): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .playSounds, .restoreClipboard, .setupDone (+8 more)

### Community 3 - "Dictator"
Cohesion: 0.17
Nodes (16): DictationFormatter, Break, Command, Config, Kind, MARK, NEWLINE, OPEN (+8 more)

### Community 4 - "steps"
Cohesion: 0.05
Nodes (43): runs-on, steps, timeout-minutes, concurrency, cancel-in-progress, group, env, CRISPASR_SHA (+35 more)

### Community 6 - "Recorder.kt"
Cohesion: 0.06
Nodes (14): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, Recorder (+6 more)

### Community 7 - "MainActivity.kt"
Cohesion: 0.07
Nodes (3): TextWatcher, DictationFormatterTest, Case

### Community 8 - "Ui.kt"
Cohesion: 0.10
Nodes (7): divider(), face(), FlowRow, iconButton(), LevelMeter, oval(), Palette

### Community 9 - "Dictation"
Cohesion: 0.29
Nodes (6): Builds, Dictation, How a dictation flows, Measured, Memory and disk, Where things are

### Community 12 - "mac.yml"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 16 - "steps"
Cohesion: 0.12
Nodes (17): DictationFormatter, Command, Config, Kind, mark, newline, open, paragraph (+9 more)

### Community 18 - "LLM"
Cohesion: 0.05
Nodes (26): LLM, API, .hasModel, LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing (+18 more)

### Community 19 - "String"
Cohesion: 0.22
Nodes (6): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, empty

### Community 20 - "Test"
Cohesion: 0.08
Nodes (10): Snippets, Entry, CommonWords, NameFixer, Piece, WordLearner, Suggestion, NameFixerTest (+2 more)

### Community 22 - ".run"
Cohesion: 0.16
Nodes (7): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens, SwiftUI

### Community 23 - "steps"
Cohesion: 0.20
Nodes (12): steps, GH_REPO, GH_TOKEN, steps, continue-on-error, env, id, if (+4 more)

### Community 24 - "gen_rewrites.py"
Cohesion: 0.09
Nodes (10): Engine, API, EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing (+2 more)

### Community 25 - "HistoryEntry"
Cohesion: 0.13
Nodes (8): HistoryEntry, .item, HistoryRow, .body, .meta, HistoryTab, .filtered, .groups

### Community 26 - "ModelStore"
Cohesion: 0.10
Nodes (13): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .modelSizeText, .modelURL, .progress, State (+5 more)

### Community 27 - "gen_data.py"
Cohesion: 0.12
Nodes (3): AppDelegate, LoginItem, .isOn

### Community 28 - "with"
Cohesion: 0.11
Nodes (15): .keySymbol, .body, .body, KeyCap, .body, PillView, .body, .content (+7 more)

### Community 30 - "Recorder"
Cohesion: 0.14
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "Inserter"
Cohesion: 0.16
Nodes (7): ApplicationServices, Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 32 - "train.py"
Cohesion: 0.15
Nodes (8): RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING, Spring

### Community 33 - ".render"
Cohesion: 0.33
Nodes (7): HistoryActivity, dp(), label(), pill(), rounded(), style(), tag()

### Community 35 - "re"
Cohesion: 0.09
Nodes (18): Page, dictate, history, .icon, .id, settings, snippets, words (+10 more)

### Community 36 - "Snippets"
Cohesion: 0.35
Nodes (3): Snippets, Entry, SnippetsTests

### Community 37 - "View"
Cohesion: 0.16
Nodes (17): MainView, .body, PageHeader, .body, Panel, SidebarFooter, .body, .dot (+9 more)

### Community 41 - "Phase"
Cohesion: 0.22
Nodes (7): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, bundle.sh script

### Community 44 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 45 - "DictateTab"
Cohesion: 0.24
Nodes (5): DictateTab, .askBox, .notesShown, .recording, .wordCount

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 47 - "publish-text-model.yml"
Cohesion: 0.06
Nodes (33): env, GH_TOKEN, TAG, TRAIN_RUN, tag, train_run, jobs, publish (+25 more)

### Community 49 - "DictationFormatterTests"
Cohesion: 0.26
Nodes (4): .line, DictationFormatterTests, Case, ParseError

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "PillModel"
Cohesion: 0.20
Nodes (6): PillModel, Phase, hidden, listening, message, working

### Community 53 - "AppKit"
Cohesion: 0.22
Nodes (5): AppKit, AVFoundation, Combine, CoreAudio, ServiceManagement

### Community 54 - "train.py"
Cohesion: 0.14
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 60 - "PillPanel"
Cohesion: 0.28
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

### Community 61 - "SetupCard"
Cohesion: 0.22
Nodes (7): SetupCard, .allSet, .doneCount, .downloadFraction, .modelDetail, StepRow, .body

### Community 62 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "cleanup_eval.py"
Cohesion: 0.18
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 67 - "ButtonKind"
Cohesion: 0.40
Nodes (5): ButtonKind, FILLED, OUTLINED, TEXT, TONAL

### Community 68 - "Phase"
Cohesion: 0.40
Nodes (4): Phase, idle, recording, working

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
Cohesion: 0.23
Nodes (4): DictationText, LiveTextTests, FormatterNamesTests, XCTest

### Community 79 - "Foundation"
Cohesion: 0.13
Nodes (3): Foundation, LLMCheck, LiveText

### Community 80 - "Mic"
Cohesion: 0.16
Nodes (4): AudioToolbox, Mic, Mics, MicWatcher

### Community 82 - "like_eval.py"
Cohesion: 0.27
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "teacher"
Cohesion: 0.40
Nodes (5): teacher, if, name, runs-on, timeout-minutes

### Community 84 - "teacher"
Cohesion: 0.25
Nodes (9): strategy, model, shard, name, quant, repo, fail-fast, matrix (+1 more)

### Community 85 - "inputs"
Cohesion: 0.14
Nodes (14): default, description, required, default, description, required, extra_run, extra_run2 (+6 more)

### Community 86 - "HistoryTools"
Cohesion: 0.16
Nodes (5): HistoryTools, Item, Stats, HistoryToolsTests, .cal

### Community 87 - "rewrite-train.yml"
Cohesion: 0.18
Nodes (10): concurrency, cancel-in-progress, group, env, TEACHER, jobs, name, permissions (+2 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "re"
Cohesion: 0.30
Nodes (5): check(), names(), numbers(), shape(), spelled()

### Community 90 - "History"
Cohesion: 0.23
Nodes (4): History, .stats, .url, .body

### Community 91 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 92 - "rewrite_eval.py"
Cohesion: 0.23
Nodes (8): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request()

### Community 93 - "resume_run"
Cohesion: 0.50
Nodes (4): resume_run, default, description, required

### Community 95 - "steps"
Cohesion: 0.36
Nodes (9): steps, RESUME, env, if, name, run, uses, steps (+1 more)

### Community 96 - "with"
Cohesion: 0.22
Nodes (9): with, github-token, key, merge-multiple, name, path, pattern, retention-days (+1 more)

### Community 97 - "SettingsTab"
Cohesion: 0.11
Nodes (8): Permissions, .micStatus, LevelBar, .body, SettingsTab, .body, .textModelStatus, .body

### Community 99 - "train"
Cohesion: 0.40
Nodes (5): train, if, needs, runs-on, timeout-minutes

### Community 100 - "baselines"
Cohesion: 0.50
Nodes (4): name, runs-on, timeout-minutes, baselines

### Community 102 - "teacher_run"
Cohesion: 0.50
Nodes (4): teacher_run, default, description, required

## Knowledge Gaps
- **161 isolated node(s):** `libraryMissing`, `modelMissing`, `openFailed`, `generateFailed`, `.errorDescription` (+156 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 573 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **33 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `Phase`, `View`, `.deliver`, `DictateTab`, `Hotkey`, `PillModel`, `AppKit`, `.run`, `ModelStore`, `gen_data.py`, `PillPanel`, `Recorder`?**
  _High betweenness centrality (0.195) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `DictationScreen` (e.g. with `FlowRow` and `oval()`) actually correct?**
  _`DictationScreen` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `libraryMissing`, `modelMissing`, `openFailed` to the rest of the system?**
  _161 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.fix` be split into smaller, more focused modules?**
  _Cohesion score 0.1268939393939394 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `DictationScreen`, `.refreshModelState`, `MainActivity.kt`, `Hotkey`, `.setStatus`?**
  _High betweenness centrality (0.160) - this node is a cross-community bridge._
- **Are the 6 inferred relationships involving `Dictator` (e.g. with `Notes for Copilot` and `AppDelegate`) actually correct?**
  _`Dictator` has 6 INFERRED edges - model-reasoned connections that need verification._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.11764705882352941 - nodes in this community are weakly interconnected._