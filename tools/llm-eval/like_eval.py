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
import math
import re
import statistics
import sys
import time
import urllib.request

SYSTEM = (
    'You clean up dictated text. Remove the word "like" only where it is filler: '
    'a verbal pause or hedge that adds no meaning. Keep "like" when it means to enjoy, '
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


# A second way to use the model: it never writes text. For each "like" it only
# answers whether that one word is filler, and plain code deletes the words it
# marks. The model can't add, change or invent words this way.
CLASSIFY_SYSTEM = (
    'You judge one word in dictated text. The word marked with [[ ]] is "like". '
    "Answer Yes if it is filler: a verbal pause or hedge that can be deleted without "
    "changing the meaning. Answer No if it means to enjoy, to want (would like), similar to, "
    "such as, as (like I said), or if it introduces what someone said (he was like, ...). "
    "Answer with one word: Yes or No."
)

CLASSIFY_EXAMPLES = [
    ("It was, [[like]], super cold out this morning.", "Yes"),
    ("I [[like]] how quiet it is here.", "No"),
    ("She was [[like]], no way.", "No"),
    ("Bring snacks [[like]] fruit or nuts.", "No"),
    ("We could [[like]] just call them instead.", "Yes"),
    ("[[Like]], who even does that?", "Yes"),
    ("It smells [[like]] smoke in here.", "No"),
    ("The movie was [[like]] really long.", "Yes"),
]

LIKE = re.compile(r"\blike\b", re.I)


def mark(text, m):
    return text[: m.start()] + "[[" + m.group(0) + "]]" + text[m.end() :]


def ask_filler(server, marked):
    messages = [{"role": "system", "content": CLASSIFY_SYSTEM}]
    for a, b in CLASSIFY_EXAMPLES:
        messages += [{"role": "user", "content": a}, {"role": "assistant", "content": b}]
    messages.append({"role": "user", "content": marked})
    body = {
        "messages": messages,
        "temperature": 0,
        "max_tokens": 1,
        "cache_prompt": True,
        "logprobs": True,
        "top_logprobs": 10,
        "chat_template_kwargs": {"enable_thinking": False},
    }
    req = urllib.request.Request(
        server + "/v1/chat/completions", data=json.dumps(body).encode(), headers={"Content-Type": "application/json"}
    )
    t0 = time.perf_counter()
    with urllib.request.urlopen(req, timeout=300) as r:
        data = json.load(r)
    ms = (time.perf_counter() - t0) * 1000
    yes = no = 0.0
    try:
        top = data["choices"][0]["logprobs"]["content"][0]["top_logprobs"]
    except (KeyError, IndexError, TypeError):
        top = []
    for t in top:
        tok = t["token"].strip().lower()
        if tok == "yes":
            yes += math.exp(t["logprob"])
        elif tok == "no":
            no += math.exp(t["logprob"])
    if yes + no == 0:  # no logprobs: fall back to the answer itself
        ans = (data["choices"][0]["message"].get("content") or "").strip().lower()
        yes, no = (1.0, 0.0) if ans.startswith("yes") else (0.0, 1.0)
    return yes / (yes + no), ms


def delete_like(text, spans):
    """Deletes the "like" words at spans (start, end), tidying the commas around them."""
    for start, end in sorted(spans, reverse=True):
        before, after = text[:start], text[end:]
        comma_after = after.startswith(",")
        if comma_after:
            after = after[1:]
        b = before.rstrip(" ")
        if comma_after and b.endswith(","):
            b = b[:-1]  # "We should, like, leave" -> "We should leave"
        after = after.lstrip(" ")
        if not b or b[-1] in ".?!\n":
            after = after[:1].upper() + after[1:]  # sentence start: capitalize the next word
            text = b + (" " if b and after else "") + after
        else:
            text = b + (" " if after and after[0].isalnum() else "") + after
    return text


def classify_case(server, text, threshold):
    found, probs, ms = list(LIKE.finditer(text)), [], 0.0
    for m in found:
        p, t = ask_filler(server, mark(text, m))
        probs.append(round(p, 3))
        ms += t
    out = delete_like(text, [(m.start(), m.end()) for m, p in zip(found, probs) if p >= threshold])
    return out, ms, probs, len(found)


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
    reply = re.sub(r"<think>.*?</think>", "", reply, flags=re.S).strip().strip('"').strip()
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
    ap.add_argument("--mode", choices=["rewrite", "classify"], default="rewrite")
    ap.add_argument("--threshold", type=float, default=0.5)
    args = ap.parse_args()

    cases = parse_cases(args.cases)
    ask(args.server, "Warm up, like, the model.")  # first call loads buffers

    rows, outputs = [], []
    for c in cases:
        if args.mode == "classify":
            out, ms, probs, n = classify_case(args.server, c["in"], args.threshold)
            t, thought = {"prompt_n": n}, False
        else:
            out, ms, t, thought = ask(args.server, c["in"])
            probs = None
        ok = any(words(out) == words(w) for w in c["want"])
        safe = only_deletions(c["in"], out)
        outputs.append(out)
        rows.append(
            {
                "name": c["name"],
                "kind": c["kind"],
                "in": c["in"],
                "out": out,
                "ok": ok,
                "only_deletions": safe,
                "thought": thought,
                "ms": round(ms),
                "prompt_tokens": t.get("prompt_n"),
                "out_tokens": t.get("predicted_n"),
                "gen_tok_s": round(t.get("predicted_per_second") or 0, 1),
                "filler_probs": probs,
            }
        )
        flag = "ok " if ok else ("?? " if c["kind"] == "unsure" else "BAD")
        print(f"{flag} {round(ms):5d} ms  [{c['kind']}] {c['name']}" + (f"  p={probs}" if probs else ""))
        if not ok:
            print(f"      in:  {c['in']}\n      got: {out}")

    model = score(cases, outputs)
    rules = score(cases, [c["in"] for c in cases])
    scored = [r for r in rows if r["kind"] != "unsure"]
    ms = [r["ms"] for r in rows]
    summary = {
        "label": args.label + " " + args.mode,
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
    if args.mode == "classify":
        # How the result changes with the cutoff, from the same answers.
        sweep = {}
        for th in (0.3, 0.5, 0.7, 0.85):
            n = 0
            for c, r in zip(cases, rows):
                if c["kind"] == "unsure":
                    continue
                spans = [(m.start(), m.end()) for m, p in zip(LIKE.finditer(c["in"]), r["filler_probs"]) if p >= th]
                out = delete_like(c["in"], spans)
                n += any(words(out) == words(w) for w in c["want"])
            sweep[str(th)] = f"{n}/{len(scored)}"
        summary["correct_by_cutoff"] = sweep
    print(json.dumps(summary, indent=2))
    json.dump({"summary": summary, "rows": rows}, open(args.out, "w"), indent=2)


if __name__ == "__main__":
    sys.exit(main())
