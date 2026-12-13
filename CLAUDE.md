## graphify

graphify-out/ holds a map of this repo's code built by Graphify (`pip install graphifyy==0.9.129`) from the source alone, with no AI calls.

- Use it to get oriented: `graphify-out/GRAPH_REPORT.md` for the big picture, `graphify query "<question>"`, `graphify explain "<name>"` or `graphify callers <name>` for focused lookups.
- It's a guide, not the truth. Some links are marked INFERRED, and the map can lag the code. Confirm anything you rely on in the source itself.
- After changing code, run `graphify update .` and commit the updated `graphify-out/` with the change. The report names the commit it was built from, so you can tell when it's stale.
- On main, the "Refresh the code map" workflow rebuilds the map after every push and commits it, so main's map is always current. On a branch, run `graphify update .` yourself.
- Which tool when (Zach's rule): use grep for exact things (a string, a name, an error message) and Graphify for where things live and how they're structured (which file owns a feature, what calls what, how the parts connect).
- Look things up in the map before opening whole files: it's cheaper and faster than reading code to find where something lives.
- If graph.json conflicts in a merge, take either side and run `graphify update .`.
- The repo root is an Obsidian vault (.obsidian/ settings show code files and hide build output). code-map/ holds notes made from the map by `python3 tools/obsidian/make_vault.py`: one per source file, linking to the real file and to the files it calls and uses. Run it after `graphify update .` on a branch; on main the workflow does it. Don't hand-edit code-map/ or .obsidian/.

## UI

Any change to how the phone or Mac app looks or animates follows the house UI checklist in [docs/ui-checklist.md](docs/ui-checklist.md). Read it before UI work.
