# Graph Report - dictation-app  (2026-12-13)

## Corpus Check
- 86 files · ~67,275 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 23 file(s) not represented in the graph (top: .xml 17, (none) 3, .keystore 1)
- WARNING: 23 of 115 files seen (20%) have no supported extractor and are missing from this graph entirely. It may look complete while representing only part of the codebase.

## Summary
- 1584 nodes · 2929 edges · 112 communities (67 shown, 45 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 173 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `fc893419`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Mic
- AppSettings
- DictationScreen
- DictationFormatter
- steps
- SettingsScreen.kt
- Mics
- Ui.kt
- Dictation
- MainView.swift
- What the Mac version can reuse
- ScreenshotTest.kt
- DictationFormatter
- Dictator
- Mics
- Mics
- Recorder
- FlowLayout
- steps
- Engine
- Palette
- ModelStore
- AppDelegate
- View
- API
- Recorder
- Inserter
- RecordButton
- HistoryActivity.kt
- .runMic
- HotkeyChoice
- MainView.swift
- Audio.swift
- AppKit
- RecorderError
- MainView.swift
- Hotkey
- Engine
- Type
- PageHeader
- Permissions
- steps
- Permissions
- View
- .flashCopied
- SidebarFooter
- EngineError
- Recorder.kt
- VisualEffect
- Tone
- ButtonKind
- DictateTab
- Dictation for Mac
- Package.swift
- House UI checklist
- .onCreate
- History
- on
- cleanup_eval.py
- .record
- DictationFormatterTests
- env
- build
- with
- Side by side: our app vs Wispr Flow vs Eloquent
- build-llm.sh script
- .missingNumbers
- .entries
- DictationText
- .tail
- Foundation
- Mic
- .runMic
- like_eval.py
- SettingsActivity
- with
- inputs
- HistoryEntry
- rewrite-train.yml
- gen_rewrites.py
- re
- Snippets
- RecorderError
- rewrite_eval.py
- PillPanel
- AppKit
- publish-text-model.yml
- Audio.swift
- How Zach actually dictates
- tag
- DS
- Bool
- State
- ButtonKind
- Listener
- VisualEffect
- publish
- extra_run
- resume_run
- Outcome

## God Nodes (most connected - your core abstractions)
1. `DictationScreen` - 38 edges
2. `ModelStore` - 35 edges
3. `Dictator` - 34 edges
4. `MainActivity` - 33 edges
5. `AppSettings` - 32 edges
6. `Recorder` - 27 edges
7. `LLM` - 26 edges
8. `DictationFormatter` - 26 edges
9. `DictationFormatter` - 25 edges
10. `DictateTab` - 22 edges

## Surprising Connections (you probably didn't know these)
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `House UI checklist` --references--> `Palette`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `Type`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `pill()`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt
- `House UI checklist` --references--> `iconButton()`  [INFERRED]
  docs/ui-checklist.md → app/src/main/java/app/dictation/Ui.kt

## Import Cycles
- None detected.

## Communities (112 total, 45 thin omitted)

### Community 0 - "Mic"
Cohesion: 0.12
Nodes (8): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry, NameFixerTests

### Community 1 - "AppSettings"
Cohesion: 0.12
Nodes (16): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .playSounds, .restoreClipboard, .setupDone (+8 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.10
Nodes (18): DictationFormatter, Break, Command, Config, Kind, MARK, NEWLINE, OPEN (+10 more)

### Community 4 - "steps"
Cohesion: 0.05
Nodes (44): runs-on, steps, timeout-minutes, concurrency, cancel-in-progress, group, env, CRISPASR_SHA (+36 more)

### Community 6 - "Mics"
Cohesion: 0.28
Nodes (7): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic

### Community 8 - "Ui.kt"
Cohesion: 0.11
Nodes (10): dp(), face(), iconButton(), label(), oval(), pill(), pressGrow(), rounded() (+2 more)

### Community 9 - "Dictation"
Cohesion: 0.29
Nodes (6): Builds, Dictation, How a dictation flows, Measured, Memory and disk, Where things are

### Community 11 - "MainView.swift"
Cohesion: 0.12
Nodes (16): HistoryTab, .groups, .body, PageHeader, .body, Panel, SidebarFooter, .body (+8 more)

### Community 12 - "What the Mac version can reuse"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 16 - "DictationFormatter"
Cohesion: 0.12
Nodes (17): DictationFormatter, Command, Config, Kind, mark, newline, open, paragraph (+9 more)

### Community 17 - "Dictator"
Cohesion: 0.18
Nodes (5): Dictator, Phase, idle, recording, working

### Community 18 - "Mics"
Cohesion: 0.07
Nodes (24): LLM, API, .hasModel, LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing (+16 more)

### Community 19 - "Mics"
Cohesion: 0.24
Nodes (6): CleanupGuard, Rejection, changedWords, cutTooMuch, droppedLineBreak, empty

### Community 20 - "Recorder"
Cohesion: 0.08
Nodes (10): Snippets, Entry, CommonWords, NameFixer, Piece, WordLearner, Suggestion, NameFixerTest (+2 more)

### Community 22 - "FlowLayout"
Cohesion: 0.19
Nodes (3): FlowLayout, Row, HoverGrow

### Community 23 - "steps"
Cohesion: 0.20
Nodes (12): steps, GH_REPO, GH_TOKEN, steps, continue-on-error, env, id, if (+4 more)

### Community 25 - "Palette"
Cohesion: 0.20
Nodes (3): divider(), LevelMeter, Palette

### Community 26 - "ModelStore"
Cohesion: 0.12
Nodes (8): .lastRecordingURL, ModelStore, .fileSize, .hasModel, .modelSizeText, .modelURL, .progress, .supportDir

### Community 28 - "View"
Cohesion: 0.22
Nodes (6): .keySymbol, Phase, hidden, listening, message, working

### Community 30 - "Recorder"
Cohesion: 0.13
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 32 - "RecordButton"
Cohesion: 0.16
Nodes (8): RecordButton, Mode, DISABLED, IDLE, LISTENING, STARTING, WORKING, Spring

### Community 35 - "HotkeyChoice"
Cohesion: 0.09
Nodes (18): Page, dictate, history, .icon, .id, settings, snippets, words (+10 more)

### Community 37 - "MainView.swift"
Cohesion: 0.11
Nodes (14): TimeLeft, LevelBar, .body, SettingsTab, .body, .textModelStatus, SetupCard, .allSet (+6 more)

### Community 41 - "MainView.swift"
Cohesion: 0.22
Nodes (7): concurrency, cancel-in-progress, group, name, collect(), build-engine.sh script, bundle.sh script

### Community 43 - "Engine"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 44 - "Type"
Cohesion: 0.20
Nodes (10): Type, BODY, BODY_SMALL, CAPTION, DISPLAY, HEADLINE, LABEL, TITLE (+2 more)

### Community 45 - "PageHeader"
Cohesion: 0.16
Nodes (9): .body, PillModel, PillView, .content, PulsingDot, .body, ThinkingDots, .body (+1 more)

### Community 47 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 49 - "View"
Cohesion: 0.18
Nodes (8): AdaptiveLabelStyle, View, StatsRow, .body, Tip, .body, KeyCap, .body

### Community 50 - ".flashCopied"
Cohesion: 0.23
Nodes (6): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount

### Community 51 - "SidebarFooter"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "EngineError"
Cohesion: 0.29
Nodes (7): EngineError, .errorDescription, libraryMissing, modelMissing, openFailed, symbolMissing, transcribeFailed

### Community 54 - "VisualEffect"
Cohesion: 0.14
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "Tone"
Cohesion: 0.40
Nodes (5): Tone, GOOD, LIVE, NORMAL, WARN

### Community 60 - "House UI checklist"
Cohesion: 0.20
Nodes (9): FlowRow, hangQuote(), Before you ship a UI change, House UI checklist, How UI work is done, More rules (from the design videos Zach watched), The rules, HangingQuote (+1 more)

### Community 62 - "History"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 65 - "on"
Cohesion: 0.29
Nodes (7): on, pull_request, push, workflow_dispatch, paths, branches, paths

### Community 66 - "cleanup_eval.py"
Cohesion: 0.18
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 67 - ".record"
Cohesion: 0.24
Nodes (3): Recorder, Listener, Take

### Community 68 - "DictationFormatterTests"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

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

### Community 79 - "Foundation"
Cohesion: 0.17
Nodes (3): Foundation, LLMCheck, LiveText

### Community 82 - "like_eval.py"
Cohesion: 0.27
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 84 - "with"
Cohesion: 0.06
Nodes (42): name, runs-on, steps, strategy, timeout-minutes, RESUME, jobs, baselines (+34 more)

### Community 85 - "inputs"
Cohesion: 0.14
Nodes (14): default, description, required, extra_run2, teacher_run, on, push, workflow_dispatch (+6 more)

### Community 86 - "HistoryEntry"
Cohesion: 0.05
Nodes (22): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+14 more)

### Community 87 - "rewrite-train.yml"
Cohesion: 0.17
Nodes (10): concurrency, cancel-in-progress, group, env, TEACHER, name, permissions, actions (+2 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "re"
Cohesion: 0.30
Nodes (5): check(), names(), numbers(), shape(), spelled()

### Community 90 - "Snippets"
Cohesion: 0.35
Nodes (3): Snippets, Entry, SnippetsTests

### Community 91 - "RecorderError"
Cohesion: 0.18
Nodes (5): RecorderError, .errorDescription, noMic, startFailed, timedOut

### Community 92 - "rewrite_eval.py"
Cohesion: 0.33
Nodes (5): ask(), cmd_judge(), cmd_run(), main(), read_dictations()

### Community 93 - "PillPanel"
Cohesion: 0.28
Nodes (3): PillPanel, .canBecomeKey, .canBecomeMain

### Community 94 - "AppKit"
Cohesion: 0.22
Nodes (5): AppKit, ApplicationServices, Combine, ServiceManagement, SwiftUI

### Community 95 - "publish-text-model.yml"
Cohesion: 0.20
Nodes (8): env, TAG, TRAIN_RUN, name, permissions, actions, contents, eval_gguf.sh script

### Community 96 - "Audio.swift"
Cohesion: 0.22
Nodes (5): AudioToolbox, AVFoundation, CoreAudio, MicWatcher, Wav

### Community 97 - "How Zach actually dictates"
Cohesion: 0.22
Nodes (6): graphify, UI, How a UI change gets made, How Zach actually dictates, Mac (MacBook M3, 8 GB), Phone (Galaxy S26 Ultra, often with Galaxy Buds)

### Community 98 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 101 - "State"
Cohesion: 0.33
Nodes (5): State, downloading, failed, missing, ready

### Community 102 - "ButtonKind"
Cohesion: 0.40
Nodes (5): ButtonKind, FILLED, OUTLINED, TEXT, TONAL

### Community 106 - "publish"
Cohesion: 0.50
Nodes (4): jobs, publish, runs-on, timeout-minutes

### Community 107 - "extra_run"
Cohesion: 0.50
Nodes (4): default, description, required, extra_run

### Community 108 - "resume_run"
Cohesion: 0.50
Nodes (4): resume_run, default, description, required

### Community 110 - "Outcome"
Cohesion: 0.50
Nodes (4): Outcome, copied, pasted, pastedAndCopied

## Knowledge Gaps
- **158 isolated node(s):** `NORMAL`, `LIVE`, `WARN`, `GOOD`, `DISPLAY` (+153 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 579 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **45 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `MainActivity` connect `ButtonKind` to `DictationScreen`, `MainActivity.kt`, `Hotkey`, `Permissions`, `.onCreate`?**
  _High betweenness centrality (0.193) - this node is a cross-community bridge._
- **Are the 4 inferred relationships involving `DictationScreen` (e.g. with `oval()` and `Palette`) actually correct?**
  _`DictationScreen` has 4 INFERRED edges - model-reasoned connections that need verification._
- **What connects `NORMAL`, `LIVE`, `WARN` to the rest of the system?**
  _158 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Mic` be split into smaller, more focused modules?**
  _Cohesion score 0.12121212121212122 - nodes in this community are weakly interconnected._
- **Why does `Dictator` connect `Dictator` to `.deliver`, `MainView.swift`, `PageHeader`, `Permissions`, `.flashCopied`, `HistoryEntry`, `Engine`, `ModelStore`, `AppDelegate`, `PillPanel`, `AppKit`?**
  _High betweenness centrality (0.191) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `Dictator` (e.g. with `Notes for Copilot` and `AppDelegate`) actually correct?**
  _`Dictator` has 5 INFERRED edges - model-reasoned connections that need verification._
- **Should `AppSettings` be split into smaller, more focused modules?**
  _Cohesion score 0.11764705882352941 - nodes in this community are weakly interconnected._