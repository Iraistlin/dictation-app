"""Turns result-*.json files into a markdown table for the run summary."""

import glob
import json
import sys

rows = [json.load(open(p)) for p in sorted(glob.glob(sys.argv[1] if len(sys.argv) > 1 else "result-*.json"))]
cols = [
    "score",
    "by_kind",
    "keep_changed",
    "content_lost",
    "guard",
    "median_ms",
    "file_mb",
    "peak_footprint_mb",
    "load_s",
]
out = ["| model | " + " | ".join(cols) + " |", "|---" * (len(cols) + 1) + "|"]
for r in rows:
    s = r["summary"]
    out.append(f"| {s['label']} | " + " | ".join(str(s.get(c, "")).replace("|", "/") for c in cols) + " |")
for r in rows:
    bad = [x for x in r["rows"] if not x["ok"] and x["kind"] != "unsure"]
    out += ["", f"**{r['summary']['label']}** misses ({len(bad)}):", ""]
    out += [
        f"- [{x['area']}/{x['kind']}] `{x['in']}` gave `{x['out']}`"
        + (f" (guard: {x['guard']}, model said `{x['raw']}`)" if x["guard"] else "")
        for x in bad
    ]
print("\n".join(out))
