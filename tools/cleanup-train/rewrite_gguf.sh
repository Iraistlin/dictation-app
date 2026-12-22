#!/bin/bash
# rewrite_gguf.sh LABEL MODEL.gguf [DICTATIONS]   (RETRY=1 in the environment: second try for summaries that drop names;
# RW_ARGS: more rewrite_eval.py run options, such as --tasks summary --temp 0.3 --seed 2)
# Serves one GGUF with llama.cpp (Metal; on the free build machine the CPU is even slower) and writes every in-app
# rewrite of the held-out dictations; rewrite_eval.py judge scores them later.
set -u
LABEL=$1; MODEL=$2; DICT=${3:-testdata/rewrite-eval/dictations.txt}
SAFE=$(echo "$LABEL" | tr -c 'A-Za-z0-9._-' '_')
llama-server -m "$MODEL" -c 2048 --jinja --port 8081 -ngl 99 > "server-rw-$SAFE.log" 2>&1 &
for i in $(seq 1 180); do
  curl -sf http://127.0.0.1:8081/health > /dev/null && break
  sleep 1
done
python3 -I tools/cleanup-train/rewrite_eval.py run "$DICT" \
  --server http://127.0.0.1:8081 --label "$LABEL" --out "rewrites-out-$SAFE.json" ${RETRY:+--retry} ${RW_ARGS:-}
pkill -INT -f "llama-server.*8081"; sleep 2
