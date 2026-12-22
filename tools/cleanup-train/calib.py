"""Writes calib.txt for llama-imatrix: training examples in MiniCPM5's own chat
format, so the weights that matter for cleanup and rewrites keep the most
precision when quantized. Needs transformers (the converter's environment).

Usage: calib.py [--shuffle] REWRITES.jsonl [CLEANUP.jsonl] OUT
--shuffle: take a random spread of each file (seed 0) instead of its first rows,
so every rewrite kind is measured, not only the one the file starts with.
"""
import json, os, random, sys
from transformers import AutoTokenizer

args = sys.argv[1:]
shuffle = "--shuffle" in args
*ins, out = [a for a in args if a != "--shuffle"]
tok = AutoTokenizer.from_pretrained("openbmb/MiniCPM5-1B", trust_remote_code=True)
rows = []
for path in ins:
    if os.path.exists(path):
        got = [json.loads(l) for l in open(path) if l.strip()]
        if shuffle:
            random.Random(0).shuffle(got)
        rows += got[:300]
with open(out, "w") as f:
    for r in rows:
        f.write(tok.apply_chat_template(r["messages"], tokenize=False) + "\n")
print("calibration rows", len(rows))
