# Graph Report - dictation-app  (2026-12-11)

## Corpus Check
- 14 files · ~5,223 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 5 file(s) not represented in the graph (top: (none) 2, .keystore 1, .xml 1)

## Summary
- 181 nodes · 314 edges · 15 communities (6 shown, 9 thin omitted)
- Extraction: 98% EXTRACTED · 2% INFERRED · 0% AMBIGUOUS · INFERRED: 6 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `156b1db2`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- MainActivity.kt
- .format
- Engine
- DictationFormatter
- build.yml
- steps
- History
- Kind
- Dictation
- CLAUDE.md
- copilot-instructions.md

## God Nodes (most connected - your core abstractions)
1. `MainActivity` - 27 edges
2. `DictationFormatter` - 27 edges
3. `DictationFormatterTest` - 16 edges
4. `Piece` - 11 edges
5. `Engine` - 9 edges
6. `steps` - 8 edges
7. `Token` - 8 edges
8. `with` - 7 edges
9. `History` - 7 edges
10. `TextWatcher` - 7 edges

## Surprising Connections (you probably didn't know these)
- `MainActivity` --calls--> `Recorder`  [INFERRED]
  app/src/main/java/app/dictation/MainActivity.kt → app/src/main/java/app/dictation/Recorder.kt
- `DictationFormatterTest` --calls--> `DictationFormatter`  [INFERRED]
  textcore/src/test/kotlin/app/dictation/text/DictationFormatterTest.kt → textcore/src/main/kotlin/app/dictation/text/DictationFormatter.kt
- `MainActivity` --references--> `Engine`  [EXTRACTED]
  app/src/main/java/app/dictation/MainActivity.kt → app/src/main/java/app/dictation/Engine.kt
- `MainActivity` --references--> `History`  [EXTRACTED]
  app/src/main/java/app/dictation/MainActivity.kt → app/src/main/java/app/dictation/History.kt

## Import Cycles
- None detected.

## Communities (15 total, 9 thin omitted)

### Community 2 - "Engine"
Cohesion: 0.13
Nodes (3): Engine, Result, Recorder

### Community 3 - "DictationFormatter"
Cohesion: 0.28
Nodes (9): DictationFormatter, Break, Command, Config, Mark, Open, Piece, Token (+1 more)

### Community 4 - "build.yml"
Cohesion: 0.11
Nodes (18): runs-on, timeout-minutes, concurrency, cancel-in-progress, group, env, CRISPASR_SHA, ENGINE_FLAGS (+10 more)

### Community 5 - "steps"
Cohesion: 0.13
Nodes (15): steps, GH_TOKEN, env, id, if, name, run, uses (+7 more)

### Community 8 - "Kind"
Cohesion: 0.33
Nodes (6): Kind, MARK, NEWLINE, OPEN, PARAGRAPH, SCRATCH

### Community 9 - "Dictation"
Cohesion: 0.50
Nodes (3): Dictation, Getting the app, Measured

## Knowledge Gaps
- **5 isolated node(s):** `NEWLINE`, `PARAGRAPH`, `MARK`, `OPEN`, `SCRATCH`
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 77 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **9 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `DictationFormatter` connect `DictationFormatter` to `MainActivity.kt`, `.format`, `Engine`, `Kind`?**
  _High betweenness centrality (0.245) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `DictationFormatter` (e.g. with `DictationFormatterTest` and `.commandsOff()`) actually correct?**
  _`DictationFormatter` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `NEWLINE`, `PARAGRAPH`, `MARK` to the rest of the system?**
  _5 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `MainActivity.kt` be split into smaller, more focused modules?**
  _Cohesion score 0.07665505226480836 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity.kt` to `Engine`, `History`?**
  _High betweenness centrality (0.159) - this node is a cross-community bridge._
- **Should `Engine` be split into smaller, more focused modules?**
  _Cohesion score 0.13157894736842105 - nodes in this community are weakly interconnected._
- **Why does `DictationFormatterTest` connect `.format` to `DictationFormatter`?**
  _High betweenness centrality (0.046) - this node is a cross-community bridge._