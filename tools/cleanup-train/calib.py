"""Writes calib.txt for llama-imatrix: training examples in MiniCPM5's own chat
format, so the weights that matter for cleanup and rewrites keep the most
precision when quantized. Needs transformers (the converter's environment).

Usage: calib.py REWRITES.jsonl [CLEANUP.jsonl] OUT
"""
import json, os, sys
from transformers import AutoTokenizer

*ins, out = sys.argv[1:]
tok = AutoTokenizer.from_pretrained("openbmb/MiniCPM5-1B", trust_remote_code=True)
rows = []
for path in ins:
    if os.path.exists(path):
        rows += [json.loads(l) for l in open(path) if l.strip()][:300]
with open(out, "w") as f:
    for r in rows:
        f.write(tok.apply_chat_template(r["messages"], tokenize=False) + "\n")
print("calibration rows", len(rows))
