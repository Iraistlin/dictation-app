# Graph Report - dictation-app  (2026-12-11)

## Corpus Check
- 14 files · ~5,327 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 5 file(s) not represented in the graph (top: (none) 2, .keystore 1, .xml 1)

## Summary
- 189 nodes · 332 edges · 14 communities (6 shown, 8 thin omitted)
- Extraction: 97% EXTRACTED · 3% INFERRED · 0% AMBIGUOUS · INFERRED: 11 edges (avg confidence: 0.9)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `fc655c15`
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

## God Nodes (most connected - your core abstractions)
1. `MainActivity` - 28 edges
2. `DictationFormatter` - 28 edges
3. `DictationFormatterTest` - 16 edges
4. `Piece` - 11 edges
5. `Engine` - 10 edges
6. `steps` - 8 edges
7. `with` - 8 edges
8. `Token` - 8 edges
9. `History` - 8 edges
10. `TextWatcher` - 7 edges

## Surprising Connections (you probably didn't know these)
- `Notes for Copilot` --references--> `MainActivity`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/MainActivity.kt
- `Notes for Copilot` --references--> `DictationFormatter`  [INFERRED]
  .github/copilot-instructions.md → textcore/src/main/kotlin/app/dictation/text/DictationFormatter.kt
- `Notes for Copilot` --references--> `History`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/History.kt
- `Notes for Copilot` --references--> `Engine`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/Engine.kt
- `Notes for Copilot` --references--> `Recorder`  [INFERRED]
  .github/copilot-instructions.md → app/src/main/java/app/dictation/Recorder.kt

## Import Cycles
- None detected.

## Communities (14 total, 8 thin omitted)

### Community 2 - "Engine"
Cohesion: 0.12
Nodes (4): Engine, Result, Recorder, Notes for Copilot

### Community 3 - "DictationFormatter"
Cohesion: 0.28
Nodes (9): DictationFormatter, Break, Command, Config, Mark, Open, Piece, Token (+1 more)

### Community 4 - "build.yml"
Cohesion: 0.09
Nodes (23): runs-on, timeout-minutes, concurrency, cancel-in-progress, group, env, CRISPASR_SHA, ENGINE_FLAGS (+15 more)

### Community 5 - "steps"
Cohesion: 0.13
Nodes (18): steps, GH_REPO, GH_TOKEN, steps, env, id, if, name (+10 more)

### Community 8 - "Kind"
Cohesion: 0.33
Nodes (6): Kind, MARK, NEWLINE, OPEN, PARAGRAPH, SCRATCH

### Community 9 - "Dictation"
Cohesion: 0.50
Nodes (3): Dictation, Getting the app, Measured

## Knowledge Gaps
- **5 isolated node(s):** `MARK`, `NEWLINE`, `OPEN`, `PARAGRAPH`, `SCRATCH`
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 77 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **8 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `DictationFormatter` connect `DictationFormatter` to `MainActivity.kt`, `.format`, `Engine`, `Kind`?**
  _High betweenness centrality (0.239) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `MainActivity` (e.g. with `Recorder` and `Notes for Copilot`) actually correct?**
  _`MainActivity` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `MARK`, `NEWLINE`, `OPEN` to the rest of the system?**
  _5 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `MainActivity.kt` be split into smaller, more focused modules?**
  _Cohesion score 0.07665505226480836 - nodes in this community are weakly interconnected._
- **Why does `MainActivity` connect `MainActivity.kt` to `Engine`, `History`?**
  _High betweenness centrality (0.133) - this node is a cross-community bridge._
- **Are the 4 inferred relationships involving `DictationFormatter` (e.g. with `Notes for Copilot` and `DictationFormatterTest`) actually correct?**
  _`DictationFormatter` has 4 INFERRED edges - model-reasoned connections that need verification._
- **Should `Engine` be split into smaller, more focused modules?**
  _Cohesion score 0.12121212121212122 - nodes in this community are weakly interconnected._