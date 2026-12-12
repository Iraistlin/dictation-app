"""Scores dictation cleanup on testdata/cleanup-eval/cases.txt.

Every case first goes through a Python copy of the app's cleanup rules (um/uh
and doubled words). "rules" stops there. "model" then asks a llama-server for
a cleaned version and keeps it only if it passes the guard: the reply's words
must be the input's words in order with some left out (nothing added or
changed), and at least half the words must remain. Otherwise the rules
output stands.

Usage: cleanup_eval.py CASES [--server URL] [--mode rules|model]
       [--prompt trained|fewshot] [--label NAME] [--json OUT]
"""
import argparse, json, re, statistics, sys, time, urllib.request

TRAINED_SYSTEM = ("Clean up this dictation. Remove filler words, repeated words, false starts "
                  "and words the speaker corrected. Keep every other word exactly as it is.")

FEWSHOT_SYSTEM = TRAINED_SYSTEM + (
    " Remove \"like\", \"you know\" and \"I mean\" only when they are fillers; keep them when they "
    "carry meaning (\"this is like that\", \"do you know\", \"I mean it\"). When the speaker "
    "corrects themselves (\"Tuesday, no, Wednesday\"), keep only the correction. Reply with the "
    "cleaned text only.")

FEWSHOT = [
    ("So we were, like, totally lost by then.", "So we were totally lost by then."),
    ("I feel like this is like the last one.", "I feel like this is like the last one."),
    ("You know, we could, we could just walk there.", "We could just walk there."),
    ("Do you know if the store is open?", "Do you know if the store is open?"),
    ("Book it for Friday, no, Saturday at seven.", "Book it for Saturday at seven."),
    ("I mean, it's fine, I mean it.", "It's fine, I mean it."),
]

FILLERS = {"um", "umm", "uh", "uhh", "uhm", "er", "erm", "hmm", "mm", "mhm"}
KEEP_DOUBLED = {"that", "had", "very", "really", "so", "no", "bye", "ha", "is", "do", "knock", "well"}


def key(w):
    return re.sub(r"[^a-z0-9']", "", w.lower().replace("’", "'"))


def rules(text):
    """The filler and stutter parts of DictationFormatter, close enough to score against."""
    ws = text.split()
    out = []
    i = 0
    while i < len(ws):
        w = ws[i]
        k = key(w)
        if k in FILLERS:
            end = "".join(ch for ch in w if ch in ".?!")
            if end and out:
                out[-1] = out[-1].rstrip(",") + end
            elif w.endswith(",") and out and out[-1].endswith(","):
                out[-1] = out[-1][:-1]
            i += 1
            continue
        if i + 1 < len(ws) and re.fullmatch(r"[\w']+", w) and k == key(ws[i + 1]) and k not in KEEP_DOUBLED:
            i += 1
            continue
        out.append(w)
        i += 1
    s = " ".join(out)
    s = re.sub(r"^[,\s]+", "", s)
    s = re.sub(r"(^|[.?!]\s+)([a-z])", lambda m: m.group(1) + m.group(2).upper(), s)
    return s


def words(s):
    s = s.replace("’", "'").lower()
    return re.findall(r"[a-z0-9$.:']+(?<![.:])|\$?\d+(?:\.\d+)?", s)


def only_deletions(src, out):
    it = iter(words(src))
    return all(any(w == x for x in it) for w in words(out))


def guarded(src, reply):
    if not reply.strip():
        return src, "empty"
    if not only_deletions(src, reply):
        return src, "changed words"
    if len(words(reply)) < 0.5 * len(words(src)):
        return src, "cut too much"
    return reply, None


def parse_cases(path):
    cases, cur = [], {}
    for raw in open(path, encoding="utf-8").read().split("\n") + [""]:
        line = raw.rstrip()
        if not line:
            if cur:
                cases.append(cur)
                cur = {}
            continue
        if line.startswith("#"):
            continue
        k, _, v = line.partition(":")
        v = v[1:] if v.startswith(" ") else v
        if k == "want":
            cur.setdefault("want", []).append(v)
        else:
            cur[k] = v
    for c in cases:
        assert {"name", "area", "kind", "in", "want"} <= c.keys(), c
    return cases


def ask(server, text, prompt):
    if prompt == "trained":
        messages = [{"role": "system", "content": TRAINED_SYSTEM}]
    else:
        messages = [{"role": "system", "content": FEWSHOT_SYSTEM}]
        for a, b in FEWSHOT:
            messages += [{"role": "user", "content": a}, {"role": "assistant", "content": b}]
    messages.append({"role": "user", "content": text})
    body = {"messages": messages, "temperature": 0, "max_tokens": 200, "cache_prompt": True,
            "chat_template_kwargs": {"enable_thinking": False}}
    req = urllib.request.Request(server + "/v1/chat/completions", data=json.dumps(body).encode(),
                                 headers={"Content-Type": "application/json"})
    t0 = time.perf_counter()
    with urllib.request.urlopen(req, timeout=300) as r:
        data = json.load(r)
    ms = (time.perf_counter() - t0) * 1000
    reply = data["choices"][0]["message"].get("content") or ""
    reply = re.sub(r"<think>.*?</think>", "", reply, flags=re.S).strip().strip('"').strip()
    return reply, ms


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("cases")
    ap.add_argument("--server", default="http://127.0.0.1:8080")
    ap.add_argument("--mode", choices=["rules", "model"], default="model")
    ap.add_argument("--prompt", choices=["trained", "fewshot"], default="trained")
    ap.add_argument("--label", default="")
    ap.add_argument("--json")
    a = ap.parse_args()
    cases = parse_cases(a.cases)
    rows, times, guard = [], [], {}
    for c in cases:
        base = rules(c["in"])
        out, why, raw = base, None, ""
        if a.mode == "model":
            raw, ms = ask(a.server, base, a.prompt)
            times.append(ms)
            out, why = guarded(base, raw)
            if why:
                guard[why] = guard.get(why, 0) + 1
        ok = any(words(out) == words(w) for w in c["want"])
        # content lost: a word every acceptable answer has is missing from the result
        need = set.intersection(*[set(words(w)) for w in c["want"]])
        lost = sorted(need - set(words(out)))
        rows.append({"name": c["name"], "area": c["area"], "kind": c["kind"], "in": c["in"], "out": out,
                     "raw": raw, "guard": why, "ok": ok, "lost": lost})
        mark = "ok  " if ok else ("LOST" if lost else "miss")
        print(f"{mark} [{c['area']}/{c['kind']}] {c['in']!r}\n     -> {out!r}" + (f"  (guard: {why}; model said {raw!r})" if why else ""))
    scored = [r for r in rows if r["kind"] != "unsure"]
    total = sum(r["ok"] for r in scored)
    by = lambda f: {k: f"{sum(r['ok'] for r in scored if r[f] == k)}/{sum(1 for r in scored if r[f] == k)}"
                    for k in sorted({r[f] for r in scored})}
    keep_changed = sum(1 for r in scored if r["kind"] == "keep" and not r["ok"])
    lost = sum(1 for r in scored if r["lost"])
    med = statistics.median(times) if times else 0
    summary = {"label": a.label or a.mode, "score": f"{total}/{len(scored)}", "by_kind": by("kind"),
               "by_area": by("area"), "keep_changed": keep_changed, "content_lost": lost,
               "guard": guard, "median_ms": round(med)}
    print("RESULT " + json.dumps(summary))
    if a.json:
        json.dump({"summary": summary, "rows": rows}, open(a.json, "w"), indent=1)


if __name__ == "__main__":
    main()
