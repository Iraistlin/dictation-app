# Graph Report - dictation-app  (2026-12-13)

## Corpus Check
- 210 files · ~78,037 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 24 file(s) not represented in the graph (top: .xml 17, (none) 3, .keystore 1)

## Summary
- 2031 nodes · 3708 edges · 122 communities (94 shown, 28 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 180 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `1623e541`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .fix
- AppSettings
- DictationScreen
- Dictator
- steps
- SettingsScreen.kt
- Recorder.kt
- MainActivity.kt
- Ui.kt
- Dictation
- CLAUDE.md
- mac.yml
- Phone app.md
- steps
- Dictator
- LLM
- Task
- Test
- .run
- steps
- Engine
- TextModel.kt
- ModelStore
- gen_data.py
- .missingNumbers
- Shared rules.md
- Recorder
- Inserter
- train.py
- SetupCard
- dictllm.c
- HotkeyChoice
- Mac app.md
- MainView · swift.md
- .isRequest
- View
- graph.yml
- Phase
- publish-text-model.yml
- History · swift.md
- Type
- DictateTab
- rewrite-retry-eval.yml
- steps
- SettingsActivity
- tag
- CleanupGuard
- gen_data.py
- Pill.swift
- DictationText
- train.py
- ModelStore · swift.md
- Training.md
- json
- .write
- Package.swift
- Mic
- TextWatcher
- publish
- on
- cleanup_eval.py
- LLMError
- Snippets
- env
- build
- with
- Side by side: our app vs Wispr Flow vs Eloquent
- build-llm.sh script
- Hotkey
- TextTask
- Audio.swift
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
- Dictator · swift.md
- TextModel
- rewrite_eval.py
- resume_run
- with
- build.yml
- jobs
- SettingsTab
- SettingsScreen.kt
- publish
- os
- on
- Builds.md
- mac · yml.md
- env
- Docs.md
- facts · py.md
- env
- History
- API
- RecorderError
- ButtonKind
- PillModel
- build · yml.md
- DictationFormatter · swift.md
- RewriteCheck
- TextTasksTest
- EngineError
- rewrite_gguf · sh.md
- dictllm · c.md
- Phase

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
- `Notes for Copilot` --references--> `Dictator`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Dictator.swift
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `Notes for Copilot` --references--> `Inserter`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Inserter.swift
- `Notes for Copilot` --references--> `Hotkey`  [INFERRED]
  .github/copilot-instructions.md → mac/Sources/Dictation/Hotkey.swift
- `main()` --calls--> `dictllm_close()`  [INFERRED]
  llm-cli/dictllm_cli.c → mac/llm/dictllm.c

## Import Cycles
- None detected.

## Communities (122 total, 28 thin omitted)

### Community 0 - ".fix"
Cohesion: 0.07
Nodes (13): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, DictationFormatterTests (+5 more)

### Community 1 - "AppSettings"
Cohesion: 0.13
Nodes (14): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .playSounds, .restoreClipboard, .setupDone (+6 more)

### Community 2 - "DictationScreen"
Cohesion: 0.05
Nodes (10): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN, MainActivity (+2 more)

### Community 3 - "Dictator"
Cohesion: 0.09
Nodes (23): DictationFormatter, Break, Command, Config, Dash, Join, Kind, DASH (+15 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "SettingsScreen.kt"
Cohesion: 0.12
Nodes (3): Page, SettingsScreen, TestActions

### Community 6 - "Recorder.kt"
Cohesion: 0.08
Nodes (11): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, Recorder (+3 more)

### Community 8 - "Ui.kt"
Cohesion: 0.10
Nodes (11): divider(), face(), FlowRow, iconButton(), label(), LevelMeter, oval(), Palette (+3 more)

### Community 9 - "Dictation"
Cohesion: 0.29
Nodes (6): Builds, Dictation, How a dictation flows, Measured, Memory and disk, Where things are

### Community 12 - "mac.yml"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 15 - "Phone app.md"
Cohesion: 0.05
Nodes (38): build·gradle · kts (app), Connects to, DictationScreen · kt, Connects to, Download · kt, Connects to, Engine · kt, Connects to (+30 more)

### Community 16 - "steps"
Cohesion: 0.08
Nodes (25): DictationFormatter, Command, Config, Kind, dash, join, mark, newline (+17 more)

### Community 18 - "LLM"
Cohesion: 0.14
Nodes (4): LLM, API, .hasModel, .modelURL

### Community 19 - "Task"
Cohesion: 0.14
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 20 - "Test"
Cohesion: 0.05
Nodes (13): HistoryTools, Item, Stats, CommonWords, NameFixer, Piece, WordLearner, Suggestion (+5 more)

### Community 22 - ".run"
Cohesion: 0.09
Nodes (11): .keySymbol, PillView, .body, .separator, VisualEffect, ActiveWindow, .canBecomeKey, .canBecomeMain (+3 more)

### Community 23 - "steps"
Cohesion: 0.20
Nodes (12): steps, GH_REPO, GH_TOKEN, steps, continue-on-error, env, id, if (+4 more)

### Community 25 - "TextModel.kt"
Cohesion: 0.13
Nodes (3): Download, Engine, Result

### Community 26 - "ModelStore"
Cohesion: 0.10
Nodes (13): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .modelSizeText, .modelURL, .progress, State (+5 more)

### Community 29 - "Shared rules.md"
Cohesion: 0.08
Nodes (18): build·gradle · kts (textcore), Connects to, DictationFormatter · kt, Connects to, DictationFormatterTest · kt, dictations · md, Connects to, LiveText · swift (+10 more)

### Community 30 - "Recorder"
Cohesion: 0.12
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "Inserter"
Cohesion: 0.16
Nodes (7): ApplicationServices, Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 32 - "train.py"
Cohesion: 0.15
Nodes (8): RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING, Spring

### Community 33 - "SetupCard"
Cohesion: 0.22
Nodes (7): SetupCard, .allSet, .doneCount, .downloadFraction, .modelDetail, StepRow, .body

### Community 34 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 35 - "HotkeyChoice"
Cohesion: 0.06
Nodes (28): Page, dictate, history, .icon, .id, settings, snippets, words (+20 more)

### Community 36 - "Mac app.md"
Cohesion: 0.10
Nodes (17): Components · swift, Connects to, Connects to, DictateTab · swift, Connects to, HistoryTab · swift, Connects to, Inserter · swift (+9 more)

### Community 37 - "MainView · swift.md"
Cohesion: 0.13
Nodes (16): AppDelegate · swift, Connects to, Audio · swift, Connects to, Connects to, MainView · swift, Connects to, Settings · swift (+8 more)

### Community 39 - "View"
Cohesion: 0.14
Nodes (16): PageHeader, .body, Panel, Token, .body, StatsRow, .body, .body (+8 more)

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 41 - "Phase"
Cohesion: 0.22
Nodes (7): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, bundle.sh script

### Community 42 - "publish-text-model.yml"
Cohesion: 0.20
Nodes (8): env, TAG, TRAIN_RUN, name, permissions, actions, contents, eval_gguf.sh script

### Community 43 - "History · swift.md"
Cohesion: 0.11
Nodes (16): Connects to, History · swift, CleanupGuardTests · swift, Connects to, Connects to, DictationFormatterTests · swift, Connects to, HistoryStats · swift (+8 more)

### Community 44 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 45 - "DictateTab"
Cohesion: 0.18
Nodes (6): DictateTab, .askBox, .notesShown, .recording, .wordCount, Tip

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.05
Nodes (40): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, judge (+32 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 49 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 50 - "CleanupGuard"
Cohesion: 0.20
Nodes (7): CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL, EMPTY

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "Pill.swift"
Cohesion: 0.21
Nodes (11): .body, .body, KeyCap, .body, .content, PulsingDot, .body, ThinkingDots (+3 more)

### Community 53 - "DictationText"
Cohesion: 0.17
Nodes (7): AppKit, AVFoundation, Combine, DictationText, ServiceManagement, SwiftUI, XCTest

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "ModelStore · swift.md"
Cohesion: 0.12
Nodes (14): Connects to, Engine · swift, Connects to, LLM · swift, Connects to, LLMCheck · swift, Connects to, ModelStore · swift (+6 more)

### Community 56 - "Training.md"
Cohesion: 0.11
Nodes (9): cleanup_eval · py, gen_data · py, like_eval · py, merge · py, mix · py, summarize · py, summarize_rewrites · py, train · py (+1 more)

### Community 57 - "json"
Cohesion: 0.15
Nodes (3): ask(), prompt(), read_line()

### Community 62 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 67 - "LLMError"
Cohesion: 0.33
Nodes (6): LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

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

### Community 74 - "Hotkey"
Cohesion: 0.14
Nodes (3): Notes for Copilot, MicWatcher, Hotkey

### Community 75 - "TextTask"
Cohesion: 0.16
Nodes (11): TextTask, CASUAL, CLEANUP, FORMAL, FRIENDLY, INSTRUCT, KEYPOINTS, LONG (+3 more)

### Community 76 - "Audio.swift"
Cohesion: 0.33
Nodes (3): AudioToolbox, CoreAudio, Wav

### Community 77 - "publish"
Cohesion: 0.50
Nodes (4): jobs, publish, runs-on, timeout-minutes

### Community 79 - "extra_run"
Cohesion: 0.50
Nodes (4): default, description, required, extra_run

### Community 80 - "PillPanel"
Cohesion: 0.15
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

### Community 81 - "Foundation"
Cohesion: 0.11
Nodes (4): Foundation, LLMCheck, LiveText, LiveTextTests

### Community 82 - "like_eval.py"
Cohesion: 0.25
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 84 - "with"
Cohesion: 0.06
Nodes (42): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+34 more)

### Community 85 - "inputs"
Cohesion: 0.14
Nodes (14): default, description, required, extra_run2, teacher_run, on, push, workflow_dispatch (+6 more)

### Community 86 - "HistoryEntry"
Cohesion: 0.06
Nodes (17): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+9 more)

### Community 87 - "rewrite-train.yml"
Cohesion: 0.17
Nodes (10): concurrency, cancel-in-progress, group, env, TEACHER, name, permissions, actions (+2 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 90 - "Dictator · swift.md"
Cohesion: 0.14
Nodes (10): Connects to, copilot-instructions · md, Connects to, Dictator · swift, Connects to, Hotkey · swift, Connects to, Snippets · swift (+2 more)

### Community 92 - "rewrite_eval.py"
Cohesion: 0.26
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

### Community 97 - "SettingsTab"
Cohesion: 0.09
Nodes (10): LoginItem, .isOn, Permissions, .micStatus, LevelBar, .body, SettingsTab, .body (+2 more)

### Community 98 - "SettingsScreen.kt"
Cohesion: 0.16
Nodes (3): HistoryActivity, dp(), rounded()

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "os"
Cohesion: 0.22
Nodes (4): rows(), area(), main(), note_names()

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 102 - "Builds.md"
Cohesion: 0.17
Nodes (8): Builds, graph · yml, Connects to, publish-text-model · yml, Connects to, rewrite-train · yml, Connects to, eval_gguf · sh

### Community 103 - "mac · yml.md"
Cohesion: 0.17
Nodes (8): Connects to, mac · yml, build-engine · sh, Connects to, build-llm · sh, Connects to, bundle · sh, Connects to

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - "Docs.md"
Cohesion: 0.17
Nodes (6): build·gradle · kts (root), CLAUDE · md, Docs, mac-reuse · md, README · md (root), settings·gradle · kts

### Community 106 - "facts · py.md"
Cohesion: 0.18
Nodes (8): Connects to, facts · py, Connects to, gen_rewrites · py, Connects to, rewrite_eval · py, Connects to, spoken · py

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 110 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 111 - "ButtonKind"
Cohesion: 0.40
Nodes (5): ButtonKind, FILLED, OUTLINED, TEXT, TONAL

### Community 112 - "PillModel"
Cohesion: 0.20
Nodes (6): PillModel, Phase, hidden, listening, message, working

### Community 113 - "build · yml.md"
Cohesion: 0.22
Nodes (6): build · yml, Connects to, build-android · sh, Connects to, Connects to, test_helper · py

### Community 114 - "DictationFormatter · swift.md"
Cohesion: 0.25
Nodes (6): Connects to, DictationFormatter · swift, Connects to, YourWords · swift, Connects to, YourWordsTests · swift

### Community 117 - "EngineError"
Cohesion: 0.29
Nodes (7): EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed

### Community 118 - "rewrite_gguf · sh.md"
Cohesion: 0.33
Nodes (4): Connects to, rewrite-retry-eval · yml, Connects to, rewrite_gguf · sh

### Community 119 - "dictllm · c.md"
Cohesion: 0.33
Nodes (4): Connects to, dictllm · c, Connects to, dictllm_cli · c

### Community 120 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

## Knowledge Gaps
- **187 isolated node(s):** `.entry`, `.cleanMode`, `.hotkey`, `.liveText`, `.micUID` (+182 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 729 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **28 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Dictator` connect `Dictator` to `View`, `Hotkey`, `DictateTab`, `PillPanel`, `PillModel`, `DictationText`, `.run`, `Engine`, `ModelStore`, `gen_data.py`, `Phase`, `Recorder`?**
  _High betweenness centrality (0.109) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `DictationScreen` (e.g. with `FlowRow` and `oval()`) actually correct?**
  _`DictationScreen` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.entry`, `.cleanMode`, `.hotkey` to the rest of the system?**
  _187 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.fix` be split into smaller, more focused modules?**
  _Cohesion score 0.06594071385359952 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `DictationScreen` to `Hotkey`, `TextModel`, `MainActivity.kt`?**
  _High betweenness centrality (0.089) - this node is a cross-community bridge._
- **Are the 6 inferred relationships involving `Dictator` (e.g. with `Notes for Copilot` and `AppDelegate`) actually correct?**
  _`Dictator` has 6 INFERRED edges - model-reasoned connections that need verification._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.13333333333333333 - nodes in this community are weakly interconnected._