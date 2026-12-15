"""Makes training examples for the in-app rewrites with a larger open model
(Qwen3 8B, Apache 2.0) as the teacher, run with MLX on GitHub's Mac.

1. The teacher writes varied voice notes like the ones people dictate.
2. For each note it writes every rewrite in tasks.json (not cleanup).
3. A rewrite is kept only if it passes facts.check and facts.shape: every
   name, number and date kept (a summary may leave some out), nothing new.

Usage: gen_rewrites.py OUT.jsonl [--notes N] [--teacher REPO] [--batch B]
"""
import argparse, json, os, random, re, sys, time
from mlx_lm import load, generate
from mlx_lm.sample_utils import make_sampler

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import facts  # noqa: E402
import spoken  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
TASKS = json.load(open(os.path.join(HERE, "tasks.json")))
REWRITES = [t for t in TASKS if t not in ("cleanup", "instruct")]

KINDS = ["an email to a coworker", "a text to a friend", "a note to self", "a message to a landlord",
         "a recap of a meeting", "a to-do brain dump", "a thank-you note to a relative", "a project status update",
         "travel plans for a family trip", "a complaint to a store's support team", "a message to a teacher",
         "an idea for a side project", "a reply to a client", "instructions for a babysitter",
         "a voice memo after a doctor's visit about scheduling (no medical details)", "a note about home repairs",
         "a message to a contractor", "a plan for a birthday party", "notes from a phone call with the bank about a fee",
         "a message to a neighbor", "an update for a sports team's parents", "a request to a manager for time off",
         "a review of a restaurant to send to a friend", "a plan for studying for an exam", "a message to a landscaper"]
NAMES = ["Maria", "Jordan", "Priya", "Sam", "Dev", "Ben", "Linda", "Omar", "Chen", "Grace", "Luis", "Aisha", "Tom",
         "Nora", "Kenji", "Rosa", "Eli", "Fatima", "Marcus", "Hannah", "Diego", "Mei", "Theo", "Zoe", "Raj"]


def note_prompt(rnd):
    kind = rnd.choice(KINDS)
    words = rnd.choice([40, 60, 80, 110, 140])
    who = rnd.sample(NAMES, 2)
    extra = rnd.choice(["a date and a time", "a dollar amount", "a number and a day of the week",
                        "a place name", "two deadlines", "a percentage", "an address number and a time", "no numbers"])
    return (f"Write {kind}, as someone would dictate it out loud to their phone, about {words} words. "
            f"Mention {who[0]}" + (f" and {who[1]}" if rnd.random() < 0.5 else "") + f", and include {extra}. "
            "Write it as clean transcribed speech: first person, natural spoken sentences, no title, no "
            "bullet points, no greeting line breaks, no quotes. Output only the note.")


def target(kind, sw):
    """A length goal the teacher can follow; without one the 4B teacher hands
    summaries, short and long versions back at nearly the dictation's length."""
    if kind == "summary":
        return f" Use one or two short sentences and at most {max(12, int(0.4 * sw))} words."
    if kind == "short":
        return f" Use about {max(10, int(0.5 * sw))} words."
    if kind == "long":
        return f" Use about {int(1.5 * sw) + 10} words."
    if kind in ("formal", "rephrase", "friendly", "casual"):
        return " Use different words and sentence structure than the dictation, not just a few swaps."
    return ""


def rewrite_prompt(task, note, request=None, kind=None, draft=None, why=None):
    kind = kind or task
    head = TASKS[task] if request is None else f'Edit this dictation the way the speaker asks: "{request}".'
    sw = len(note.split())
    head += target(kind, sw)
    tail = ""
    if draft is not None:
        # The 4B teacher ignores length goals on the first try, but fixes a
        # draft when told exactly how far off it is.
        dw = len(draft.split())
        if why in ("too long for a summary", "not shorter"):
            goal = max(12, int(0.45 * sw)) if kind == "summary" else max(10, int(0.5 * sw))
            shape = "one or two sentences" if kind == "summary" else "fewer, tighter sentences"
            head += (f" Your draft below is {dw} words, too long. Cut it to {shape} and at most {goal} words: "
                     "keep only the main point and the names, numbers and dates that matter.")
        elif why == "not longer":
            head += (f" Your draft below is {dw} words, no longer than the dictation ({sw} words). Expand it to "
                     f"about {int(1.5 * sw) + 10} words: spell out each point in full, well connected sentences, "
                     "using only what the dictation says.")
        else:
            head += " Your draft below was too close to the original, so change the wording more this time."
        tail = "\n\nDraft:\n" + draft
    return (head + "\n\nRules: keep every name, number, date, time and amount exactly. Never add a "
            "fact, name or number that is not in the dictation. Write in the speaker's own voice (first "
            "person). Really rewrite it: change the wording to fit the request, never hand the "
            "dictation back as it was. Output only the rewritten text, with no preface.\n\nDictation:\n" + note + tail)


def trims(text):
    """The first two sentences of a draft, then the first one."""
    parts = re.split(r"(?<=[.!?])\s+(?=[A-Z])", text.strip())
    return [" ".join(parts[:k]) for k in (2, 1) if len(parts) > k]


RETRY = ("unchanged", "not shorter", "not longer", "too long for a summary", "length way off", "padded copy",
         "repeats itself")


def chat(tok, text):
    return tok.apply_chat_template([{"role": "user", "content": text}], add_generation_prompt=True,
                                   tokenize=False, enable_thinking=False)


def run(model, tok, prompts, temp, max_tokens, batch):
    sampler = make_sampler(temp=temp)
    outs = []
    try:
        from mlx_lm import batch_generate
        for i in range(0, len(prompts), batch):
            chunk = [tok.encode(chat(tok, p), add_special_tokens=False) for p in prompts[i:i + batch]]
            r = batch_generate(model, tok, chunk, max_tokens=max_tokens, sampler=sampler, verbose=False)
            outs += list(r.texts)
            print(f"  {len(outs)}/{len(prompts)}", flush=True)
    except Exception as e:  # older or changed mlx-lm: one at a time
        print("batch generation failed, going one at a time:", repr(e), flush=True)
        for p in prompts[len(outs):]:
            outs.append(generate(model, tok, chat(tok, p), max_tokens=max_tokens, sampler=sampler))
    return [re.sub(r"<think>.*?</think>", "", o, flags=re.S).strip().strip('"').strip() for o in outs]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("out")
    ap.add_argument("--notes", type=int, default=400)
    ap.add_argument("--teacher", default="mlx-community/Qwen3-8B-4bit")
    ap.add_argument("--batch", type=int, default=32)
    ap.add_argument("--minutes", type=float, default=60, help="stop starting new work after this long")
    ap.add_argument("--seed", type=int, default=11)
    ap.add_argument("--tasks", default="", help="comma list: only these rewrite tasks (and no spoken requests)")
    ap.add_argument("--show-drops", action="store_true", help="print every dropped output with its reason")
    a = ap.parse_args()
    global REWRITES
    if a.tasks:
        REWRITES = [t for t in a.tasks.split(",") if t in TASKS]
    rnd = random.Random(a.seed)
    t0 = time.time()
    model, tok = load(a.teacher)
    print(f"teacher loaded in {time.time() - t0:.0f}s", flush=True)
    kept, total, why, shown, tried, trimmed = 0, 0, {}, 0, {}, [0]
    with open(a.out, "w") as f:
        # Work in small rounds (notes, then their rewrites) and write as we go,
        # so a slow machine still leaves a usable set when time runs out.
        while total < a.notes * (len(REWRITES) + 1) and time.time() - t0 < a.minutes * 60:
            notes = run(model, tok, [note_prompt(rnd) for _ in range(a.batch)], 0.9, 260, a.batch)
            notes = [" ".join(n.split()) for n in notes]
            notes = [n for n in notes if 25 <= len(n.split()) <= 200 and not n.startswith(("Subject", "Dear", "#"))]
            jobs = [(n, t, None) for n in notes for t in REWRITES]
            if not a.tasks:
                jobs += [(n, "instruct", rnd.choice(spoken.TRAIN)) for n in notes]
            jobs = [(n, t, r, None, None) for n, t, r in jobs]
            for tries in range(3):
                last = tries == 2
                prompts = [rewrite_prompt(t, n, r and r[0], r and r[1], d, w) for n, t, r, d, w in jobs]
                outs = run(model, tok, prompts, 0.4 if tries == 0 else 0.6, 400, a.batch)
                retry = []
                for (n, t, r, _, _), o in zip(jobs, outs):
                    kind = r[1] if r else t
                    probs, bad = facts.check(n, o, kind), facts.shape(n, o, kind)
                    # A long summary often also drops a fact; the feedback on length
                    # fixes both, so send it back either way.
                    if bad in RETRY and not last:
                        retry.append((n, t, r, o, bad))
                        continue
                    if bad == "too long for a summary":
                        # The 4B teacher still runs long after two nudges, but its
                        # opening sentences usually carry the point: keep the first
                        # one or two if they pass the same length and fact checks.
                        for cut in trims(o):
                            if not facts.shape(n, cut, kind) and not facts.check(n, cut, kind):
                                o, probs, bad = cut, [], None
                                trimmed[0] += 1
                                break
                    total += 1
                    if (probs or bad) and a.show_drops:
                        print(f"xxx {t} try {tries + 1} ({bad or probs[0]}) {len(n.split())}->{len(o.split())} words\nIN : {n}\nOUT: {o}", flush=True)
                    if probs or bad:
                        k = t + ": " + (bad or " ".join(probs[0].split(" ")[:2]))
                        why[k] = why.get(k, 0) + 1
                        continue
                    kept += 1
                    tried[tries] = tried.get(tries, 0) + 1
                    user = spoken.user_text(r[0], n) if r else n
                    f.write(json.dumps({"messages": [{"role": "system", "content": TASKS[t]},
                                                     {"role": "user", "content": user},
                                                     {"role": "assistant", "content": o}],
                                        "task": t, "kind": kind, "note": n, "tries": tries + 1}) + "\n")
                    if shown < 12 or (a.show_drops and tries):
                        shown += 1
                        print(f"--- {t} {r[0] if r else ''} try {tries + 1}\nIN : {n}\nOUT: {o}", flush=True)
                print(f"  try {tries + 1}: {len(retry)} sent back with their draft", flush=True)
                jobs = retry
                if not jobs:
                    break
            f.flush()
            print(f"rewrites kept {kept} of {total} after {time.time() - t0:.0f}s", flush=True)
    print(f"done: kept {kept} of {total} ({trimmed[0]} summaries cut to their first sentences); kept on try 1/2/3: {tried}; dropped: {json.dumps(why, sort_keys=True)}")


if __name__ == "__main__":
    main()
