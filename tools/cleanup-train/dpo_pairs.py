"""Builds preference pairs for train.py --dpo: one prompt, a right answer and a
wrong one that makes a mistake the model really makes.

Cleanup mistakes (the right answer is always the cleanup target):
  drop-word     a real word left out (the mistake the word check has to repair)
  keep-cue      a cue word used as a real word ("actually", "mean") taken out
  over-cut      a list correction that also loses an item it should keep
  amount        a spoken amount turned into the wrong number
  untouched     fillers left in (so preferring short answers can't win by deleting less)
  false-start   the dropped phrase left in (fillers taken out)
  fs-wrong-half the dropped word kept and the real one cut ("and the, my boots" -> "and the boots")
  fs-over-cut   a look-alike (opening clause, quoted speech, tag question) cut as if it were a false start
Summary mistakes (the right answer is a short summary):
  long          the same summary with a sentence of the note added on
  reasons       a to-do summary that keeps every "because ..."
  missing       a to-do summary that leaves one task out

Usage: dpo_pairs.py DATA_DIR OUT.jsonl [--cleanup N] [--summaries N] [--seed S]
DATA_DIR is mix.py's output (train.jsonl with messages and task).
"""
import argparse, json, os, random, re, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gen_data as g  # noqa: E402

STOP = {"the", "a", "an", "and", "or", "to", "of", "in", "on", "at", "it", "is", "i", "you", "we", "that",
        "this", "for", "with", "be", "my", "your", "so", "but", "um", "uh", "like"}
CUES = {"actually", "mean", "no", "wait", "sorry", "like", "know", "really"}
NUMWORDS = set(g.ONES[1:] + g.TENS[2:] + ["hundred", "thousand", "dozen", "half"])


def words(s):
    return s.split()


def drop_one(text, rnd, prefer=None):
    """The text with one content word taken out, or None."""
    ws = words(text)
    idx = [i for i, w in enumerate(ws) if re.sub(r"\W", "", w).lower() not in STOP and len(re.sub(r"\W", "", w)) > 2]
    if prefer:
        pick = [i for i in idx if re.sub(r"\W", "", ws[i]).lower() in prefer]
        idx = pick or idx
    if len(ws) < 4 or not idx:
        return None
    i = rnd.choice(idx)
    tail = re.sub(r"^[\w'$%-]+", "", ws[i])  # keep the punctuation that followed the word
    out = ws[:i] + ws[i + 1:]
    if tail and i > 0:
        out[i - 1] += tail
    s = " ".join(out)
    return s[0].upper() + s[1:] if s else None


def wrong_amount(text, rnd):
    """The text with its first spoken number changed (seventy -> seven hundred, four -> forty)."""
    ws = words(text)
    for i, w in enumerate(ws):
        bare = re.sub(r"\W", "", w).lower()
        if bare in g.ONES[1:10]:
            new = g.TENS[g.ONES.index(bare)] if g.ONES.index(bare) > 1 else "ten"
        elif bare in g.TENS[2:]:
            new = g.ONES[g.TENS.index(bare)] + rnd.choice([" hundred", ""])
        else:
            continue
        ws[i] = w.replace(bare, new) if w.islower() else w.replace(bare.capitalize(), new.capitalize())
        return " ".join(ws)
    return None


def over_cut(src, tgt, rnd):
    """A list correction that also loses an item it should keep: drop one of the target's items."""
    m = re.match(r"^(.*?\b(?:need|Grab|Pick up|Add|forget)\b)\s(.*)\.$", tgt)
    if not m:
        return None
    items = re.split(r",\s(?:and\s)?|\sand\s", m.group(2))
    if len(items) < 2:
        return None
    items.pop(rnd.randrange(len(items)))
    rest = items[0] if len(items) == 1 else ", ".join(items[:-1]) + " and " + items[-1]
    return f"{m.group(1)} {rest}."


PAUSES = {"uh", "um", "no", "wait", "sorry", "actually", "i", "mean", "so"}


def wrong_half(src, tgt):
    """The cleaned text with the dropped words kept in place of the ones said instead, or None.
    'and the, my good boots' -> 'and the good boots'; 'Tell, uh, ask Priya' -> 'Tell Priya'."""
    sw, tw = src.split(), tgt.split()
    bare = lambda w: re.sub(r"[^\w']", "", w).lower()
    while sw and tw and bare(sw[0]) != bare(tw[0]) and bare(sw[0]) in {"um", "uh", "so"}:
        sw = sw[1:]
    i = 0
    while i < min(len(sw), len(tw)) and bare(sw[i]) == bare(tw[i]):
        i += 1
    j = i
    while j < len(sw) and (bare(sw[j]) != bare(tw[i]) if i < len(tw) else True):
        j += 1
    dropped = [w for w in sw[i:j] if bare(w) not in PAUSES]
    key = [bare(w) for w in dropped]
    if key in ([bare(w) for w in tw[i:i + len(key)]], [bare(w) for w in tw[max(0, i - len(key)):i]]):
        return None   # the same words said again: a repeat, not a swap
    # words said again at the restart ("Ask Marcus, ask Priya") belong to the kept part
    while dropped and i and len(dropped) > 1 and [bare(w) for w in dropped[-1:]] == [bare(w) for w in tw[i - 1:i]]:
        dropped = dropped[:-1]
    if not 1 <= len(dropped) <= 2 or i + len(dropped) > len(tw):
        return None
    dropped = [w.rstrip(",.") for w in dropped]
    if i == 0:
        dropped[0] = dropped[0][:1].upper() + dropped[0][1:]
    out = tw[:i] + dropped + tw[i + len(dropped):]
    if len(out) != len(tw) or any(bare(a) == bare(b) for a, b in zip(out, out[1:])):
        return None   # a plain repeat ("the, the contract") has no wrong half
    res = " ".join(out)
    return None if res == tgt else res


def todo_pair(rnd, system):
    picks = rnd.sample(g.TODO, rnd.randint(3, 4))
    people = rnd.sample(g.T_PEOPLE, 4)
    acts = []
    for i, (act, why) in enumerate(picks):
        f = {k: rnd.choice(v) for k, v in g.TODO_FILL.items()}
        acts.append((act.format(p=people[i], **f), why.format(why=rnd.choice(g.TODO_WHY))))
    note = rnd.choice(g.TODO_OPEN) + " "
    parts = [f"{a} {w}" for a, w in acts]
    note += ", ".join(parts[:-1]) + ", and oh, also " + parts[-1] + "."
    head = "Today's list: " if "today" in note else "To do: "

    def join(xs):
        if len(xs) == 2:
            return xs[0] + " and " + xs[1] + "."
        return ", ".join(xs[:-1]) + ", and " + xs[-1] + "."
    chosen = head + join([a for a, _ in acts])
    if rnd.random() < 0.5:
        rejected, kind = head + join(parts), "reasons"
    else:
        keep = list(acts)
        keep.pop(rnd.randrange(len(keep)))
        rejected, kind = head + join([a for a, _ in keep]), "missing"
    return {"messages": [{"role": "system", "content": system}, {"role": "user", "content": note}],
            "chosen": chosen, "rejected": rejected, "kind": "summary-" + kind}


def long_summary(row, rnd):
    note, summ = row["messages"][1]["content"], row["messages"][-1]["content"].strip()
    sents = [s.strip() for s in re.split(r"(?<=[.!?])\s+", note) if len(s.split()) >= 6]
    have = set(w.lower() for w in re.findall(r"\w+", summ))
    sents = [s for s in sents if len(set(w.lower() for w in re.findall(r"\w+", s)) - have) >= 4]
    if not sents:
        return None
    extra = rnd.choice(sents)
    extra = extra[0].upper() + extra[1:]
    return summ + " " + extra


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("data")
    ap.add_argument("out")
    ap.add_argument("--cleanup", type=int, default=1500)
    ap.add_argument("--summaries", type=int, default=500)
    ap.add_argument("--seed", type=int, default=11)
    ap.add_argument("--falsestart", type=int, default=0, help="extra false-start pairs (round 14)")
    a = ap.parse_args()
    rnd = random.Random(a.seed)
    rows = [json.loads(l) for l in open(os.path.join(a.data, "train.jsonl")) if l.strip()]
    clean = [r for r in rows if r.get("task", "cleanup") == "cleanup"]
    summ = [r for r in rows if r.get("kind", r.get("task")) == "summary"]
    tasks = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "tasks.json")))
    out, kinds = [], {}

    def add(messages, chosen, rejected, kind):
        if not rejected or rejected.strip() == chosen.strip():
            return
        out.append({"messages": messages, "chosen": chosen, "rejected": rejected, "kind": kind})
        kinds[kind] = kinds.get(kind, 0) + 1

    # Half the cleanup pairs come from the targeted cases, half from the general training rows.
    n_t = a.cleanup // 2
    while sum(v for k, v in kinds.items() if not k.startswith("summary")) < n_t:
        src, tgt, kind = g.targeted_example(rnd)
        msgs = [{"role": "system", "content": g.SYSTEM}, {"role": "user", "content": src}]
        if kind == "t-keep-cue":
            add(msgs, tgt, drop_one(tgt, rnd, prefer=CUES), "keep-cue")
        elif kind in ("t-list-drop", "t-list-swap", "t-list-count"):
            add(msgs, tgt, over_cut(src, tgt, rnd) or drop_one(tgt, rnd), "over-cut")
        elif kind in ("t-like-amount", "t-amount-fix"):
            if rnd.random() < 0.6:
                add(msgs, tgt, wrong_amount(tgt, rnd), "amount")
            else:
                add(msgs, tgt, drop_one(tgt, rnd), "drop-word")
        else:
            add(msgs, tgt, drop_one(tgt, rnd), "drop-word")
    rnd.shuffle(clean)
    for r in clean:
        if sum(v for k, v in kinds.items() if not k.startswith("summary")) >= a.cleanup:
            break
        src, tgt = r["messages"][1]["content"], r["messages"][-1]["content"]
        msgs = r["messages"][:-1]
        if src != tgt and rnd.random() < 0.2:
            add(msgs, tgt, src, "untouched")
        else:
            add(msgs, tgt, drop_one(tgt, rnd), "drop-word")

    # False starts: the restart kept whole is right; leaving the dropped phrase in is wrong,
    # and so is cutting a look-alike's opening words.
    n_fs = 0
    while n_fs < a.falsestart:
        src, tgt, kind = g.falsestart_example(rnd)
        msgs = [{"role": "system", "content": g.SYSTEM}, {"role": "user", "content": src}]
        if kind == "fs-keep":
            if ", " in tgt and rnd.random() < 0.8:
                cut = tgt.split(", ", 1)[1]
            else:
                sents = re.split(r"(?<=[.?!])\s+", tgt)
                cut = " ".join(sents[1:]) if len(sents) > 1 else drop_one(tgt, rnd)
            add(msgs, tgt, cut[0].upper() + cut[1:] if cut else None, "fs-over-cut")
        elif kind in ("fs-verb", "fs-name", "fs-poss", "fs-middle") and rnd.random() < 0.5 and wrong_half(src, tgt):
            add(msgs, tgt, wrong_half(src, tgt), "fs-wrong-half")
        elif rnd.random() < 0.75:
            kept = re.sub(r"^(?:Um|Uh|So),\s+", "", src)
            kept = re.sub(r",? (?:uh|um),", ",", kept)
            add(msgs, tgt, kept[0].upper() + kept[1:], "false-start")
        else:
            add(msgs, tgt, drop_one(tgt, rnd), "drop-word")
        n_fs += 1

    # Summaries: half from the teacher's tight summaries (made long), half to-do lists.
    rnd.shuffle(summ)
    for r in summ:
        if kinds.get("summary-long", 0) >= a.summaries // 2:
            break
        add(r["messages"][:-1], r["messages"][-1]["content"].strip(), long_summary(r, rnd), "summary-long")
    while sum(v for k, v in kinds.items() if k.startswith("summary")) < a.summaries:
        p = todo_pair(rnd, tasks["summary"])
        add(p["messages"], p["chosen"], p["rejected"], p["kind"])

    rnd.shuffle(out)
    with open(a.out, "w") as f:
        for p in out:
            f.write(json.dumps(p) + "\n")
    print("pairs:", len(out), dict(sorted(kinds.items())))
    for p in out[:8]:
        print("IN :", p["messages"][-1]["content"][:160])
        print(" + :", p["chosen"][:160])
        print(" - :", p["rejected"][:160], f"({p['kind']})")


if __name__ == "__main__":
    main()
