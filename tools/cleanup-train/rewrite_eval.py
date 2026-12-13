"""Scores the in-app rewrites (summary, key points, formal, short, long,
rephrase) on the held-out dictations in testdata/rewrite-eval.

  rewrite_eval.py run DICTATIONS --server URL --label L --out out.json
      asks a running llama-server for every rewrite and checks facts and shape
      --retry does what the app does: when a rewrite is the wrong length or
      shape or drops a number, ask once more as an edit request (retry.json)
      and keep that answer if it passes
  rewrite_eval.py judge out.json [...] --judge REPO [--field NAME]
      has a larger model (MLX) rate whether each rewrite keeps the meaning and
      does the task, then prints a RESULT line per model
      --field stores a second opinion beside the first (row[NAME],
      summary_NAME) instead of replacing it: training uses this for a judge
      from another model family than the teacher that wrote the examples

A rewrite passes when it adds no name or number, loses none (a summary may
leave some out), has the right shape for its task, and the judge gives it
4 or 5 out of 5.
"""

import argparse
import json
import os
import re
import statistics
import sys
import time
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import facts  # noqa: E402
import spoken  # noqa: E402

TASKS = json.load(open(os.path.join(HERE, "tasks.json")))
REWRITES = [t for t in TASKS if t not in ("cleanup", "instruct")]
ALL = REWRITES + (["instruct"] if "instruct" in TASKS else [])
WHAT = {
    "summary": "a one or two sentence summary",
    "keypoints": "a list of key points",
    "formal": "a formal, professional version",
    "short": "a much shorter version",
    "long": "a fuller, well organized version",
    "rephrase": "a clearer, more natural version",
    "friendly": "a warmer, friendlier version",
    "casual": "a relaxed, casual version",
}


RETRY = json.load(open(os.path.join(HERE, "retry.json")))
NUM = re.compile(r"\$?\d+(?:[.,:]\d+)*%?")


def missing_numbers(src, out):
    """Same as RewriteCheck.missingNumbers in the Mac app."""
    have = {re.sub(r"\D", "", n) for n in NUM.findall(out)}
    miss, seen = [], set()
    for n in NUM.findall(src):
        k = re.sub(r"\D", "", n)
        if k not in have and k not in seen:
            seen.add(k)
            miss.append(n)
    return miss


def app_problem(task, src, out):
    """Same as RewriteCheck.problem in the Mac app: the check that starts a retry."""
    bad = facts.shape(src, out, task)
    if bad in ("unchanged", "padded copy", "repeats itself"):
        bad = None
    if bad:
        return bad
    if task != "summary" and missing_numbers(src, out):
        return "lost numbers"
    return None


def retry_request(task, src, out):
    miss = missing_numbers(src, out)
    return RETRY[task] + (f" {RETRY['keep']} {', '.join(miss)}." if miss else "")


def read_dictations(path):
    out, name = [], None
    for line in open(path):
        line = line.rstrip("\n")
        if line.startswith("name:"):
            name = line[5:].strip()
        elif line.startswith("text:"):
            out.append((name, line[5:].strip()))
    return out


def ask(server, system, text):
    body = {
        "messages": [{"role": "system", "content": system}, {"role": "user", "content": text}],
        "temperature": 0,
        "max_tokens": 450,
        "chat_template_kwargs": {"enable_thinking": False},
    }
    req = urllib.request.Request(
        server + "/v1/chat/completions", data=json.dumps(body).encode(), headers={"Content-Type": "application/json"}
    )
    with urllib.request.urlopen(req, timeout=600) as r:
        reply = json.load(r)["choices"][0]["message"]["content"] or ""
    return re.sub(r"<think>.*?</think>", "", reply, flags=re.S).strip()


def cmd_run(a):
    rows = []
    for i, (name, text) in enumerate(read_dictations(a.dictations)):
        jobs = [(t, None) for t in REWRITES]
        if "instruct" in TASKS:
            jobs += [
                ("instruct", spoken.TEST[i % len(spoken.TEST)]),
                ("instruct", spoken.TEST[(i + 5) % len(spoken.TEST)]),
            ]
        for t, req in jobs:
            kind = req[1] if req else t
            t0 = time.time()
            out = ask(a.server, TASKS[t], spoken.user_text(req[0], text) if req else text)
            retried = False
            if a.retry and not req and app_problem(t, text, out):
                again = ask(a.server, TASKS["instruct"], spoken.user_text(retry_request(t, text, out), text))
                if not app_problem(t, text, again):
                    out, retried = again, True
            ms = round((time.time() - t0) * 1000)
            probs, bad = facts.check(text, out, kind), facts.shape(text, out, kind)
            rows.append(
                {
                    "name": name,
                    "task": t,
                    "kind": kind,
                    "request": req[0] if req else None,
                    "in": text,
                    "out": out,
                    "ms": ms,
                    "retried": retried,
                    "facts": probs,
                    "shape": bad,
                }
            )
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
    main_judge = a.field == "judge"
    ok_key = "ok" if main_judge else f"{a.field}_ok"
    greedy = make_sampler(temp=0.0)
    for path in a.outputs:
        r = json.load(open(path))
        for row in r["rows"]:
            what = WHAT[row.get("kind", row["task"])]
            if row.get("request"):
                what = f'the edit the speaker asked for, "{row["request"]}" ({what})'
            msg = JUDGE.format(what=what, src=row["in"], out=row["out"])
            p = tok.apply_chat_template(
                [{"role": "user", "content": msg}], add_generation_prompt=True, tokenize=False, enable_thinking=False
            )
            g = generate(model, tok, p, max_tokens=8, sampler=greedy)
            m = re.search(r"[1-5]", re.sub(r"<think>.*?</think>", "", g, flags=re.S))
            row[a.field] = int(m.group()) if m else 0
            row[ok_key] = not row["facts"] and not row["shape"] and row[a.field] >= 4
        by = {}
        for t in ALL:
            rs = [x for x in r["rows"] if x["task"] == t]
            if rs:
                by[t] = f"{sum(x[ok_key] for x in rs)}/{len(rs)}"
        s = {
            "label": r["label"],
            "judge": a.judge,
            "score": f"{sum(x[ok_key] for x in r['rows'])}/{len(r['rows'])}",
            "by_task": by,
            "facts_added": sum(any(p.startswith("new") for p in x["facts"]) for x in r["rows"]),
            "facts_lost": sum(any(p.startswith("lost") for p in x["facts"]) for x in r["rows"]),
            "wrong_shape": sum(bool(x["shape"]) for x in r["rows"]),
            "judge_mean": round(statistics.mean(x[a.field] for x in r["rows"]), 2),
            "median_ms": statistics.median(x["ms"] for x in r["rows"]),
        }
        r["summary" if main_judge else f"summary_{a.field}"] = s
        json.dump(r, open(path, "w"), indent=1)
        for x in r["rows"]:
            if not x[ok_key]:
                print(
                    f"miss [{x['task']}] {x['name']}: {a.field} {x[a.field]} {x['facts']} {x['shape'] or ''}\n"
                    f"  {x['out'][:240]!r}"
                )
        print("RESULT" if main_judge else f"RESULT[{a.field}]", json.dumps(s), flush=True)


def main():
    ap = argparse.ArgumentParser()
    sp = ap.add_subparsers(dest="cmd", required=True)
    r = sp.add_parser("run")
    r.add_argument("dictations")
    r.add_argument("--server", default="http://127.0.0.1:8080")
    r.add_argument("--label", required=True)
    r.add_argument("--out", required=True)
    r.add_argument("--retry", action="store_true")
    j = sp.add_parser("judge")
    j.add_argument("outputs", nargs="+")
    j.add_argument("--judge", default="mlx-community/Qwen3-8B-4bit")
    j.add_argument("--field", default="judge", help="where to store the grades; anything but judge is a second opinion")
    a = ap.parse_args()
    if a.cmd == "run":
        cmd_run(a)
    else:
        cmd_judge(a)


if __name__ == "__main__":
    main()
