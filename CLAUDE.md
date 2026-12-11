## graphify

graphify-out/ holds a map of this repo's code built by Graphify (`pip install graphifyy==0.9.129`) from the source alone, with no AI calls.

- Use it to get oriented: `graphify-out/GRAPH_REPORT.md` for the big picture, `graphify query "<question>"`, `graphify explain "<name>"` or `graphify callers <name>` for focused lookups.
- It's a guide, not the truth. Some links are marked INFERRED, and the map can lag the code. Confirm anything you rely on in the source itself.
- After changing code, run `graphify update .` and commit the updated `graphify-out/` with the change. The report names the commit it was built from, so you can tell when it's stale.
