"""Puts the cleanup examples and the rewrite examples into one training set.

Usage: mix.py CLEANUP_DIR REWRITES.jsonl OUT_DIR [--valid-notes N] [--repeat R]
Rewrites of the same dictation stay together on one side of the split, so the
validation loss is measured on dictations the model never trained on.
"""
import argparse, json, os, random
from collections import Counter

ap = argparse.ArgumentParser()
ap.add_argument("cleanup"); ap.add_argument("rewrites"); ap.add_argument("out")
ap.add_argument("--valid-notes", type=int, default=15)
ap.add_argument("--repeat", type=int, default=1, help="times each rewrite example appears in training")
a = ap.parse_args()
rnd = random.Random(5)

def rows(p):
    return [json.loads(l) for l in open(p) if l.strip()]

ct, cv = rows(os.path.join(a.cleanup, "train.jsonl")), rows(os.path.join(a.cleanup, "valid.jsonl"))
for r in ct + cv:
    r.setdefault("task", "cleanup")
rw = rows(a.rewrites)
notes = sorted({r["messages"][1]["content"] for r in rw})
rnd.shuffle(notes)
held = set(notes[:a.valid_notes])
rt = [r for r in rw if r["messages"][1]["content"] not in held] * a.repeat
rv = [r for r in rw if r["messages"][1]["content"] in held]
train, valid = ct + rt, cv + rv
rnd.shuffle(train)
os.makedirs(a.out, exist_ok=True)
for name, data in (("train", train), ("valid", valid)):
    with open(os.path.join(a.out, name + ".jsonl"), "w") as f:
        for r in data:
            f.write(json.dumps(r) + "\n")
    print(name, len(data), dict(Counter(r["task"] for r in data)))
