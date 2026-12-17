"""Markdown table of the judged rewrite scores for the run summary."""
import glob, json
rows = [json.load(open(p)) for p in sorted(glob.glob("rewrites-out-*.json"))]
rows = [r for r in rows if "summary" in r]
if rows:
    tasks = list(dict.fromkeys(t for r in rows for t in r["summary"]["by_task"]))
    cols = ["score"] + tasks + ["facts_added", "facts_lost", "wrong_shape", "judge_mean", "median_ms"]
    print("\n### Rewrites\n")
    print("| model | " + " | ".join(cols) + " |")
    print("|---" * (len(cols) + 1) + "|")
    for r in rows:
        s = r["summary"]
        print(f"| {s['label']} | " + " | ".join(str(s.get(c, s['by_task'].get(c, ''))) for c in cols) + " |")
