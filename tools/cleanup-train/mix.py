"""Puts the cleanup examples and the rewrite examples into one training set.

Usage: mix.py CLEANUP_DIR REWRITES.jsonl OUT_DIR [--valid-notes N] [--repeat R]
              [--boost TASK=N ...] [--tight-summaries F] [--long-min F] [--summary-names F]
Rewrites of the same dictation stay together on one side of the split, so the
validation loss is measured on dictations the model never trained on.
"""
import argparse, json, os, random
from collections import Counter

ap = argparse.ArgumentParser()
ap.add_argument("cleanup"); ap.add_argument("rewrites"); ap.add_argument("out")
ap.add_argument("--valid-notes", type=int, default=15)
ap.add_argument("--repeat", type=int, default=1, help="times each rewrite example appears in training")
ap.add_argument("--cap", type=float, default=2.0,
                help="keep at most this many times the median task's count per rewrite task, so easy tasks don't swamp the rest")
ap.add_argument("--boost", action="append", default=[], metavar="TASK=N",
                help="repeat this task's training rows N times; a boosted task is not capped")
ap.add_argument("--tight-summaries", type=float, default=0.0, metavar="F",
                help="drop summary examples longer than two sentences or F times the dictation's words "
                     "(at least 20), so the model learns summaries well inside the eval's limit")
ap.add_argument("--summary-names", type=float, default=0.0, metavar="F",
                help="drop summary examples that keep less than F of the note's names (facts.names)")
ap.add_argument("--long-min", type=float, default=0.0, metavar="F",
                help="drop \"long\" examples under F times the dictation's words, so the model learns to "
                     "really expand rather than copy (the eval wants at least 1.1 times)")
a = ap.parse_args()
boost = {t: int(n) for t, n in (b.split("=") for b in a.boost)}
rnd = random.Random(5)

def rows(p):
    return [json.loads(l) for l in open(p) if l.strip()]

ct, cv = rows(os.path.join(a.cleanup, "train.jsonl")), rows(os.path.join(a.cleanup, "valid.jsonl"))
for r in ct + cv:
    r.setdefault("task", "cleanup")
rw = rows(a.rewrites)
if a.tight_summaries:
    import re

    def tight(r):
        if r.get("kind", r["task"]) != "summary":
            return True
        out, sw = r["messages"][-1]["content"].strip(), len(r.get("note", "").split())
        plain = re.sub(r"\b(a\.m|p\.m|dr|mr|ms|mrs|st|jr|e\.g|i\.e|etc)\.", "x", out, flags=re.I)
        return len(re.findall(r"[.!?](\s|$)", plain)) <= 2 and len(out.split()) <= max(20, a.tight_summaries * sw)

    before = len(rw)
    rw = [r for r in rw if tight(r)]
    print("tight summaries: dropped", before - len(rw), "long summary examples")
if a.long_min:
    before = len(rw)
    rw = [r for r in rw if r.get("kind", r["task"]) != "long"
          or len(r["messages"][-1]["content"].split()) >= a.long_min * len(r.get("note", "").split())]
    print("long-min: dropped", before - len(rw), "long examples that barely expand")
if a.summary_names:
    import re
    import sys
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    import facts

    def keeps_names(r):
        if r.get("kind", r["task"]) != "summary":
            return True
        src = facts.names(r.get("note", ""))
        out = r["messages"][-1]["content"].lower()
        kept = [n for n in src if re.search(r"\b" + re.escape(n) + r"\b", out)]
        return not src or len(kept) >= a.summary_names * len(src)

    before = len(rw)
    rw = [r for r in rw if keeps_names(r)]
    print("summary-names: dropped", before - len(rw), "summaries that leave out names")
key = lambda r: r.get("note", r["messages"][1]["content"])
notes = sorted({key(r) for r in rw})
rnd.shuffle(notes)
held = set(notes[:a.valid_notes])
rt = [r for r in rw if key(r) not in held]
counts = Counter(r["task"] for r in rt)
if counts:
    med = sorted(counts.values())[len(counts) // 2]
    limit, seen, capped = max(1, int(a.cap * med)), Counter(), []
    rnd.shuffle(rt)
    for r in rt:
        seen[r["task"]] += 1
        if seen[r["task"]] <= limit or r["task"] in boost:
            capped.append(r)
    print("rewrite rows per task before the cap", dict(counts), "cap", limit)
    rt = capped
rt = rt * a.repeat
rt += [r for r in rt if r["task"] in boost for _ in range(boost[r["task"]] - 1)]
rv = [r for r in rw if key(r) in held]
train, valid = ct + rt, cv + rv
rnd.shuffle(train)
os.makedirs(a.out, exist_ok=True)
for name, data in (("train", train), ("valid", valid)):
    with open(os.path.join(a.out, name + ".jsonl"), "w") as f:
        for r in data:
            f.write(json.dumps(r) + "\n")
    print(name, len(data), dict(Counter(r["task"] for r in data)))
