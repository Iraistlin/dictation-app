# Graph Report - dictation-app  (2026-12-13)

## Corpus Check
- 105 files · ~73,635 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 26 file(s) not represented in the graph (top: .xml 17, (none) 5, .keystore 1)

## Summary
- 1791 nodes · 3285 edges · 122 communities (82 shown, 40 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 179 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `23975797`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .fix
- AppSettings
- DictationScreen
- Dictator
- steps
- Recorder.kt
- Ui.kt
- Dictation
- CLAUDE.md
- mac.yml
- MainActivity
- steps
- Dictator
- LLM
- Test
- Test
- .run
- steps
- Engine
- with
- ModelStore
- gen_data.py
- ScreenshotTest.kt
- SettingsScreen
- Recorder
- Inserter
- train.py
- SetupCard
- Mics
- HotkeyChoice
- DictationText
- Equatable
- .entries
- PageHeader
- graph.yml
- Phase
- publish-text-model.yml
- dictllm.c
- SettingsTab
- rewrite-retry-eval.yml
- steps
- SettingsActivity
- tag
- DictateTab
- gen_data.py
- View
- AppKit
- train.py
- TextModel.kt
- VisualEffect
- test_helper.py
- .write
- Package.swift
- Mic
- TextWatcher
- publish
- on
- cleanup_eval.py
- API
- Type
- env
- build
- with
- Side by side: our app vs Wispr Flow vs Eloquent
- build-llm.sh script
- Hotkey
- TextTask
- .write
- publish
- extra_run
- PillPanel
- Foundation
- like_eval.py
- .runMic
- with
- inputs
- HistoryEntry
- rewrite-train.yml
- gen_rewrites.py
- re
- Tone
- TextModel
- rewrite_eval.py
- resume_run
- with
- build.yml
- jobs
- .body
- .render
- publish
- os
- on
- LevelMeter
- .swiftlint.yml
- env
- .liveTick
- EngineError
- env
- Listener
- RecorderError
- PillModel
- RewriteCheck
- TextTasksTest
- Phase
- .onCreate

## God Nodes (most connected - your core abstractions)
1. `DictationScreen` - 39 edges
2. `MainActivity` - 37 edges
3. `Dictator` - 35 edges
4. `ModelStore` - 35 edges
5. `AppSettings` - 32 edges
6. `DictationFormatter` - 31 edges
7. `Recorder` - 29 edges
8. `DictationFormatter` - 28 edges
9. `LLM` - 25 edges
10. `Engine` - 21 edges

## Surprising Connections (you probably didn't know these)
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `Notes for Copilot` --references--> `Dictator`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Dictator.swift
- `Notes for Copilot` --references--> `Inserter`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Inserter.swift
- `Notes for Copilot` --references--> `Hotkey`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Hotkey.swift
- `main()` --calls--> `dictllm_close()`  [INFERRED]
  llm-cli/dictllm_cli.c → mac/llm/dictllm.c

## Import Cycles
- None detected.

## Communities (122 total, 40 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.12
Nodes (8): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "AppSettings"
Cohesion: 0.10
Nodes (18): SidebarFooter, .body, .dot, .line, AppSettings, .cleanMode, .hotkey, .liveText (+10 more)

### Community 3 - "Dictator"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 6 - "Recorder.kt"
Cohesion: 0.10
Nodes (4): Recorder, Listener, AudioRecordingCallback, Take

### Community 8 - "Ui.kt"
Cohesion: 0.11
Nodes (13): ButtonKind, FILLED, OUTLINED, TEXT, TONAL, face(), iconButton(), label() (+5 more)

### Community 9 - "Dictation"
Cohesion: 0.29
Nodes (6): Builds, Dictation, How a dictation flows, Measured, Memory and disk, Where things are

### Community 12 - "mac.yml"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 15 - "MainActivity"
Cohesion: 0.14
Nodes (4): Engine, Result, MainActivity, Listener

### Community 16 - "steps"
Cohesion: 0.10
Nodes (22): DictationFormatter, Command, Config, Kind, dash, join, mark, newline (+14 more)

### Community 18 - "LLM"
Cohesion: 0.05
Nodes (26): LLM, API, .hasModel, LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing (+18 more)

### Community 19 - "Test"
Cohesion: 0.08
Nodes (12): CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL, EMPTY, HistoryTools (+4 more)

### Community 20 - "Test"
Cohesion: 0.08
Nodes (10): Snippets, Entry, CommonWords, NameFixer, Piece, WordLearner, Suggestion, NameFixerTest (+2 more)

### Community 22 - ".run"
Cohesion: 0.19
Nodes (6): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens

### Community 23 - "steps"
Cohesion: 0.20
Nodes (12): steps, GH_REPO, GH_TOKEN, steps, continue-on-error, env, id, if (+4 more)

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.10
Nodes (13): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .modelSizeText, .modelURL, .progress, State (+5 more)

### Community 27 - "gen_data.py"
Cohesion: 0.11
Nodes (4): AppDelegate, LoginItem, .isOn, MicWatcher

### Community 29 - "SettingsScreen"
Cohesion: 0.19
Nodes (3): Page, SettingsScreen, TestActions

### Community 30 - "Recorder"
Cohesion: 0.12
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 32 - "train.py"
Cohesion: 0.15
Nodes (8): RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING, Spring

### Community 33 - "SetupCard"
Cohesion: 0.22
Nodes (7): SetupCard, .allSet, .doneCount, .downloadFraction, .modelDetail, StepRow, .body

### Community 34 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 35 - "HotkeyChoice"
Cohesion: 0.06
Nodes (28): Page, dictate, history, .icon, .id, settings, snippets, words (+20 more)

### Community 36 - "DictationText"
Cohesion: 0.16
Nodes (9): AVFoundation, CoreAudio, DictationText, MainView, .body, SnippetsTab, WordsTab, SwiftUI (+1 more)

### Community 37 - "Equatable"
Cohesion: 0.35
Nodes (3): Snippets, Entry, SnippetsTests

### Community 38 - ".entries"
Cohesion: 0.08
Nodes (7): VoiceEdit, DictationFormatterTests, Case, ParseError, VoiceEditTests, FormatterNamesTests, WordLearnerTests

### Community 39 - "PageHeader"
Cohesion: 0.33
Nodes (7): PageHeader, .body, Panel, Token, .body, .body, .body

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 41 - "Phase"
Cohesion: 0.22
Nodes (7): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, bundle.sh script

### Community 42 - "publish-text-model.yml"
Cohesion: 0.20
Nodes (8): env, TAG, TRAIN_RUN, name, permissions, actions, contents, eval_gguf.sh script

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 45 - "SettingsTab"
Cohesion: 0.29
Nodes (4): LevelBar, .body, SettingsTab, .textModelStatus

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (41): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+33 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 49 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 50 - "DictateTab"
Cohesion: 0.19
Nodes (6): DictateTab, .askBox, .notesShown, .recording, .wordCount, Tip

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "View"
Cohesion: 0.12
Nodes (16): .body, .keySymbol, .body, StatsRow, .body, KeyCap, .body, PillView (+8 more)

### Community 53 - "AppKit"
Cohesion: 0.22
Nodes (4): AppKit, ApplicationServices, Combine, ServiceManagement

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 57 - "test_helper.py"
Cohesion: 0.47
Nodes (3): ask(), prompt(), read_line()

### Community 60 - "Mic"
Cohesion: 0.20
Nodes (3): AudioToolbox, Mic, Mics

### Community 62 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 68 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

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

### Community 75 - "TextTask"
Cohesion: 0.15
Nodes (11): TextTask, CASUAL, CLEANUP, FORMAL, FRIENDLY, INSTRUCT, KEYPOINTS, LONG (+3 more)

### Community 77 - "publish"
Cohesion: 0.50
Nodes (4): jobs, publish, runs-on, timeout-minutes

### Community 79 - "extra_run"
Cohesion: 0.50
Nodes (4): default, description, required, extra_run

### Community 80 - "PillPanel"
Cohesion: 0.28
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

### Community 82 - "like_eval.py"
Cohesion: 0.22
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 84 - "with"
Cohesion: 0.06
Nodes (42): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+34 more)

### Community 85 - "inputs"
Cohesion: 0.20
Nodes (10): default, description, required, extra_run2, teacher_run, workflow_dispatch, default, description (+2 more)

### Community 86 - "HistoryEntry"
Cohesion: 0.06
Nodes (17): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+9 more)

### Community 87 - "rewrite-train.yml"
Cohesion: 0.14
Nodes (13): concurrency, cancel-in-progress, group, env, TEACHER, name, on, push (+5 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 90 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 92 - "rewrite_eval.py"
Cohesion: 0.18
Nodes (8): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request()

### Community 93 - "resume_run"
Cohesion: 0.50
Nodes (4): resume_run, default, description, required

### Community 94 - "with"
Cohesion: 0.25
Nodes (8): with, distribution, gradle-version, if-no-files-found, java-version, key, name, path

### Community 95 - "build.yml"
Cohesion: 0.29
Nodes (5): concurrency, cancel-in-progress, group, name, build-android.sh script

### Community 96 - "jobs"
Cohesion: 0.29
Nodes (7): runs-on, timeout-minutes, jobs, build, text-helper, runs-on, timeout-minutes

### Community 97 - ".body"
Cohesion: 0.16
Nodes (4): Permissions, .micStatus, .body, .body

### Community 98 - ".render"
Cohesion: 0.31
Nodes (5): History, Entry, HistoryActivity, dp(), rounded()

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "os"
Cohesion: 0.16
Nodes (4): rows(), area(), main(), note_names()

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 102 - "LevelMeter"
Cohesion: 0.20
Nodes (3): divider(), FlowRow, LevelMeter

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 106 - "EngineError"
Cohesion: 0.29
Nodes (7): EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 110 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 112 - "PillModel"
Cohesion: 0.20
Nodes (6): PillModel, Phase, hidden, listening, message, working

### Community 120 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

## Knowledge Gaps
- **187 isolated node(s):** `.notesShown`, `.recording`, `.wordCount`, `.entry`, `.cleanMode` (+182 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 658 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **40 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `AppSettings`, `.liveTick`, `Hotkey`, `.deliver`, `PillPanel`, `PillModel`, `DictateTab`, `AppKit`, `.run`, `Phase`, `ModelStore`, `gen_data.py`, `Recorder`?**
  _High betweenness centrality (0.133) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `DictationScreen` (e.g. with `FlowRow` and `oval()`) actually correct?**
  _`DictationScreen` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.notesShown`, `.recording`, `.wordCount` to the rest of the system?**
  _187 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.fix` be split into smaller, more focused modules?**
  _Cohesion score 0.11596638655462185 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity` to `DictationScreen`, `.render`, `Mics`, `Recorder.kt`, `MainActivity.kt`, `Hotkey`, `.onCreate`, `TextModel`?**
  _High betweenness centrality (0.107) - this node is a cross-community bridge._
- **Are the 6 inferred relationships involving `Dictator` (e.g. with `Notes for Copilot` and `AppDelegate`) actually correct?**
  _`Dictator` has 6 INFERRED edges - model-reasoned connections that need verification._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.1 - nodes in this community are weakly interconnected._