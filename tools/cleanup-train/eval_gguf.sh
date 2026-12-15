#!/bin/bash
# eval_gguf.sh LABEL MODEL.gguf PROMPT(trained|fewshot) [CASES]
# Serves one GGUF with llama.cpp (Metal), scores it on the held-out cases,
# and adds file size, load time and peak memory to the result.
set -u
LABEL=$1; MODEL=$2; PROMPT=$3; CASES=${4:-testdata/cleanup-eval/cases.txt}
SAFE=$(echo "$LABEL" | tr -c 'A-Za-z0-9._-' '_')
START=$(python3 -c 'import time; print(time.time())')
/usr/bin/time -l llama-server -m "$MODEL" -c 1024 --jinja --port 8080 -ngl 99 \
  > "server-$SAFE.log" 2> "time-$SAFE.txt" &
for i in $(seq 1 180); do
  curl -sf http://127.0.0.1:8080/health > /dev/null && break
  sleep 1
done
LOAD=$(python3 -c "import time; print(round(time.time()-$START,1))")
python3 -I tools/cleanup-train/cleanup_eval.py "$CASES" \
  --mode model --prompt "$PROMPT" --label "$LABEL" --json "result-$SAFE.json" | tee "eval-$SAFE.txt"
pkill -INT -f llama-server; sleep 3
python3 -I - "result-$SAFE.json" "time-$SAFE.txt" "$MODEL" "$LOAD" <<'PY'
import json, os, re, sys
res, timef, model, load = sys.argv[1:5]
if not os.path.exists(res):
    raise SystemExit("no result")
r = json.load(open(res)); t = open(timef).read()
peak = re.search(r"(\d+)\s+peak memory footprint", t); rss = re.search(r"(\d+)\s+maximum resident set size", t)
s = r["summary"]
s["file_mb"] = round(os.path.getsize(model) / 1e6)
s["load_s"] = float(load)
s["peak_footprint_mb"] = round(int(peak.group(1)) / 1e6) if peak else None
s["max_rss_mb"] = round(int(rss.group(1)) / 1e6) if rss else None
json.dump(r, open(res, "w"), indent=1)
print("RESULT", json.dumps(s))
PY
