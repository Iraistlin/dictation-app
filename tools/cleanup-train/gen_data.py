"""Builds training examples for the dictation cleanup model.

Clean sentences come from SODA (allenai/soda, CC BY 4.0), a set of everyday
dialogues. Each example takes one clean utterance as the answer and adds the
kinds of noise people say out loud: um and uh, filler "like", "you know",
"I mean", repeated words and restarts, and corrections such as
"Tuesday, no, Wednesday". Every change is an insertion, so the answer is
always the original text and the model only ever learns to delete.

Utterances that already say "like", "you know", "I mean", "no", "sorry",
"actually" or "wait" as real words are kept as they are, so the model learns
when to leave those alone ("this is like that" stays).

Usage: gen_data.py OUT_DIR [--train N] [--valid N] [--seed S]
"""
import argparse, json, os, random, re, urllib.request

SYSTEM = ("Clean up this dictation. Remove filler words, repeated words, false starts "
          "and words the speaker corrected. Keep every other word exactly as it is.")

TREE = "https://huggingface.co/api/datasets/allenai/soda/tree/main?recursive=1"
FILE = "https://huggingface.co/datasets/allenai/soda/resolve/main/{}"

FILLERS = ["um", "uh", "umm", "uh", "um", "er", "hmm", "uhh"]
DAYS = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]
MONTHS = ["January", "February", "March", "April", "May", "June", "July", "August",
          "September", "October", "November", "December"]
NUMS = ["one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten",
        "eleven", "twelve", "twenty", "thirty", "fifty", "hundred"]
NAMES = ["Mark", "Mike", "Sarah", "Sara", "John", "Jon", "Emma", "Anna", "Chris", "Kris",
         "Dan", "Dave", "Lisa", "Laura", "Tom", "Tim", "Priya", "Maya", "Alex", "Max"]
FIX_WORDS = [", no, ", ", sorry, ", ", I mean ", ", I mean, ", ", actually, ", ", actually ",
             ", wait, ", ", no wait, ", " no, ", ", or rather "]
LIKE_BEFORE = {"so", "really", "totally", "super", "just", "literally", "kind", "sort",
               "all", "every", "half", "the", "a", "an", "way", "too", "very", "maybe",
               "basically", "always", "never", "completely", "freaking", "such"}
BE = {"is", "was", "were", "are", "it's", "that's", "he's", "she's", "we're", "they're", "i'm", "you're"}
REAL = re.compile(r"\b(like|likes|liked|you know|i mean|no|sorry|actually|wait|had had|that that)\b", re.I)
PREP = {"on", "at", "by", "in", "to", "for", "until", "from"}


def fetch_soda(cache_dir):
    """Download SODA's smallest data file (parquet or json lines) and return its utterances."""
    with urllib.request.urlopen(TREE, timeout=60) as r:
        tree = json.load(r)
    files = [t for t in tree if t.get("type") == "file" and t["path"].endswith((".parquet", ".jsonl", ".json"))
             and t.get("size", 0) > 1_000_000]
    print("SODA files:", [(t["path"], t.get("size")) for t in files])
    if not files:
        raise SystemExit("No data file found in allenai/soda")
    pick = min(files, key=lambda t: (not t["path"].endswith(".parquet"), t["size"]))
    os.makedirs(cache_dir, exist_ok=True)
    local = os.path.join(cache_dir, os.path.basename(pick["path"]))
    if not os.path.exists(local) or os.path.getsize(local) != pick["size"]:
        print("downloading", pick["path"], pick["size"])
        urllib.request.urlretrieve(FILE.format(pick["path"]), local)
    out = []
    if local.endswith(".parquet"):
        import pyarrow.parquet as pq
        for d in pq.read_table(local, columns=["dialogue"]).column("dialogue").to_pylist():
            out.extend(d or [])
    else:
        with open(local) as f:
            for line in f:
                line = line.strip()
                if line:
                    out.extend(json.loads(line).get("dialogue") or [])
    return out


def usable(u):
    w = u.split()
    if not (4 <= len(w) <= 45):
        return False
    if not re.fullmatch(r"[A-Za-z0-9 ,.'?!$%:;\-\"’]+", u):
        return False
    return u[0].isupper()


def low_first(s):
    if not s or s == "I" or s.startswith("I ") or s.startswith("I'"):
        return s
    return s[0].lower() + s[1:]


def ins_filler(ws, rnd):
    f = rnd.choice(FILLERS)
    if rnd.random() < 0.35:
        ws[0] = low_first(ws[0]) if len(ws[0]) > 1 or ws[0] != "I" else ws[0]
        ws.insert(0, f.capitalize() + ("," if rnd.random() < 0.7 else ""))
    else:
        i = rnd.randrange(1, len(ws))
        if ws[i - 1][-1] in ".?!":
            return False
        ws.insert(i, (f + ",") if rnd.random() < 0.5 else f)
        if rnd.random() < 0.5 and not ws[i - 1].endswith(","):
            ws[i - 1] += ","
    return True


def ins_like(ws, rnd):
    spots = [i for i in range(1, len(ws)) if ws[i].lower().strip(",.") in LIKE_BEFORE
             and ws[i - 1][-1] not in ".?!" and ws[i - 1].lower().strip(",") not in {"like", "feel", "looks", "sounds", "would", "something", "just"}]
    spots += [i for i in range(1, len(ws)) if ws[i - 1].lower().strip(",") in BE and ws[i - 1][-1] not in ".?!,"]
    if not spots:
        if rnd.random() < 0.5 and len(ws) > 2:
            ws[0] = low_first(ws[0])
            ws.insert(0, "Like,")
            return True
        return False
    i = rnd.choice(spots)
    # "is like a dream" and "like the" can be real comparisons, so the filler
    # version always gets its commas there ("it was, like, the best").
    risky = ws[i].lower().strip(",.") in {"a", "an", "the"} or ws[i - 1].lower().strip(",") in BE
    if risky or rnd.random() < 0.5:
        if not ws[i - 1].endswith(","):
            ws[i - 1] += ","
        ws.insert(i, "like,")
    else:
        ws.insert(i, "like")
    return True


def ins_you_know(ws, rnd):
    r = rnd.random()
    if r < 0.3:
        ws[0] = low_first(ws[0])
        ws.insert(0, "You know,")
    elif r < 0.6 and ws[-1][-1] in ".!":
        ws[-1] = ws[-1][:-1] + ","
        ws += ["you", "know" + ("." if rnd.random() < 0.8 else "?")]
    else:
        i = rnd.randrange(1, len(ws))
        if ws[i - 1][-1] in ".?!":
            return False
        if not ws[i - 1].endswith(","):
            ws[i - 1] += ","
        ws[i:i] = ["you", "know,"]
    return True


def ins_i_mean(ws, rnd):
    if rnd.random() < 0.7:
        ws[0] = low_first(ws[0])
        ws[0:0] = ["I", "mean,"]
    else:
        i = rnd.randrange(1, len(ws))
        if ws[i - 1][-1] in ".?!" or not ws[i - 1].endswith(","):
            return False
        ws[i:i] = ["I", "mean,"]
    return True


def ins_repeat(ws, rnd):
    if rnd.random() < 0.5:
        i = rnd.randrange(0, len(ws))
        w = ws[i]
        if not re.fullmatch(r"[A-Za-z']+", w) or w.lower() in {"that", "had", "bye", "very", "so", "no", "really"}:
            return False
        ws.insert(i, w if rnd.random() < 0.6 else w + ",")
        if i == 0 and len(ws) > 1:
            ws[1] = w if w == "I" else w.lower()
        return True
    # restart: "we should, we should leave"
    starts = [0] + [i + 1 for i, w in enumerate(ws[:-2]) if w.endswith(",")]
    i = rnd.choice(starts)
    n = rnd.randint(1, 3)
    seg = ws[i:i + n]
    if len(seg) < n or any(not re.fullmatch(r"[A-Za-z']+", w) for w in seg):
        return False
    copy = seg[:-1] + [seg[-1] + ","]
    ws[i:i] = copy
    if i == 0:
        ws[n] = low_first(ws[n])
    return True


def wrong(tok, rnd):
    core = tok.strip(",.?!")
    for group in (DAYS, MONTHS, NUMS, NAMES):
        if core in group or core.lower() in [g.lower() for g in group]:
            return rnd.choice([g for g in group if g.lower() != core.lower()])
    if re.fullmatch(r"\d+", core):
        v = int(core)
        return str(max(0, v + rnd.choice([-2, -1, 1, 2, 5, 10])))
    if re.fullmatch(r"\d+(am|pm)", core):
        v = int(core[:-2])
        return str((v % 12) + 1) + core[-2:]
    if re.fullmatch(r"\$\d+", core):
        return "$" + str(int(core[1:]) + rnd.choice([5, 10, -5, 20]))
    return None


def ins_correction(ws, rnd):
    spots = [i for i, w in enumerate(ws) if wrong(w, random.Random(0)) is not None and i > 0]
    if not spots:
        return False
    i = rnd.choice(spots)
    bad = wrong(ws[i], rnd)
    if bad is None:
        return False
    fix = rnd.choice(FIX_WORDS)
    lead = []
    if ws[i - 1].lower() in PREP and rnd.random() < 0.6:
        i -= 1
        lead = [ws[i]]
    phrase = " ".join(lead + [bad]) + fix
    ws[i:i] = phrase.split()
    return True


NOISE = [(ins_filler, 3), (ins_like, 3), (ins_you_know, 1.5), (ins_i_mean, 1),
         (ins_repeat, 2), (ins_correction, 2)]


def noisy(u, rnd, k):
    ws = u.split()
    done = []
    for _ in range(k * 4):
        if len(done) >= k:
            break
        fn = rnd.choices([f for f, _ in NOISE], [w for _, w in NOISE])[0]
        if fn is ins_correction and "correction" in done:
            continue
        trial = list(ws)
        try:
            ok = fn(trial, rnd)
        except (IndexError, ValueError):
            ok = False
        if ok:
            ws = trial
            done.append(fn.__name__[4:])
    return " ".join(ws), done


QUOTE_LEADS = ["And then she was like,", "So he was like,", "My mom was like,", "And I was like,",
               "Then they were like,"]


def build(utts, n, rnd):
    out, kinds = [], {}
    for u in utts:
        if len(out) >= n:
            break
        u = u.replace("’", "'").strip()
        has_real = bool(REAL.search(u))
        r = rnd.random()
        if r < 0.03 and u.endswith((".", "!")) and len(u.split()) < 14:
            # a reported quote: "was like," stays
            src = rnd.choice(QUOTE_LEADS) + " " + low_first(u)
            out.append((src, src)); kinds["quote-keep"] = kinds.get("quote-keep", 0) + 1
            continue
        if r < (0.45 if has_real else 0.2):
            out.append((u, u)); kinds["keep" + ("-real" if has_real else "")] = kinds.get("keep" + ("-real" if has_real else ""), 0) + 1
            continue
        src, done = noisy(u, rnd, rnd.choices([1, 2, 3], [5, 3, 1])[0])
        if not done:
            continue
        for d in done:
            kinds[d] = kinds.get(d, 0) + 1
        if has_real:
            kinds["mixed-real"] = kinds.get("mixed-real", 0) + 1
        out.append((src, u))
    return out, kinds


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("out")
    ap.add_argument("--train", type=int, default=4000)
    ap.add_argument("--valid", type=int, default=200)
    ap.add_argument("--seed", type=int, default=7)
    a = ap.parse_args()
    rnd = random.Random(a.seed)
    utts = fetch_soda(os.path.expanduser("~/.cache/soda"))
    rnd.shuffle(utts)
    utts = [u for u in utts[:60000] if usable(u)]
    # favor utterances that use the tricky words as real words, so the model sees them often
    real = [u for u in utts if REAL.search(u)]
    rest = [u for u in utts if not REAL.search(u)]
    print(f"utterances: {len(utts)} usable, {len(real)} with real like/you know/no/etc")
    rnd.shuffle(real); rnd.shuffle(rest)
    pool = real + rest
    rnd.shuffle(pool)
    held = set()
    eval_path = os.path.join(os.path.dirname(__file__), "..", "..", "testdata", "cleanup-eval", "cases.txt")
    if os.path.exists(eval_path):
        held = {l[4:].strip().lower() for l in open(eval_path) if l.startswith("in: ")}
    pool = [u for u in pool if u.lower() not in held]
    pairs, kinds = build(pool, a.train + a.valid, rnd)
    print("examples:", len(pairs), "by kind:", json.dumps(kinds, sort_keys=True))
    if len(pairs) < a.train // 2:
        raise SystemExit("Too few examples; stopping before training")
    os.makedirs(a.out, exist_ok=True)
    for name, chunk in (("train", pairs[a.valid:]), ("valid", pairs[:a.valid])):
        with open(os.path.join(a.out, name + ".jsonl"), "w") as f:
            for src, tgt in chunk:
                f.write(json.dumps({"messages": [{"role": "system", "content": SYSTEM},
                                                 {"role": "user", "content": src},
                                                 {"role": "assistant", "content": tgt}]}) + "\n")
    for src, tgt in pairs[:12]:
        print("IN :", src); print("OUT:", tgt); print()


if __name__ == "__main__":
    main()
