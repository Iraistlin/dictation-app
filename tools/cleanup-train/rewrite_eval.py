"""Scores the in-app rewrites (summary, key points, formal, short, long,
rephrase) on the held-out dictations in testdata/rewrite-eval.

  rewrite_eval.py run DICTATIONS --server URL --label L --out out.json
      asks a running llama-server for every rewrite and checks facts and shape
  rewrite_eval.py judge out.json [...] --judge REPO
      has a larger model (MLX) rate whether each rewrite keeps the meaning and
      does the task, then prints a RESULT line per model

A rewrite passes when it adds no name or number, loses none (a summary may
leave some out), has the right shape for its task, and the judge gives it
4 or 5 out of 5.
"""
import argparse, json, os, re, statistics, sys, time, urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import facts  # noqa: E402
import spoken  # noqa: E402

TASKS = json.load(open(os.path.join(HERE, "tasks.json")))
REWRITES = [t for t in TASKS if t not in ("cleanup", "instruct")]
ALL = REWRITES + (["instruct"] if "instruct" in TASKS else [])
WHAT = {"summary": "a one or two sentence summary", "keypoints": "a list of key points",
        "formal": "a formal, professional version", "short": "a much shorter version",
        "long": "a fuller, well organized version", "rephrase": "a clearer, more natural version",
        "friendly": "a warmer, friendlier version", "casual": "a relaxed, casual version"}


def read_dictations(path):
    out, name = [], None
    for line in open(path):
        line = line.rstrip("\n")
        if line.startswith("name:"):
            name = line[5:].strip()
        elif line.startswith("text:"):
            out.append((name, line[5:].strip()))
    return out


def ask(server, system, text, temp=0.0, seed=None):
    body = {"messages": [{"role": "system", "content": system}, {"role": "user", "content": text}],
            "temperature": temp, "max_tokens": 450, "chat_template_kwargs": {"enable_thinking": False}}
    if temp and seed is not None:
        body["seed"] = seed
    req = urllib.request.Request(server + "/v1/chat/completions", data=json.dumps(body).encode(),
                                 headers={"Content-Type": "application/json"})
    with urllib.request.urlopen(req, timeout=600) as r:
        reply = json.load(r)["choices"][0]["message"]["content"] or ""
    return re.sub(r"<think>.*?</think>", "", reply, flags=re.S).strip()


def hint(text, out, kind):
    """What to add to the instructions for a second try at a summary, or None.

    A check the apps can run too: if the summary leaves out a name or a date
    from the dictation, or runs long, ask once more and say what to fix."""
    if kind != "summary":
        return None
    asks = []
    lost = [n for n in facts.names(text) if not re.search(r"\b" + re.escape(n) + r"\b", out.lower())]
    if lost:
        shown = []  # whole runs of capitalized words, so "Elm Street Thai" stays one name
        for m in re.finditer(r"[A-Z][\w'-]*(?: [A-Z][\w'-]*)*", text):
            words = [re.sub(r"'s$", "", w) for w in m.group(0).split()]
            while words and words[0].lower() not in lost:  # "Also Sam's" -> "Sam"
                words.pop(0)
            while words and words[-1].lower() not in lost:
                words.pop()
            name = " ".join(words)
            if name and name not in shown:
                shown.append(name)
        asks.append("Be sure to mention " + ", ".join(shown) + ".")
    if facts.shape(text, out, kind):
        asks.append("Use one or two short sentences.")
    return " ".join(asks) or None


def cmd_run(a):
    rows = []
    for i, (name, text) in enumerate(read_dictations(a.dictations)):
        jobs = [(t, None) for t in REWRITES if not a.tasks or t in a.tasks]
        if "instruct" in TASKS and not a.tasks:
            jobs += [("instruct", spoken.TEST[i % len(spoken.TEST)]), ("instruct", spoken.TEST[(i + 5) % len(spoken.TEST)])]
        for t, req in jobs:
            kind = req[1] if req else t
            t0 = time.time()
            user = spoken.user_text(req[0], text) if req else text
            out = ask(a.server, TASKS[t], user, a.temp, a.seed + i)
            probs, bad = facts.check(text, out, kind), facts.shape(text, out, kind)
            h = hint(text, out, kind) if a.retry else None
            if h:
                # the second try: greedy, or a few samples (each with its own seed); keep the first
                # that has no problems, else the one with the fewest
                for k in range(max(1, a.samples)):
                    temp = a.retry_temp if a.samples > 1 else 0.0
                    again = ask(a.server, TASKS[t] + "\n" + h, user, temp, a.seed + 1000 * (k + 1) + i)
                    p2, b2 = facts.check(text, again, kind), facts.shape(text, again, kind)
                    if len(p2) + bool(b2) < len(probs) + bool(bad):
                        out, probs, bad = again, p2, b2
                    if not probs and not bad:
                        break
            ms = round((time.time() - t0) * 1000)
            rows.append({"name": name, "task": t, "kind": kind, "request": req[0] if req else None,
                         "in": text, "out": out, "ms": ms, "facts": probs, "shape": bad})
            flag = "" if not probs and not bad else "  <-- " + "; ".join(probs + ([bad] if bad else []))
            print(f"[{t}{' ' + req[0] if req else ''}] {name} ({ms} ms){flag}\n  {out[:300]!r}", flush=True)
    json.dump({"label": a.label, "rows": rows}, open(a.out, "w"), indent=1)


JUDGE = """You are grading an automatic rewrite of a voice dictation.

Task the rewrite was asked to do: {what}.

Dictation:
{src}

Rewrite:
{out}

Grade from 1 to 5:
5 = does the task well, keeps the meaning, adds nothing that is not in the dictation, changes no fact
4 = small issues in wording only
3 = noticeably weak at the task, or drops something important
2 = changes or adds a fact, or mostly fails the task
1 = wrong, unrelated or broken
Reply with only the number."""


def cmd_judge(a):
    from mlx_lm import load, generate
    from mlx_lm.sample_utils import make_sampler
    model, tok = load(a.judge)
    greedy = make_sampler(temp=0.0)
    for path in a.outputs:
        r = json.load(open(path))
        for row in r["rows"]:
            what = WHAT[row.get("kind", row["task"])]
            if row.get("request"):
                what = f'the edit the speaker asked for, "{row["request"]}" ({what})'
            msg = JUDGE.format(what=what, src=row["in"], out=row["out"])
            p = tok.apply_chat_template([{"role": "user", "content": msg}], add_generation_prompt=True,
                                        tokenize=False, enable_thinking=False)
            g = generate(model, tok, p, max_tokens=8, sampler=greedy)
            m = re.search(r"[1-5]", re.sub(r"<think>.*?</think>", "", g, flags=re.S))
            row["judge"] = int(m.group()) if m else 0
            row["ok"] = not row["facts"] and not row["shape"] and row["judge"] >= 4
        by = {}
        for t in ALL:
            rs = [x for x in r["rows"] if x["task"] == t]
            if not rs:
                continue
            by[t] = f"{sum(x['ok'] for x in rs)}/{len(rs)}"
        s = {"label": r["label"], "score": f"{sum(x['ok'] for x in r['rows'])}/{len(r['rows'])}", "by_task": by,
             "facts_added": sum(any(p.startswith("new") for p in x["facts"]) for x in r["rows"]),
             "facts_lost": sum(any(p.startswith("lost") for p in x["facts"]) for x in r["rows"]),
             "wrong_shape": sum(bool(x["shape"]) for x in r["rows"]),
             "judge_mean": round(statistics.mean(x["judge"] for x in r["rows"]), 2),
             "median_ms": statistics.median(x["ms"] for x in r["rows"])}
        r["summary"] = s
        json.dump(r, open(path, "w"), indent=1)
        for x in r["rows"]:
            if not x["ok"]:
                print(f"miss [{x['task']}] {x['name']}: judge {x['judge']} {x['facts']} {x['shape'] or ''}\n  {x['out'][:240]!r}")
        print("RESULT", json.dumps(s), flush=True)


def main():
    ap = argparse.ArgumentParser()
    sp = ap.add_subparsers(dest="cmd", required=True)
    r = sp.add_parser("run"); r.add_argument("dictations"); r.add_argument("--server", default="http://127.0.0.1:8080")
    r.add_argument("--label", required=True); r.add_argument("--out", required=True)
    r.add_argument("--retry", action="store_true", help="ask once more when a summary leaves out names or runs long")
    r.add_argument("--tasks", type=lambda v: v.split(","), default=None, help="only these rewrites (comma list)")
    r.add_argument("--temp", type=float, default=0.0, help="sampling temperature for the first try (0 = greedy)")
    r.add_argument("--samples", type=int, default=1, help="second try: this many samples at --retry-temp")
    r.add_argument("--retry-temp", type=float, default=0.4)
    r.add_argument("--seed", type=int, default=1)
    j = sp.add_parser("judge"); j.add_argument("outputs", nargs="+"); j.add_argument("--judge", default="mlx-community/Qwen3-8B-4bit")
    a = ap.parse_args()
    cmd_run(a) if a.cmd == "run" else cmd_judge(a)


if __name__ == "__main__":
    main()
