#!/usr/bin/env python3
"""Scores a small model as a "like" filter for dictation.

Sends each case in testdata/llm-eval/like-cases.txt to a running llama-server
(OpenAI-style chat API) with thinking turned off, and checks the reply against
the expected text. Also scores the current rules alone (which leave "like" in),
so the two can be compared.

Usage: like_eval.py --server http://127.0.0.1:8080 --cases FILE --label NAME --out FILE.json
Standard library only.
"""
import argparse
import json
import re
import statistics
import sys
import time
import urllib.request

SYSTEM = (
    "You clean up dictated text. Remove the word \"like\" only where it is filler: "
    "a verbal pause or hedge that adds no meaning. Keep \"like\" when it means to enjoy, "
    "to want (would like), similar to, such as, as (like I said), or when it introduces "
    "what someone said (he was like, ...). Keep every other word exactly as it is. "
    "Do not fix grammar or spelling, do not rephrase, reorder or add anything. "
    "Fix only the commas around a word you removed. Reply with the cleaned text only."
)

# Worked examples, kept apart from the test cases.
EXAMPLES = [
    ("It was, like, super cold out this morning.", "It was super cold out this morning."),
    ("I like how quiet it is here.", "I like how quiet it is here."),
    ("She was like, no way.", "She was like, no way."),
    ("Bring snacks like fruit or nuts.", "Bring snacks like fruit or nuts."),
    ("We could, like, just call them instead.", "We could just call them instead."),
    ("Your guys report is due on Friday.", "Your guys report is due on Friday."),
]


def parse_cases(path):
    cases, cur = [], {}
    for raw in open(path, encoding="utf-8").read().split("\n"):
        line = raw.rstrip()
        if not line:
            if cur:
                cases.append(cur)
                cur = {}
            continue
        if line.startswith("#"):
            continue
        key, _, value = line.partition(":")
        value = value[1:] if value.startswith(" ") else value
        if key == "want":
            cur.setdefault("want", []).append(value)
        else:
            cur[key] = value
    if cur:
        cases.append(cur)
    for c in cases:
        assert {"name", "kind", "in", "want"} <= c.keys(), c
    return cases


def words(s):
    s = s.replace("’", "'").lower()
    return re.findall(r"[a-z0-9:']+", s)


def only_deletions(src, out):
    """True if out's words appear in src in order (nothing added or changed)."""
    it = iter(words(src))
    return all(any(w == x for x in it) for w in words(out))


def ask(server, text):
    messages = [{"role": "system", "content": SYSTEM}]
    for a, b in EXAMPLES:
        messages += [{"role": "user", "content": a}, {"role": "assistant", "content": b}]
    messages.append({"role": "user", "content": text})
    body = {
        "messages": messages,
        "temperature": 0,
        "max_tokens": 160,
        "cache_prompt": True,
        "chat_template_kwargs": {"enable_thinking": False},
    }
    req = urllib.request.Request(
        server + "/v1/chat/completions",
        data=json.dumps(body).encode(),
        headers={"Content-Type": "application/json"},
    )
    t0 = time.perf_counter()
    with urllib.request.urlopen(req, timeout=300) as r:
        data = json.load(r)
    ms = (time.perf_counter() - t0) * 1000
    reply = data["choices"][0]["message"].get("content") or ""
    thought = "<think>" in reply or bool(data["choices"][0]["message"].get("reasoning_content"))
    reply = re.sub(r"<think>.*?</think>", "", reply, flags=re.S).strip()
    reply = reply.strip().strip('"').strip()
    return reply, ms, data.get("timings", {}), thought


def score(cases, outputs):
    by_kind = {}
    for c, out in zip(cases, outputs):
        ok = any(words(out) == words(w) for w in c["want"])
        by_kind.setdefault(c["kind"], []).append(ok)
    return {k: (sum(v), len(v)) for k, v in by_kind.items()}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--server", default="http://127.0.0.1:8080")
    ap.add_argument("--cases", required=True)
    ap.add_argument("--label", required=True)
    ap.add_argument("--out", required=True)
    args = ap.parse_args()

    cases = parse_cases(args.cases)
    ask(args.server, "Warm up, like, the model.")  # first call loads buffers

    rows, outputs = [], []
    for c in cases:
        out, ms, t, thought = ask(args.server, c["in"])
        ok = any(words(out) == words(w) for w in c["want"])
        safe = only_deletions(c["in"], out)
        outputs.append(out)
        rows.append({
            "name": c["name"], "kind": c["kind"], "in": c["in"], "out": out, "ok": ok,
            "only_deletions": safe, "thought": thought, "ms": round(ms),
            "prompt_tokens": t.get("prompt_n"), "out_tokens": t.get("predicted_n"),
            "gen_tok_s": round(t.get("predicted_per_second") or 0, 1),
        })
        mark = "ok " if ok else ("?? " if c["kind"] == "unsure" else "BAD")
        print(f"{mark} {round(ms):5d} ms  [{c['kind']}] {c['name']}")
        if not ok:
            print(f"      in:  {c['in']}\n      got: {out}")

    model = score(cases, outputs)
    rules = score(cases, [c["in"] for c in cases])
    scored = [r for r in rows if r["kind"] != "unsure"]
    ms = [r["ms"] for r in rows]
    summary = {
        "label": args.label,
        "model": {k: f"{a}/{b}" for k, (a, b) in model.items()},
        "rules_only": {k: f"{a}/{b}" for k, (a, b) in rules.items()},
        "model_correct": f"{sum(r['ok'] for r in scored)}/{len(scored)}",
        "rules_correct": f"{sum(a for k, (a, b) in rules.items() if k != 'unsure')}/{len(scored)}",
        "changed_something_it_should_not": sum(1 for r in rows if not r["only_deletions"]),
        "replies_with_thinking": sum(r["thought"] for r in rows),
        "median_ms": round(statistics.median(ms)),
        "p90_ms": round(sorted(ms)[int(len(ms) * 0.9) - 1]),
        "median_gen_tok_s": statistics.median(r["gen_tok_s"] for r in rows),
    }
    print(json.dumps(summary, indent=2))
    json.dump({"summary": summary, "rows": rows}, open(args.out, "w"), indent=2)


if __name__ == "__main__":
    sys.exit(main())
