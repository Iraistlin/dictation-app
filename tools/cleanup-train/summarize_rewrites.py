"""Markdown table of the judged rewrite scores for the run summary."""

import glob
import json

files = [json.load(open(p)) for p in sorted(glob.glob("rewrites-out-*.json"))]


def table(key, title):
    rows = [r[key] for r in files if key in r]
    if not rows:
        return
    tasks = list(rows[0]["by_task"])
    cols = ["score"] + tasks + ["facts_added", "facts_lost", "wrong_shape", "judge_mean", "median_ms"]
    print(f"\n### {title}\n")
    print("| model | " + " | ".join(cols) + " |")
    print("|---" * (len(cols) + 1) + "|")
    for s in rows:
        print(f"| {s['label']} | " + " | ".join(str(s.get(c, s["by_task"].get(c, ""))) for c in cols) + " |")


table("summary", "Rewrites")
table("summary_judge2", "Rewrites, second opinion (judge from another model family)")
