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

SYSTEM = ("Clean up this dictation. Remove filler words, repeated words, false starts and words "
          "the speaker corrected. Fix punctuation and capitals, write money, times, dates and "
          "percentages in digits, and put spoken lists on separate lines. Keep every other word "
          "and every line break exactly as they are.")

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


FALSE_LEADS = ["I was going to", "So what I", "The thing is", "We should", "I think we", "Can you",
               "My plan was", "What if we", "I wanted to", "It's kind of"]


def ins_false_start(ws, rnd):
    lead = rnd.choice(FALSE_LEADS).split()
    if [w.lower() for w in lead] == [w.lower().strip(",") for w in ws[:len(lead)]]:
        return False
    ws[0] = low_first(ws[0])
    if rnd.random() < 0.5:
        ws[0:0] = lead[:-1] + [lead[-1] + ","] + (["actually"] if rnd.random() < 0.3 else [])
    else:
        ws[0:0] = lead[:-1] + [lead[-1] + "...", ]
    return True


SWAPS = [("left", "right"), ("up", "down"), ("open", "close"), ("before", "after"), ("more", "less"),
         ("yesterday", "tomorrow"), ("morning", "evening"), ("his", "her"), ("buy", "sell"), ("in", "out"),
         ("first", "last"), ("big", "small"), ("hot", "cold"), ("early", "late"), ("this", "next"),
         ("red", "blue"), ("lunch", "dinner"), ("car", "truck"), ("email", "text"), ("call", "text"),
         ("week", "month"), ("today", "tonight"), ("upstairs", "downstairs"), ("north", "south")]
SWAP = {a: b for a, b in SWAPS} | {b: a for a, b in SWAPS}


def ins_phrase_correction(ws, rnd):
    """'Turn left on Main, wait, turn right on Main': a wrong phrase, a fix word, the real phrase."""
    spots = [i for i, w in enumerate(ws) if w.lower().strip(",.?!") in SWAP or wrong(w, random.Random(0))]
    if not spots:
        return False
    i = rnd.choice(spots)
    start = max(0, i - rnd.randint(0, 3))
    while start < i and ws[start - 1][-1:] not in ",.?!" and start > 0 and rnd.random() < 0.3:
        start -= 1
    end = i + 1 + rnd.randint(0, 2)
    seg = ws[start:end]
    if any(w[-1:] in ".?!" for w in seg[:-1]):
        return False
    core = ws[i].strip(",.?!")
    bad = SWAP.get(core.lower()) or wrong(ws[i], rnd)
    if not bad:
        return False
    if core[:1].isupper():
        bad = bad[:1].upper() + bad[1:]
    wrong_seg = [w.rstrip(",.?!") for w in seg]
    wrong_seg[i - start] = bad
    fix = rnd.choice(["no", "sorry", "wait", "I mean", "actually", "no wait", "oops"])
    wrong_seg[-1] += ","
    ins = wrong_seg + (fix + ",").split()
    if start == 0:
        ws[0] = low_first(ws[0])
    ws[start:start] = ins
    return True


NOISE = [(ins_phrase_correction, 1.5), (ins_false_start, 0.8), (ins_filler, 3), (ins_like, 3), (ins_you_know, 1.5), (ins_i_mean, 1),
         (ins_repeat, 2), (ins_correction, 2)]


def noisy(u, rnd, k):
    ws = u.split()
    done = []
    for _ in range(k * 4):
        if len(done) >= k:
            break
        fn = rnd.choices([f for f, _ in NOISE], [w for _, w in NOISE])[0]
        if fn in (ins_correction, ins_phrase_correction) and ({"correction", "phrase_correction"} & set(done)):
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


def damage(src, rnd):
    """What a speech model's punctuation and capitals can look like on a bad day."""
    r = rnd.random()
    if r < 0.4:   # no punctuation at all
        out = re.sub(r"[.,!?;:]+(?=\s|$)", "", src)
        out = out[0].lower() + out[1:] if not out.startswith(("I ", "I'")) else out
        return re.sub(r"\s+", " ", out).strip(), "no-punct"
    if r < 0.6:   # periods for question marks
        if "?" in src:
            return src.replace("?", "." if rnd.random() < 0.6 else ""), "question"
        return None, None
    if r < 0.8:   # lower case everywhere
        out = re.sub(r"\b[A-Z][a-z]*\b", lambda m: m.group(0).lower(), src)
        return out, "lower"
    # glued sentences: drop the period and capital between sentences
    out = re.sub(r"([a-z])\. ([A-Z])", lambda m: m.group(1) + " " + m.group(2).lower(), src)
    return (out, "run-on") if out != src else (None, None)


QUOTE_LEADS = ["And then she was like,", "So he was like,", "My mom was like,", "And I was like,",
               "Then they were like,"]


ONES = "zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen".split()
TENS = "_ _ twenty thirty forty fifty sixty seventy eighty ninety".split()
ORDS = {1: "first", 2: "second", 3: "third", 5: "fifth", 8: "eighth", 9: "ninth", 12: "twelfth"}


def say(n):
    """Speaks a whole number the way people dictate it."""
    if n < 20:
        return ONES[n]
    if n < 100:
        return TENS[n // 10] + ("" if n % 10 == 0 else " " + ONES[n % 10])
    if n < 1000:
        return ONES[n // 100] + " hundred" + ("" if n % 100 == 0 else " " + say(n % 100))
    if n < 1_000_000:
        return say(n // 1000) + " thousand" + ("" if n % 1000 == 0 else " " + say(n % 1000))
    return say(n // 1_000_000) + " million" + ("" if n % 1_000_000 == 0 else " " + say(n % 1_000_000))


def say_ord(n):
    if n in ORDS:
        return ORDS[n]
    if n < 20:
        w = ONES[n]
        return w + "th"
    if n % 10 == 0:
        return TENS[n // 10][:-1] + "ieth"
    return TENS[n // 10] + " " + say_ord(n % 10)


def ordinal(n):
    return f"{n}{'th' if 10 <= n % 100 <= 20 else {1: 'st', 2: 'nd', 3: 'rd'}.get(n % 10, 'th')}"


NUM_TEMPLATES = [
    ("The tickets were {money} each.", "money"), ("I paid {money} for the repair.", "money"),
    ("Can you send me {money} for the gas?", "money"), ("Rent goes up to {money} next month.", "money"),
    ("The total came to {money} with tip.", "money"), ("It sold for {bigmoney}.", "bigmoney"),
    ("They offered {bigmoney} for the house.", "bigmoney"), ("Let's meet at {time}.", "time"),
    ("The flight leaves at {time} tomorrow.", "time"), ("Can we push the call to {time}?", "time"),
    ("Dinner is at {time} on {day}.", "time"), ("The deadline is {month} {date}.", "date"),
    ("Her birthday is on {month} {date}.", "date"), ("We move out on {month} {date}.", "date"),
    ("Sales went up {pct} last quarter.", "pct"), ("The battery is at {pct}.", "pct"),
    ("Only {pct} of people replied.", "pct"), ("We need {count} chairs for the party.", "count"),
    ("There were {count} people in line.", "count"), ("I ran {count} miles this week.", "count"),
    ("I have {small} kids and {small} dog.", "small"), ("Give me {small} minutes.", "small"),
    ("Room {room} is on the {floor} floor.", "room"), ("The meeting is in {year}.", "year"),
]
DAYS_ = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]


def number_example(rnd):
    tpl, kind = rnd.choice(NUM_TEMPLATES)
    said, written = tpl, tpl
    def sub(field, s_val, w_val):
        nonlocal said, written
        said = said.replace("{" + field + "}", s_val, 1)
        written = written.replace("{" + field + "}", w_val, 1)
    if kind == "money":
        v = rnd.choice([5, 12, 20, 25, 40, 45, 60, 75, 80, 99, 120, 150, 250, 300, 1200, 2500])
        cents = rnd.random() < 0.2
        c = rnd.choice([25, 50, 99, 15]) if cents else 0
        s_val = say(v) + " dollars" + (f" and {say(c)} cents" if cents else "")
        w_val = f"${v:,}" + (f".{c:02d}" if cents else "")
        sub("money", s_val, w_val)
    elif kind == "bigmoney":
        v = rnd.choice([150, 275, 320, 450, 525, 610, 890]) * 1000
        sub("bigmoney", say(v) + " dollars", f"${v:,}")
    elif kind == "time":
        h = rnd.randint(1, 12); m = rnd.choice([0, 0, 15, 30, 45, 20, 10])
        ap = rnd.choice(["am", "pm", "PM", "AM", ""])
        s_val = say(h) + ("" if m == 0 else (" oh " + say(m) if m < 10 else " " + say(m))) + (" " + ap.lower() if ap else (" o'clock" if m == 0 else ""))
        w_ap = {"am": " AM", "pm": " PM", "AM": " AM", "PM": " PM", "": ""}[ap]
        w_val = (f"{h}:{m:02d}" if m else (f"{h}" if ap else f"{h} o'clock")) + w_ap
        sub("time", s_val, w_val)
        d = rnd.choice(DAYS_); said = said.replace("{day}", d); written = written.replace("{day}", d)
    elif kind == "date":
        mo = rnd.choice(MONTHS); d = rnd.randint(1, 30)
        sub("month", mo, mo)
        sub("date", say_ord(d), ordinal(d) if rnd.random() < 0.5 else str(d))
    elif kind == "pct":
        v = rnd.choice([3, 8, 12, 15, 20, 35, 40, 64, 80, 95])
        sub("pct", say(v) + " percent", f"{v}%")
    elif kind == "count":
        v = rnd.choice([12, 15, 20, 24, 30, 45, 50, 60, 100, 150])
        sub("count", say(v), str(v))
    elif kind == "small":
        for _ in range(2):
            v = rnd.randint(1, 9); sub("small", say(v), say(v))
    elif kind == "room":
        v = rnd.choice([204, 310, 415, 512, 118]); sub("room", say(v // 100) + " " + say(v % 100) if v % 100 >= 10 else say(v), str(v))
        f = rnd.randint(1, 9); sub("floor", say_ord(f), say_ord(f))
    elif kind == "year":
        y = rnd.choice([2027, 2028, 2030]); sub("year", "twenty " + say(y % 100), str(y))
    if rnd.random() < 0.4:
        said = said.rstrip(".?")
    return said, written


LIST_LEADS = ["Things to pack", "Here's the plan", "Shopping list", "For the trip we need", "My goals this week are",
              "Steps for setup", "Agenda for Monday", "Before we leave", "To do today", "The options are"]
LIST_ITEMS = ["passport", "charger", "sunscreen", "book the hall", "send invites", "order the cake", "eggs",
              "milk", "bread", "call the bank", "renew my license", "clean the garage", "review the budget",
              "update the website", "email Priya", "water the plants", "pick up the dry cleaning",
              "finish the report", "back up my laptop", "buy a birthday gift", "pay the electric bill",
              "schedule a dentist visit", "walk the dog", "fix the leaky faucet"]


def list_example(rnd):
    lead = rnd.choice(LIST_LEADS)
    items = rnd.sample(LIST_ITEMS, rnd.randint(2, 5))
    style = rnd.choice(["num", "ord", "num"])
    marks = [say(i + 1) if style == "num" else say_ord(i + 1) for i in range(len(items))]
    said = lead + " " + " ".join(f"{m} {it}" for m, it in zip(marks, items))
    if rnd.random() < 0.3:
        said = said.replace(" two ", ", two ", 1)
    written = lead + ":\n" + "\n".join(f"{i + 1}. {it[0].upper() + it[1:]}" for i, it in enumerate(items))
    return said, written


KEEP_TEMPLATES = [
    "By then they had had {n} meetings about it.", "She had had enough of the noise.",
    "I know that that sounds strange.", "He said that that plan was fine.", "Say bye bye to grandma.",
    "It was very very cold this morning.", "The movie was so so, honestly.", "No no, keep the blue one.",
    "I mean it, you did a great job.", "What I mean is that we need more time.",
    "Do you know what I mean?", "You know the answer better than I do.", "Let me know if you need anything.",
    "It looks like rain.", "I feel like we should wait.", "Something like that would work.",
    "I would like the soup, please.", "They like the new office.", "Bring snacks like chips and fruit.",
    "Wait for me by the door.", "Sorry I missed your call.", "I actually enjoyed the lecture.",
    "There is no milk left.", "Knock knock, who's there?", "We walked and walked until sunset.",
    "Do you know if {name} is coming?", "{name} was like, just send it already.", "Well, well, look who's here.",
]


def keep_example(rnd):
    t = rnd.choice(KEEP_TEMPLATES)
    t = t.replace("{n}", rnd.choice(["two", "three", "four"])).replace("{name}", rnd.choice(NAMES))
    src = t
    if rnd.random() < 0.3:
        src, _ = damage(t, rnd)
        src = src or t
    return src, t


# Round 10: targeted cases for the smart-cleanup misses that survived rounds 7-9.
# Every sentence is built from these parts, none copied from the eval sets.
SUBJ = ["The drive", "The show", "My shift", "The flight", "His speech", "The wait", "The hike", "Our call"]
QTY = ["two hours long", "four miles away", "half over", "almost done", "nearly empty", "about done",
       "twenty minutes late", "completely sold out", "barely started", "over by then"]
LIKE_VERB = [("I slept like, {q}.", "I slept {q}.", ["five hours", "maybe four hours", "almost all day"]),
             ("We drove like, {q}.", "We drove {q}.", ["six hours straight", "halfway there", "most of the night"]),
             ("It took like, {q}.", "It took {q}.", ["a whole week", "three tries", "forever"]),
             ("There were like, {q}.", "There were {q}.", ["fifty people there", "a hundred cars", "nine of us"])]
COMPARE = ["{a} is like {b}.", "{a} looks just like {b}.", "{a} sounds like {b}.", "{a} is a lot like {b}.",
           "{a} feels like {b}.", "{a} was like {b}, only louder."]
PAIRS = [("This laptop", "my old one"), ("The new office", "a library"), ("His voice", "his brother's"),
         ("That song", "the one from last summer"), ("The sequel", "the original"), ("This sauce", "my grandma's"),
         ("The kitchen", "an oven today"), ("Her plan", "ours")]
TELL = ["Tell {n} {c}.", "Remind {n} {c}.", "Ask {n} if {c}.", "Let {n} know {c}."]
CLAUSES = ["the movers come on {d}", "we land in {p} on {d}", "the dentist moved to {d}",
           "dinner is in {p} on {d}", "the package went to {p}"]
CITY = ["Denver", "Austin", "Boston", "Seattle", "Phoenix", "Dallas", "Atlanta", "Portland"]
CASUAL = ["Lol {x}", "Haha {x}", "Omg {x}", "Lmao {x}", "lol {x}", "haha {x}"]
CASUAL_X = ["that's so true", "yes please, see you there", "same, I'm exhausted", "ok see you in a bit",
            "you're the best", "no rush, whenever works"]
JOIN = [("the {s} is ready", "so", "we can eat"), ("it started raining", "so", "we stayed in"),
        ("the shop was closed", "but", "the bakery was open"), ("I called twice", "but", "nobody picked up"),
        ("the bus was late", "so", "I walked"), ("we finished early", "and", "everyone went home")]


# Round 11: round 10 learned to cut whole openings ("We could, you know, just
# order pizza" lost "We could"; "I mean it, you did great" lost "mean it, you").
# These keep the opening and drop only the filler, or keep everything.
LEADS = ["We could", "We should", "I think we should", "You could", "They might", "I guess we can",
         "Maybe we should", "I was going to", "We might"]
TAILS = ["just take the train", "head out after lunch", "ask the landlord first", "skip the meeting",
         "wait until the weekend", "call the store", "split the bill", "bring the dog along"]
REAL_LEADS = ["I mean it, {x}.", "You know more about {t} than I do.", "I think {c}.", "We should {v}.",
              "You know what, {v2}.", "I guess {c}.", "Do you know if {c}?"]
REAL_X = ["thank you for coming", "you were a huge help", "this is the best one yet", "I'm proud of you"]
REAL_T = ["cars", "taxes", "gardening", "this game", "the old house", "wine"]
REAL_C = ["the store closes early today", "I left my wallet in the car", "she already paid", "the bus is late again"]
REAL_V = ["leave before it rains", "book the table now", "check the mail first", "call your sister back"]
REAL_V2 = ["let's just order in", "I'll drive", "forget the receipt", "we can do it tomorrow"]


def keep_opening_example(rnd):
    k = rnd.random()
    if k < 0.5:   # filler in the middle: the words before it stay
        lead, tail = rnd.choice(LEADS), rnd.choice(TAILS)
        fill = rnd.choice(["you know,", "I mean,", "like,", "uh,", "um,"])
        t = f"{lead} {tail}."
        return f"{lead}, {fill} {tail}.", t, "hard-keep-opening"
    t = rnd.choice(REAL_LEADS).format(x=rnd.choice(REAL_X), t=rnd.choice(REAL_T), c=rnd.choice(REAL_C),
                                      v=rnd.choice(REAL_V), v2=rnd.choice(REAL_V2))
    src = t
    if rnd.random() < 0.4:   # the speech model's caps and punctuation are gone, the words stay
        src = re.sub(r"[.,!?]", "", t).lower()
    return src, t, "hard-keep-real"


def hard_example(rnd):
    if rnd.random() < KEEP_OPENING_SHARE:
        return keep_opening_example(rnd)
    k = rnd.random()
    if k < 0.22:   # filler "like," before an amount or degree: drop it
        if rnd.random() < 0.5:
            q = rnd.choice(QTY); s = rnd.choice(SUBJ)
            be = "was" if rnd.random() < 0.7 else "is"
            return f"{s} {be} like, {q}.", f"{s} {be} {q}.", "hard-like-amount"
        src, tgt, qs = rnd.choice(LIKE_VERB); q = rnd.choice(qs)
        return src.format(q=q), tgt.format(q=q), "hard-like-amount"
    if k < 0.44:   # "like" as a comparison, no commas: keep every word
        a, b = rnd.choice(PAIRS)
        t = rnd.choice(COMPARE).format(a=a, b=b)
        src = t if rnd.random() < 0.7 else t[0] + t[1:].lower().rstrip(".")
        return src, t, "hard-like-compare"
    if k < 0.62:   # names and places after a verb: capitals, no added comma
        d = rnd.choice(DAYS)
        c = rnd.choice(CLAUSES).format(d=d, p=rnd.choice(CITY))
        t = rnd.choice(TELL).format(n=rnd.choice(NAMES), c=c)
        src = re.sub(r"\b[A-Z][a-z]+\b", lambda m: m.group(0).lower(), t)
        src = src[0].upper() + src[1:] if rnd.random() < 0.5 else src
        return src, t, "hard-names"
    if k < 0.78:   # casual messages: leave the style alone, add no period
        t = rnd.choice(CASUAL).format(x=rnd.choice(CASUAL_X))
        return t, t, "hard-casual"
    a, j, b = rnd.choice(JOIN)
    a = a.format(s=rnd.choice(["soup", "pizza", "rice", "bread"]))
    t = a[0].upper() + a[1:] + ("," if j != "and" else "") + f" {j} {b}."
    return f"{a} {j} {b}", t, "hard-run-on"


def multiline_example(utts, rnd):
    """Text that already has line breaks from voice commands: the breaks must stay."""
    parts = rnd.sample(utts, rnd.randint(2, 3))
    joints = [rnd.choice(["\n", "\n\n"]) for _ in parts[1:]]
    tgt = parts[0] + "".join(j + p for j, p in zip(joints, parts[1:]))
    noisy_parts = [noisy(p, rnd, 1)[0] if rnd.random() < 0.6 else p for p in parts]
    src = noisy_parts[0] + "".join(j + p for j, p in zip(joints, noisy_parts[1:]))
    return src, tgt


# Round 13 (Dec 17): targeted cases for what still slipped past the round 8/10/11
# blend on held-out sets: "like" before an amount (the model wrote "$4,000" for
# "like four hundred dollars"), corrections inside lists and of an amount, false
# starts that restart as a question, cue words used as real words, and repeats.
# Numbers stay as spoken words in the answer, so the model learns to copy them.
T_ITEMS = ["paper towels", "dish soap", "lemons", "coffee filters", "trash bags", "a birthday card",
           "printer ink", "frozen peas", "oat milk", "light bulbs", "dog treats", "rice", "sponges",
           "a phone charger", "shampoo", "apples", "tortillas", "cough drops"]
T_PEOPLE = ["Maya", "Omar", "Lena", "Theo", "Rosa", "Kenji", "Hana", "Felix", "Nadia", "Victor", "Iris", "Ravi"]
T_AMOUNTS = [  # (subject, verbs, unit, low, high): each subject with amounts that fit it
    ("The bill", ["was", "came to"], "dollars", 20, 900), ("The repair", ["was", "cost"], "bucks", 40, 900),
    ("The ride over", ["took", "was"], "minutes", 10, 59), ("The line", ["was", "took"], "minutes", 5, 50),
    ("My commute", ["is", "takes"], "minutes", 10, 90), ("The quote", ["was", "came in at"], "dollars", 100, 900),
    ("The meeting", ["ran", "went"], "minutes", 20, 90), ("The crowd", ["was", "had"], "people", 30, 400),
    ("The report", ["is", "runs"], "pages", 5, 80), ("It", ["was", "got up to"], "degrees", 40, 110),
    ("My inbox", ["has", "is at"], "emails", 20, 300), ("The drive", ["took", "was"], "hours", 2, 12),
    ("The hike", ["was", "ended up"], "miles", 3, 20), ("Parking", ["was", "cost"], "bucks", 5, 60)]
T_LEAD = ["Um, ", "Uh, ", "So, ", "", "", ""]
T_CUES = ["no wait,", "sorry,", "I mean", "actually,", "wait, no,", "or rather,"]
T_INTROS = ["Grab", "Pick up", "We still need", "Add", "Don't forget"]
T_Q = [("Did you, have you {vp}?", "Have you {vp}?"),
       ("Can you, could you {vp}?", "Could you {vp}?"),
       ("Are we, should we {vp}?", "Should we {vp}?"),
       ("Is it, do you think it's {adj}?", "Do you think it's {adj}?"),
       ("Who's, who is {vping}?", "Who is {vping}?"),
       ("How long does, how long did the {np} take?", "How long did the {np} take?"),
       ("Where are the, where did you leave the {obj}?", "Where did you leave the {obj}?")]
T_VP = ["called the insurance company", "paid the water bill", "booked the movers", "fed the cat",
        "checked the mail", "watered the plants", "signed the permission slip", "charged the camera"]
T_VP2 = ["send me the photos", "pick up the cake", "move the car", "look at the sink", "print two copies"]
T_SVP = ["cancel the dinner", "order more paper", "push the trip back", "tell the neighbors", "fix the gate"]
T_ADJ = ["too late to call", "going to rain", "worth fixing", "too cold for the beach"]
T_VPING = ["driving tomorrow", "bringing the chairs", "watching the kids", "handling the deposit"]
T_NP = ["oil change", "inspection", "haircut", "flight", "install"]
T_OBJ = ["garage remote", "spare batteries", "good scissors", "car keys", "ladder"]
T_STATE = [("The, my {np} is {x}.", "My {np} is {x}."), ("A, the {np} is {x}.", "The {np} is {x}."),
           ("We need to, let's {v}.", "Let's {v}."), ("I was going to, I'll {v} tonight.", "I'll {v} tonight."),
           ("It's, it was {x}.", "It was {x}.")]
T_SNP = ["sink", "laptop", "back tire", "phone screen", "kitchen light"]
T_SX = ["leaking again", "acting up", "finally fixed", "out of warranty"]
T_KEEP = ["The {np} is actually {x}.", "No, I haven't {vp} yet.", "We'll wait for {p} before we {v}.",
          "I'd rather {v} than wait.", "Make sure {p} gets the {obj}.", "Sorry I missed your call, I was {vping}.",
          "Actually, that works for me.", "No worries, {p} already {vp}.", "I mean every word of it.",
          "We can wait until {p} gets back.", "I knew that that {np} was {x}.", "She said that that {np} is {x}."]
T_REP = [("I need to, I need to {v}.", "I need to {v}."), ("Can you, can you {v}?", "Can you {v}?"),
         ("We should we should {v}.", "We should {v}."), ("Did you get the the {obj}?", "Did you get the {obj}?"),
         ("It was really, really {x}.", "It was really, really {x}.")]
T_DOZEN = ["eggs", "donuts", "bagels", "roses", "cupcakes"]


def _amount(rnd):
    subj, verbs, unit, lo, hi = rnd.choice(T_AMOUNTS)
    n = rnd.randint(lo, hi)
    if n > 100:
        n -= n % 10
    s = say(n)
    if unit in ("hours", "miles") and rnd.random() < 0.3:
        s += " and a half"
    return subj, rnd.choice(verbs), f"{s} {unit}"


def targeted_example(rnd):
    k = rnd.random()
    lead = rnd.choice(T_LEAD)
    if k < 0.24:   # filler "like" before an amount: drop it, keep the spoken number as it was said
        subj, verb, amt = _amount(rnd)
        comma = rnd.choice(["", ","])
        src = f"{lead}{subj if not lead else subj[0].lower() + subj[1:]} {verb}{comma} like{comma} {amt}."
        if rnd.random() < 0.3:
            src = src.rstrip(".") + f", which is {rnd.choice(['a lot', 'fine', 'way more than last time', 'normal'])}."
            return src, f"{subj} {verb} {amt}, " + src.rsplit(', which is ', 1)[1].join(["which is ", ""]), "t-like-amount"
        return src, f"{subj} {verb} {amt}.", "t-like-amount"
    if k < 0.46:   # a correction inside a list, or of an amount
        sub = rnd.random()
        intro = rnd.choice(T_INTROS)
        a, b, c, d = rnd.sample(T_ITEMS, 4)
        cue = rnd.choice(T_CUES)
        if sub < 0.3:     # take an item back out
            return (f"{intro} {a}, {b}, and, {cue} not {b}, {c}.", f"{intro} {a} and {c}.", "t-list-drop")
        if sub < 0.6:     # swap an item
            return (f"{intro} {a}, {b}, {cue} {d}, and {c}.", f"{intro} {a}, {d}, and {c}.", "t-list-swap")
        if sub < 0.8:     # change a count in a list
            n1, n2, n3 = rnd.sample(range(2, 13), 3)
            x, y = rnd.sample(["plates", "forks", "chairs", "towels", "folders", "cups"], 2)
            return (f"We need {say(n1)} {x}, {say(n2)} {y}, {cue} {say(n3)} {y}, and {c}.",
                    f"We need {say(n1)} {x}, {say(n3)} {y}, and {c}.", "t-list-count")
        n1, n2 = rnd.sample(range(1, 7), 2)   # "two dozen eggs, wait, make that three dozen"
        item = rnd.choice(T_DOZEN)
        return (f"{lead}we need {say(n1)} dozen {item}, wait, make that {say(n2)} dozen.",
                f"We need {say(n2)} dozen {item}.", "t-amount-fix")
    if k < 0.66:   # a false start that restarts, often as a question
        if rnd.random() < 0.6:
            s, t = rnd.choice(T_Q)
            f = dict(vp=rnd.choice(T_VP), adj=rnd.choice(T_ADJ), vping=rnd.choice(T_VPING),
                     np=rnd.choice(T_NP), obj=rnd.choice(T_OBJ))
            f["vp"] = rnd.choice(T_VP2) if s.startswith(("Can", "Are")) else f["vp"]
            if s.startswith("Are"):
                f["vp"] = rnd.choice(T_SVP)
            src = lead + (s.format(**f) if not lead else s.format(**f)[0].lower() + s.format(**f)[1:])
            return src, t.format(**f), "t-false-start-q"
        s, t = rnd.choice(T_STATE)
        f = dict(np=rnd.choice(T_SNP), x=rnd.choice(T_SX), v=rnd.choice(T_SVP))
        src = lead + (s.format(**f) if not lead else s.format(**f)[0].lower() + s.format(**f)[1:])
        return src, t.format(**f), "t-false-start"
    if k < 0.86:   # cue words used as real words: keep every word
        t = rnd.choice(T_KEEP).format(np=rnd.choice(T_SNP), x=rnd.choice(T_SX), vp=rnd.choice(T_VP),
                                      p=rnd.choice(T_PEOPLE), v=rnd.choice(T_SVP), obj=rnd.choice(T_OBJ),
                                      vping=rnd.choice(T_VPING))
        src = t if rnd.random() < 0.7 else re.sub(r"[.,!?]", "", t)
        return src, t, "t-keep-cue"
    s, t = rnd.choice(T_REP)
    f = dict(v=rnd.choice(T_SVP), obj=rnd.choice(T_OBJ), x=rnd.choice(["loud", "good", "slow", "cold"]))
    return lead + (s.format(**f) if not lead else s.format(**f)[0].lower() + s.format(**f)[1:]), t.format(**f), "t-repeat"


# Short summaries of spoken to-do lists (the summaries that ran long on held-out
# notes were lists): one sentence with each task and name, the reasons left out.
TODO = [("call {p} about the {thing}", "because {why}"), ("pick up {p} from {place} at {time}", "since {why}"),
        ("email {p} the {doc}", "because {why}"), ("book the {svc} for {day}", "since {why}"),
        ("pay the {bill} bill", "because {why}"), ("drop the {obj} off at {p}'s", "since {why}"),
        ("text {p} about {day}", "because {why}"), ("return the {obj} to the store", "since {why}")]
TODO_FILL = dict(thing=["deposit", "lease", "leak", "invoice", "schedule"], place=["practice", "school", "the gym", "work"],
                 time=["five", "four thirty", "noon", "six"], doc=["slides", "contract", "photos", "receipts"],
                 svc=["vet", "plumber", "haircut", "dentist"], day=["Friday", "Monday", "Saturday", "Thursday"],
                 bill=["electric", "phone", "internet", "water"], obj=["ladder", "drill", "cooler", "stroller"])
TODO_WHY = ["it's due soon", "they asked twice already", "I keep forgetting", "the deadline is close",
            "it got pushed last week", "they're leaving town", "the late fee kicks in after that"]
TODO_OPEN = ["Okay so today I need to", "Um, so my list for tomorrow is, I need to", "Alright, things to do, I gotta",
             "So, uh, before the weekend I have to", "Okay, brain dump, I need to"]


def todo_summary_example(rnd):
    picks = rnd.sample(TODO, rnd.randint(3, 4))
    people = rnd.sample(T_PEOPLE, 4)
    acts = []
    for i, (act, why) in enumerate(picks):
        f = {k: rnd.choice(v) for k, v in TODO_FILL.items()}
        acts.append((act.format(p=people[i], **f), why.format(why=rnd.choice(TODO_WHY))))
    note = rnd.choice(TODO_OPEN) + " "
    parts = [f"{a} {w}" for a, w in acts]
    note += ", ".join(parts[:-1]) + ", and oh, also " + parts[-1] + "."
    summary = "Today's list: " if "today" in note else "To do: "
    summary += ", ".join(a for a, _ in acts[:-1]) + ", and " + acts[-1][0] + "."
    if len(summary.split()) > 0.55 * len(note.split()):  # keep it well inside a summary's length
        return todo_summary_example(rnd)
    return note, summary


# Round 14 (Dec 22): false starts. A speaker begins a phrase, drops it and
# starts over: at the start of a sentence, in the middle, with or without a
# comma, after a filler or "okay", with a cut-off word, or twice. The look-alikes
# (an opening clause, quoted speech, an aside, a tag question) keep every word.
FS_SENT = [
    "We need to order more printer paper before Monday.", "The vet said the dog just needs more exercise.",
    "My flight lands at a quarter to nine.", "Let's move the team lunch to Thursday.",
    "I left the charger in the conference room.", "The landlord is sending someone to look at the dryer.",
    "Can you text me the gate code?", "Our neighbors are borrowing the ladder this weekend.",
    "I'm going to start the laundry after dinner.", "The bakery on Fifth closes at four on Sundays.",
    "Could you forward me the slides from yesterday?", "We're taking the train instead of driving.",
    "The new hire starts on the fifteenth.", "I still haven't heard back from the bank.",
    "She wants the blue curtains for the guest room.", "He fixed the leak under the bathroom sink.",
    "The concert got pushed to next spring.", "I'll pick up the dry cleaning on my way home.",
    "Did the package from the pharmacy come?", "Mom is making lasagna for Sunday dinner.",
    "Remind me to call the insurance company tomorrow.", "The printer on the third floor is jammed again.",
    "We should get the tires rotated before the road trip.", "Is the soccer game still on in this rain?",
    "Tell Marcus the report needs one more chart.", "The quote for the fence came in way too high.",
    "I booked the cabin for the second week of June.", "Our internet keeps cutting out in the evenings.",
    "Can we push the call back half an hour?", "The tomatoes in the garden finally turned red.",
    "Jenna is covering my shift on Saturday.", "Grab a bag of ice on the way over.",
    "The museum is free on the first Friday of the month.", "I think the heater needs a new filter.",
    "Where did you put the extension cord?", "The school sent home a form about the field trip.",
    "We ran out of coffee filters again.", "Let's ask Devon to review the contract.",
    "The car makes a weird noise when I brake.", "I'm meeting Sam for coffee at ten.",
    "How much did the new couch end up costing?", "Please sign the permission slip tonight.",
    "The water bill was higher than last month.", "My sister is visiting over the holidays.",
    "Should I bring a salad or dessert?", "The paint for the bedroom should arrive Wednesday.",
    "We finally got the deposit back from the old apartment.", "The bus was twenty minutes late this morning.",
    "Ask the front desk for extra towels.", "I need to renew my passport before August.",
    "The kids want pancakes for breakfast.", "Who's in charge of the playlist for the party?",
    "The client wants the logo a little bigger.", "I'll send the invoice once the job is done.",
    "We're out of dish soap and paper towels.", "The meeting room on two has a broken projector.",
    "Can you water the plants while I'm gone?", "The hardware store has the hinges we need.",
    "I lost my reading glasses somewhere in the car.", "Our flight home got moved to Tuesday morning.",
]
FS_ABANDON = ["I was thinking we could", "What I wanted to", "So the thing with the", "If we can get the",
              "My idea was to", "Do you think we", "I was going to ask if", "The reason I", "We were going to",
              "Before we", "Is there any way to", "She wanted to", "He was about to", "They said the",
              "Okay so the", "It might be", "I don't know if", "We have to", "The last time we",
              "Could we maybe", "Have you", "Was it", "When we", "The guy at the", "So basically the",
              "I'll just", "What if the", "There's a", "You should", "My plan for the", "And then the",
              "I told him that", "Can I", "So we", "The other", "Did they"]
FS_SEPS = [(", ", 5), (" ", 2), (", uh, ", 2), (", um, ", 2), ("... ", 2), (", okay, ", 1), (", I mean, ", 1),
           (", wait, ", 1), (" - ", 1), (", so ", 1)]
FS_DETS = ["the", "a", "my", "this", "that", "some", "our", "his", "her", "their"]
FS_PREPS = ["to", "at", "on", "in", "for", "with", "from"]
FS_KIND = {**{w: "det" for w in FS_DETS + ["an", "your", "its"]}, **{w: "prep" for w in FS_PREPS + ["of", "about", "by"]}}
FS_DANGLE = {"the", "a", "my", "to", "of", "for", "in", "on", "at", "we", "i", "is", "are", "was", "can", "could",
             "should", "would", "will", "do", "did", "have", "if", "and", "that", "this", "our", "their"}
FS_QOPEN = {"do", "did", "can", "could", "should", "is", "are", "was", "how", "what", "where", "who", "when", "why"}
FS_INTROS = ["When you get a chance,", "If it rains,", "After lunch,", "Before you leave,", "Honestly,",
             "The thing is,", "To be fair,", "Just so you know,", "As far as I know,", "In the meantime,",
             "On second thought,", "By the way,", "Either way,", "For what it's worth,"]
FS_SAYS = ["She said,", "He told me,", "My boss said,", "The doctor said,", "Dad always says,", "They asked,"]
FS_TAGS = [", right?", ", right?", ", okay?"]


def _cap(s):
    return s[0].upper() + s[1:] if s else s


def _low(s):
    return s if s.startswith(("I ", "I'm ", "I'll ", "I've ", "I'd ")) or s.split()[0] in ("Jenna", "Marcus", "Devon",
                                                                                     "Sam", "Mom") else s[0].lower() + s[1:]


FS_IMP = ["Ask the neighbors to grab our mail.", "Send the photos to Grandma tonight.", "Call the plumber before noon.",
          "Text me when the movers get there.", "Book a table for six on Friday.", "Order more ink for the printer.",
          "Bring the folding chairs to the garage.", "Take the recycling out tonight.", "Check whether the gate is locked.",
          "Forward the invoice to accounting.", "Remind Dev about the dentist.", "Grab two bags of ice.",
          "Set an alarm for six.", "Pay the electric bill today.", "Move the meeting to three.",
          "Put the leftovers in the freezer.", "Email the landlord about the heater.", "Get the kids from soccer at five."]
FS_VERBS = ["tell", "ask", "remind", "grab", "send", "call", "put", "take", "bring", "check", "get", "text", "email",
            "forward", "order", "book", "move", "set", "pay"]
FS_NAMES = ["Jordan", "Priya", "Marcus", "Elena", "Sam", "Devon", "Rosa", "Theo", "Nina", "Owen"]
FS_KIN = ["sister's", "brother's", "mom's", "dad's", "cousin's", "neighbor's", "boss's", "roommate's", "aunt's", "friend's"]
FS_POSS = ["car is in the shop again.", "dog keeps barking at night.", "party is on Saturday.", "flight lands at noon.",
           "house has a big backyard.", "laptop needs a new battery.", "birthday is next week."]
FS_LONG = ["If we can get the landlord to", "When we get to the airport we should probably",
           "Once the kids are in bed I was going to", "Before the meeting starts I wanted to",
           "So after work I was thinking we could", "If the weather holds up we might", "When you call the bank can you"]
FS_NOUNS = ["ladder", "printer", "deposit", "contract", "projector", "dryer", "playlist", "cabin", "invoice", "curtains",
            "tires", "filter", "charger", "slides", "tomatoes", "pancakes", "hinges", "towels", "passport", "logo"]


def falsestart_example(rnd):
    """(spoken, cleaned, kind) for a false start, or a look-alike that keeps every word."""
    sent = rnd.choice(FS_SENT)
    ws = sent.split()
    lead = rnd.choice(["", "", "", "Um, ", "Uh, ", "So, "])
    k = rnd.random()
    if k < 0.29:   # round 15 kinds: a request's verb or name swapped, a possessive, a long clause, no comma
        k2 = rnd.random()
        if k2 < 0.3:   # "Tell, uh, ask Priya ..."
            imp = rnd.choice(FS_IMP)
            v = imp.split()[0].lower()
            other = rnd.choice([w for w in FS_VERBS if w != v])
            sep = rnd.choice([", uh, ", ", ", ", no, ", ", wait, ", ", I mean, ", ", um, "])
            return lead + (other.capitalize() if not lead else other) + sep + _low(imp), imp, "fs-verb"
        if k2 < 0.45:  # "Ask Jordan, no, ask Maria ..."
            a, b = rnd.sample(FS_NAMES, 2)
            v = rnd.choice(["Ask", "Tell", "Remind", "Text", "Call"])
            rest = rnd.choice(["if she can cover Friday.", "about the deposit.", "to bring the chairs.",
                               "when the movers come.", "if he still has the projector."])
            sep = rnd.choice([", no, ", ", sorry, ", ", wait, ", ", I mean, ", ", actually, "])
            return f"{v} {a}{sep}{v.lower()} {b} {rest}", f"{v} {b} {rest}", "fs-name"
        if k2 < 0.6:   # "My sister's, my cousin's car is in the shop."
            a, b = rnd.sample(FS_KIN, 2)
            det = rnd.choice(["My", "Our", "His", "Her"])
            tail = rnd.choice(FS_POSS)
            sep = rnd.choice([", ", ", uh, ", ", I mean, "])
            src = f"{det} {a}{sep}{det.lower()} {b} {tail}"
            return lead + (src if not lead else _low(src)), f"{det} {b} {tail}", "fs-poss"
        if k2 < 0.8:   # a long clause dropped: "If we can get the landlord to, actually, let's ..."
            ab = rnd.choice(FS_LONG)
            sep = rnd.choice([", actually, ", ", okay, ", "... ", ", wait, ", ", um, "])
            tgt = rnd.choice([s for s in FS_SENT + FS_IMP if not s.endswith("?")])
            return lead + (ab if not lead else _low(ab)) + sep + _low(tgt), tgt, "fs-long"
        # no comma, and the dropped subject comes back: "The ladder is our neighbors are borrowing the ladder"
        cands = [(s_, n_) for s_ in FS_SENT for n_ in FS_NOUNS
                 if re.search(rf"\b{n_}\b", s_) and s_.split()[0].lower() != "the"]
        s_, n_ = rnd.choice(cands)
        verb = "are" if n_.endswith("s") and n_ not in ("slides",) else "is"
        return f"The {n_} {verb} {_low(s_)}", s_, "fs-nocomma"
    if k < 0.50:   # a phrase dropped at the start, then the real sentence
        ab = rnd.choice(FS_ABANDON)
        sep = rnd.choices([s for s, _ in FS_SEPS], [w for _, w in FS_SEPS])[0]
        if sep == " " and ab.split()[0].split("'")[0].lower() != sent.split()[0].split("'")[0].lower():
            sep = ", "   # with no pause, only "I was gonna I'll ..." (the same subject again) reads as a restart
        if rnd.random() < 0.15:   # two in a row
            ab = ab + ", " + _low(rnd.choice(FS_ABANDON))
        src = lead + (ab if not lead else _low(ab)) + sep + _low(sent)
        return src, sent, "fs-start"
    if k < 0.66:   # restart in the middle: a few words, then back to where the phrase began
        if len(ws) < 5:
            return falsestart_example(rnd)
        i = rnd.randrange(2, len(ws) - 1)
        repeat = False
        kind = FS_KIND.get(ws[i].lower())
        if rnd.random() < 0.5 or not kind:
            said = ws[i:i + rnd.choice([1, 2])]          # "to the, to the store": said again
            said[-1] = said[-1].rstrip(".?!,")
            repeat = True
            if kind == "prep" and len(said) == 2 and FS_KIND.get(said[1].lower()) == "det" and rnd.random() < 0.5:
                said[1] = rnd.choice([w for w in FS_DETS if w != said[1].lower()])   # "to the, to their"
                repeat = False
        else:   # "a, the ladder": another word of the same kind, then the right one
            said = [rnd.choice([w for w in (FS_DETS if kind == "det" else FS_PREPS) if w != ws[i].lower()])]
        # a dropped word that isn't said again always has a pause mark after it, so the
        # model never learns to cut a word out of a plain sentence
        sep = rnd.choice([",", ",", ",", "", ", uh,", "..."] if repeat else [",", ",", ",", ", uh,", ", um,", "..."])
        src = " ".join(ws[:i] + said[:-1] + [said[-1] + sep] + ws[i:])
        return lead + (src if not lead else _low(src)), sent, "fs-middle"
    if k < 0.73:   # a cut-off word
        idx = [j for j, w in enumerate(ws) if len(w.strip(".,?!")) >= 6 and j > 0]
        if not idx:
            return falsestart_example(rnd)
        j = rnd.choice(idx)
        w = ws[j].strip(".,?!")
        cut = w[:rnd.choice([2, 3, 4])] + "-" + rnd.choice([",", "", ""])
        src = " ".join(ws[:j] + [cut] + ws[j:])
        return lead + (src if not lead else _low(src)), sent, "fs-cutoff"
    if k < 0.78:   # a question dropped for a statement, or the other way round
        q = [s for s in FS_SENT if s.endswith("?")]
        st = [s for s in FS_SENT if s.endswith(".")]
        if rnd.random() < 0.5:
            first = rnd.choice(q).rstrip("?").split()
            real = rnd.choice(st)
        else:
            first = rnd.choice(st).rstrip(".").split()
            real = rnd.choice(q)
        cut = [m for m in (2, 3) if first[m - 1].lower() in FS_DANGLE] or ([2, 3] if first[0].lower() in FS_QOPEN else [])
        if not cut:
            return falsestart_example(rnd)
        part = " ".join(first[:rnd.choice(cut)])
        return lead + (part if not lead else _low(part)) + ", " + _low(real), real, "fs-switch"
    # look-alikes: every word stays
    k2 = rnd.random()
    if k2 < 0.3:
        t = rnd.choice(FS_INTROS) + " " + _low(sent)
    elif k2 < 0.45:
        t = rnd.choice(FS_SAYS) + " " + _low(sent)
    elif k2 < 0.6 and sent.endswith("."):
        t = sent[:-1] + rnd.choice(FS_TAGS)
    elif k2 < 0.8:
        t = sent + " " + rnd.choice([s for s in FS_SENT if s != sent])
    else:
        a, b = rnd.sample([s for s in FS_SENT if s.endswith(".")], 2)
        t = a[:-1] + ", and " + _low(b)
    src = t if rnd.random() < 0.8 else re.sub(r"[.?!]$", "", t)
    return src, t, "fs-keep"


HARD_SHARE = 0.0
KEEP_OPENING_SHARE = 0.0
TARGETED_SHARE = 0.0
FALSESTART_SHARE = 0.0


def build(utts, n, rnd):
    out, kinds = [], {}
    short = [u for u in utts if len(u.split()) < 18]
    for _ in range(int(n * 0.07)):
        out.append(number_example(rnd)); kinds["numbers"] = kinds.get("numbers", 0) + 1
    for _ in range(int(n * 0.04)):
        out.append(list_example(rnd)); kinds["list"] = kinds.get("list", 0) + 1
    for _ in range(int(n * 0.05)):
        out.append(multiline_example(short, rnd)); kinds["line-breaks"] = kinds.get("line-breaks", 0) + 1
    for _ in range(int(n * 0.03)):
        out.append(keep_example(rnd)); kinds["keep-template"] = kinds.get("keep-template", 0) + 1
    for _ in range(int(n * HARD_SHARE)):
        src, tgt, kind = hard_example(rnd)
        out.append((src, tgt)); kinds[kind] = kinds.get(kind, 0) + 1
    for _ in range(int(n * TARGETED_SHARE)):
        src, tgt, kind = targeted_example(rnd)
        out.append((src, tgt)); kinds[kind] = kinds.get(kind, 0) + 1
    for _ in range(int(n * FALSESTART_SHARE)):
        src, tgt, kind = falsestart_example(rnd)
        out.append((src, tgt)); kinds[kind] = kinds.get(kind, 0) + 1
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
        if r < (0.55 if has_real else 0.32):
            # punctuation and capitals only, words untouched
            src, kind = damage(u, rnd)
            if src and src != u:
                out.append((src, u)); kinds[kind] = kinds.get(kind, 0) + 1
            continue
        src, done = noisy(u, rnd, rnd.choices([1, 2, 3], [5, 3, 1])[0])
        if not done:
            continue
        if rnd.random() < 0.25:
            d, kind = damage(src, rnd)
            if d:
                src = d; done.append(kind)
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
    ap.add_argument("--hard", type=float, default=0.0,
                    help="share of targeted smart-cleanup examples (round 10 used 0.10)")
    ap.add_argument("--keep-opening", type=float, default=0.0,
                    help="share of the targeted examples that keep a sentence's opening words (round 11 used 0.5)")
    ap.add_argument("--targeted", type=float, default=0.0,
                    help="share of round 13's targeted examples (like before amounts, list corrections, false starts)")
    ap.add_argument("--falsestart", type=float, default=0.0,
                    help="share of round 14's false-start examples and look-alikes")
    ap.add_argument("--todo-summaries", type=int, default=0,
                    help="also write this many short to-do list summaries to ./rewrites-todo.jsonl")
    a = ap.parse_args()
    ap_keep = a.keep_opening
    global HARD_SHARE, KEEP_OPENING_SHARE, TARGETED_SHARE, FALSESTART_SHARE
    HARD_SHARE, KEEP_OPENING_SHARE, TARGETED_SHARE = a.hard, ap_keep, a.targeted
    FALSESTART_SHARE = a.falsestart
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
    eval_dir = os.path.join(os.path.dirname(__file__), "..", "..", "testdata", "cleanup-eval")
    for name in ("cases.txt", "hard.txt", "fresh.txt", "fresh2.txt", "fresh3.txt", "falsestart.txt", "falsestart2.txt"):
        path = os.path.join(eval_dir, name)
        if os.path.exists(path):
            held |= {l.split(": ", 1)[1].strip().lower() for l in open(path) if l.startswith(("in: ", "want: "))}
    pool = [u for u in pool if u.lower() not in held]
    pairs, kinds = build(pool, a.train + a.valid, rnd)
    before = len(pairs)
    pairs = [(s_, t_) for s_, t_ in pairs if s_.lower() not in held and t_.lower() not in held]
    print("dropped", before - len(pairs), "examples that match an eval line")
    rnd.shuffle(pairs)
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
    if a.todo_summaries:
        tasks = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "tasks.json")))
        trnd = random.Random(a.seed + 1)
        with open("rewrites-todo.jsonl", "w") as f:
            for _ in range(a.todo_summaries):
                note, summ = todo_summary_example(trnd)
                f.write(json.dumps({"messages": [{"role": "system", "content": tasks["summary"]},
                                                 {"role": "user", "content": note},
                                                 {"role": "assistant", "content": summ}],
                                    "task": "summary", "kind": "summary", "note": note}) + "\n")
        print("to-do summaries:", a.todo_summaries, "example:", note, "->", summ)


if __name__ == "__main__":
    main()
