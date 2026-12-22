"""Stricter deletion guard: every span the model deletes must be filler, a repeat, or a spoken correction."""

import re

TOK = re.compile(r"[A-Za-z0-9']+")
FILL1 = {
    "um",
    "umm",
    "uh",
    "uhh",
    "uhm",
    "er",
    "erm",
    "hmm",
    "mm",
    "mhm",
    "ah",
    "oh",
    "so",
    "well",
    "basically",
    "literally",
    "actually",
    "okay",
    "ok",
    "anyway",
    "yeah",
    "right",
    "just",
}
FILL2 = {("you", "know"), ("i", "mean"), ("kind", "of"), ("sort", "of"), ("you", "see")}
CUES1 = {"no", "wait", "sorry", "actually", "oops", "rather", "nope"}
CUES2 = {("i", "mean"), ("scratch", "that"), ("make", "that"), ("i", "meant"), ("no", "wait")}
LIKE_NEXT = {
    "so",
    "a",
    "an",
    "half",
    "totally",
    "really",
    "just",
    "maybe",
    "about",
    "literally",
    "all",
    "super",
    "way",
    "seriously",
    "almost",
    "every",
    "everyone",
    "everything",
    "forever",
    "one",
    "two",
    "three",
    "four",
    "five",
    "six",
    "seven",
    "eight",
    "nine",
    "ten",
    "eleven",
    "twelve",
    "fifteen",
    "twenty",
    "thirty",
    "forty",
    "fifty",
    "sixty",
    "seventy",
    "eighty",
    "ninety",
    "hundred",
    "thousand",
    "million",
    "couple",
    "few",
    "several",
    "dozen",
    "once",
    "twice",
}


def toks(s):
    out = []
    for m in TOK.finditer(s):
        w = m.group().lower().strip("'")
        if not w:
            continue
        after = s[m.end() : m.end() + 2]
        before = s[max(0, m.start() - 2) : m.start()]
        lead = s[: m.start()].rstrip(" \t")
        out.append(
            {
                "w": w,
                "s": m.start(),
                "e": m.end(),
                "comma": "," in after or "," in before or "..." in s[m.end() : m.end() + 4],
                "trail": s[m.end() : m.end() + 3] == "..." or s[m.end() : m.end() + 1] == "\u2026",
                "cap": m.group()[:1].isupper(),
                "ca": "," in after
                or "..." in s[m.end() : m.end() + 4]
                or s[m.end() : m.end() + 3] in (" - ", " \u2013 ", " \u2014 "),
                "cut": s[m.end() : m.end() + 1] == "-" and not s[m.end() + 1 : m.end() + 2].isalnum(),
                "start": not lead or lead[-1] in ".!?\n",
            }
        )
    return out


def align(src, out, rev=True):
    """Subsequence match of out tokens in src, from the end by default (deletes the earlier copy
    of a repeat or restart). Returns kept src indices or None."""
    if rev:
        r = align(src[::-1], out[::-1], False)
        return None if r is None else [len(src) - 1 - k for k in r[::-1]]
    kept, i = [], 0
    for t in out:
        while i < len(src) and src[i]["w"] != t["w"]:
            i += 1
        if i == len(src):
            return None
        kept.append(i)
        i += 1
    return kept


def all_filler(ws, src_span, at_start):
    i = 0
    while i < len(ws):
        if i + 1 < len(ws) and (ws[i], ws[i + 1]) in FILL2 and (not (at_start and i == 0) or src_span[i + 1]["comma"]):
            i += 2
            continue
        w = ws[i]
        if w in FILL1 or len(w) == 1 and w not in {"a", "i"}:
            i += 1
            continue
        if w == "like":
            t = src_span[i]
            nxt = ws[i + 1] if i + 1 < len(ws) else src_span[i].get("next")
            if t["comma"] or at_start and i == 0 or (nxt and (nxt in LIKE_NEXT or nxt.isdigit())):
                i += 1
                continue
        return False
    return True


SMALL = {"to", "the", "a", "an", "of", "and", "or", "in", "on", "at", "for", "with"}
# Words a finished phrase can't end on: a phrase that stops on one of them and is
# followed by a pause was dropped mid-way ("I was thinking we could, let's ...").
DANGLE = {
    "the",
    "a",
    "an",
    "my",
    "your",
    "his",
    "her",
    "our",
    "their",
    "its",
    "this",
    "that",
    "some",
    "to",
    "of",
    "for",
    "with",
    "from",
    "about",
    "into",
    "at",
    "on",
    "in",
    "by",
    "and",
    "or",
    "but",
    "if",
    "whether",
    "because",
    "so",
    "when",
    "where",
    "what",
    "how",
    "why",
    "who",
    "which",
    "i",
    "we",
    "he",
    "she",
    "they",
    "is",
    "are",
    "was",
    "were",
    "be",
    "am",
    "can",
    "could",
    "should",
    "would",
    "will",
    "might",
    "must",
    "do",
    "does",
    "did",
    "have",
    "has",
    "had",
    "gonna",
    "wanna",
    "gotta",
    "there's",
    "it's",
    "i'm",
    "we're",
    "you're",
    "let's",
    "probably",
    "need",
    "needs",
    "want",
    "wants",
    "wanted",
    "going",
    "trying",
    "just",
    "maybe",
    "other",
}
# Words a new phrase starts with: the restart after a dropped opening begins with one
STARTERS = {
    "the",
    "a",
    "an",
    "my",
    "your",
    "his",
    "her",
    "our",
    "their",
    "this",
    "that",
    "these",
    "those",
    "i",
    "we",
    "he",
    "she",
    "they",
    "is",
    "are",
    "was",
    "were",
    "can",
    "could",
    "should",
    "would",
    "will",
    "do",
    "does",
    "did",
    "have",
    "has",
    "let's",
    "lets",
    "what",
    "why",
    "how",
    "when",
    "where",
    "who",
    "which",
    "there",
    "there's",
    "it's",
    "i'm",
    "we're",
    "you're",
    "they're",
    "i'll",
    "we'll",
    "i've",
    "we've",
    "i'd",
    "maybe",
    "so",
    "and",
    "but",
    "then",
    # a request started over: "Could you, please sign ...", "Can we, let's ask ..."
    "tell",
    "ask",
    "remind",
    "grab",
    "send",
    "call",
    "put",
    "take",
    "bring",
    "pick",
    "check",
    "make",
    "get",
    "go",
    "give",
    "text",
    "email",
}
# "The thing is, ..." opens a real sentence: never a false start
OPENERS = {
    "thing",
    "problem",
    "point",
    "truth",
    "issue",
    "question",
    "idea",
    "reason",
    "fact",
    "catch",
    "plan",
    "deal",
    "news",
    "trick",
    "goal",
    "worry",
    "hope",
    "answer",
    "difference",
    "good",
    "bad",
}
KIND = {
    **{
        w: "det"
        for w in (
            "the",
            "a",
            "an",
            "my",
            "your",
            "his",
            "her",
            "our",
            "their",
            "its",
            "this",
            "that",
            "these",
            "those",
            "some",
        )
    },
    **{
        w: "prep"
        for w in (
            "to",
            "of",
            "for",
            "with",
            "from",
            "about",
            "into",
            "at",
            "on",
            "in",
            "by",
            "under",
            "over",
            "behind",
            "near",
            "inside",
            "outside",
            "beside",
            "above",
            "below",
            "between",
            "through",
            "around",
            "onto",
            "toward",
            "towards",
        )
    },
}
PAUSE = {"uh", "um", "umm", "uhm", "er", "okay", "ok", "wait", "so"}
# a request's verb said, dropped, and replaced: "Tell, uh, ask Priya ..."
VERBS = {
    "tell",
    "ask",
    "remind",
    "grab",
    "send",
    "call",
    "put",
    "take",
    "bring",
    "pick",
    "check",
    "make",
    "get",
    "give",
    "text",
    "email",
    "forward",
    "buy",
    "order",
    "book",
    "move",
    "set",
    "pay",
    "show",
    "find",
    "leave",
}
STARTERS |= VERBS
STARTER_STEMS = STARTERS | {w.split("'")[0] for w in STARTERS}
# a bare verb after one of these goes on with the phrase ("we should, leave" is one phrase)
LEADS_TO_VERB = {
    "can",
    "could",
    "should",
    "would",
    "will",
    "might",
    "must",
    "to",
    "gonna",
    "wanna",
    "gotta",
    "need",
    "needs",
    "want",
    "wants",
    "wanted",
    "going",
    "trying",
    "let's",
    "do",
    "does",
    "did",
    "just",
    "maybe",
    "probably",
}
HESITATE = {"uh", "um", "umm", "uhm", "er"}
SUBJECTS = {"i", "we", "he", "she", "they", "you"}
QOPEN = {
    "do",
    "does",
    "did",
    "have",
    "has",
    "can",
    "could",
    "would",
    "should",
    "will",
    "is",
    "are",
    "was",
    "were",
    "what",
    "how",
    "why",
    "where",
    "when",
    "who",
    "which",
}


def paused(src, b):
    """A pause after src[b - 1]: a comma, a trail-off, or a filler word next."""
    if src[b - 1]["ca"] or src[b - 1]["trail"]:
        return True
    return b < len(src) and (src[b]["w"] in HESITATE or src[b]["w"] in PAUSE and src[b]["ca"])


def false_start(src, a, b, ws):
    """A phrase dropped part-way and started over."""
    if b >= len(src):
        return False
    start = src[a]["start"]
    lead = 0
    while lead < len(ws) - 1 and ws[lead] in PAUSE | {"and", "but", "then"}:  # "Um, my brother's, ..."
        lead += 1
    while len(ws) > lead + 1 and ws[-1] in PAUSE | {"mean", "know"}:
        two = ws[-1] in ("mean", "know") and len(ws) > lead + 2 and ws[-2] in ("i", "you")
        k = 2 if two else 1
        if not src[b - 1 - k]["ca"]:
            break
        ws, b = ws[:-k], b - k  # "was, okay, the budget": the pause words go with the dropped phrase
    ws = ws[lead:]
    n = len(ws)
    j = b
    while j < len(src) - 1:  # past the pause words to where the new phrase starts
        if src[j]["w"] in PAUSE:
            j += 1
        elif j + 2 < len(src) and (src[j]["w"], src[j + 1]["w"]) in (("you", "know"), ("i", "mean")):
            j += 2
        else:
            break
    nxt = src[j]["w"]
    if [t["w"] for t in src[j : j + n]] == ws:
        return True  # said again after a pause: "The deadline, uh, so the deadline moved"
    # a cut-off word: "res-, reschedule", "the stap- the stapler"
    if n <= 2 and src[b - 1].get("cut") and any(t["w"].startswith(ws[-1]) for t in src[b : b + 3]):
        return True
    if start and n == 1 and ws[0] in VERBS and nxt in VERBS and nxt != ws[0] and paused(src, b):
        return True  # "Tell, uh, ask Priya if she still has the projector"
    if not paused(src, b):
        # no pause, a sentence opening that stops on a linking verb and whose subject comes back later:
        # "The kids are my sister is picking up the kids today"
        content = [w for w in ws if w not in DANGLE and len(w) > 2]
        later = {t["w"] for t in src[b:]}
        if (
            start
            and 2 <= n <= 4
            and ws[-1] in ("is", "are", "was", "were")
            and content
            and all(w in later for w in content)
        ):
            return True
        # no pause: only a sentence opening that the next word starts over ("I was gonna I'll ...")
        return (
            start
            and n <= 4
            and stem(ws[0]) in SUBJECTS
            and stem(ws[0]) == stem(nxt)
            and ws[-1] in DANGLE
            and nxt != ws[-1]
        )
    if nxt in VERBS and ws[-1] in LEADS_TO_VERB:
        return False  # "We should, you know, leave ...": the verb goes on with the phrase, it doesn't start over
    new_phrase = stem(nxt) in STARTER_STEMS or src[j]["cap"] and nxt != "i"
    if start and n <= 3 and ws[0] in QOPEN and new_phrase:
        return True  # a question dropped part-way: "Can you water, we finally got ..."
    if ws[-1] not in DANGLE and not (ws[-1].endswith("'s") and KIND.get(nxt) == "det"):
        return False
    if n >= 2 and ws[-1] in ("is", "was") and ws[-2] in OPENERS:
        return False
    if start:
        # "Do you know if, is the garage open"; a name can start the new phrase too ("..., Jenna is covering")
        return n <= 10 and new_phrase
    # mid-sentence: the restart begins with the same word or one of its kind ("to the, to their", "the, my")
    return n <= 3 and (
        ws[0] == nxt or KIND.get(nxt) is not None and KIND.get(nxt) in (KIND.get(ws[0]), KIND.get(ws[-1]))
    )


def stem(w):
    """ "i'll" -> "i", "we're" -> "we", so a restart matches its own subject."""
    return w.split("'")[0].split("\u2019")[0]


def span_ok(src, a, b):
    """Deleted src[a:b]."""
    ws = [t["w"] for t in src[a:b]]
    span = [dict(t) for t in src[a:b]]
    span[-1]["next"] = src[b]["w"] if b < len(src) else None
    if all_filler(ws, span, a == 0):
        return True
    n = len(ws)
    before = [t["w"] for t in src[max(0, a - n) : a]]
    after = [t["w"] for t in src[b : b + n]]
    if ws == before or ws == after:  # repeat
        return True
    if b < len(src) and n <= 4 and src[b - 1]["comma"]:
        # restart after a pause: "can you, can we", "so what I, I was",
        # "I'll, I can", "when does, what time does": the span's first or last
        # word comes back in the next few words
        # (not on small words like "to" or "the", which come back anyway)
        nxt = {stem(t["w"]) for t in src[b : b + 4]} - SMALL
        if stem(ws[0]) in nxt or stem(ws[-1]) in nxt:
            return True
    if src[a]["start"] and src[b - 1]["trail"] and n <= 5:
        return True  # a sentence opening that trails off: "My plan was... "
    if false_start(src, a, b, ws):
        return True
    pairs = list(zip(ws, ws[1:]))
    has_cue = any(w in CUES1 for w in ws) or any(p in CUES2 for p in pairs)
    if has_cue:
        if src[a]["start"] and all(w in CUES1 for w in ws):  # a bare "No," or "Sorry," opening is real speech
            return False
        return True
    return False


def check(src_text, out_text):
    """Returns list of bad deleted spans (a, b) in src tokens, or None if not comparable."""
    src, out = toks(src_text), toks(out_text)
    best = None
    for rev in (True, False):
        kept = align(src, out, rev)
        if kept is None:
            return None
        bad = spans(src, kept)
        if best is None or len(bad) < len(best[1]):
            best = (kept, bad)
    return best[1]


def spans(src, kept):
    ks = set(kept)
    bad, i = [], 0
    while i < len(src):
        if i in ks:
            i += 1
            continue
        j = i
        while j < len(src) and j not in ks:
            j += 1
        if not span_ok(src, i, j):
            bad.append((i, j))
        i = j
    return bad


def restore(src_text, out_text, bad):
    """Put each bad span's source words back into the model's text."""
    src, out = toks(src_text), toks(out_text)
    kept = min((align(src, out, r) for r in (True, False)), key=lambda k: len(spans(src, k)))
    pos = {k: o for o, k in enumerate(kept)}
    res = out_text
    for a, b in sorted(bad, reverse=True):
        end = src[b - 1]["e"]
        m = re.match(r"[,;:]", src_text[end:])
        piece = src_text[src[a]["s"] : end + (1 if m else 0)]
        # drop filler words inside the piece
        whole = piece
        piece = re.sub(r",?\s*\b(you know|um|uh|uhm|er)\b,?", "", piece, flags=re.I).strip(" ") or whole
        if piece.startswith(","):
            piece = piece[1:].strip()
        piece = re.sub(r"\bi\b", "I", piece)
        if b < len(src) and b in pos:
            o = out[pos[b]]
            at = o["s"]
            nxt = res[at : o["e"]]
            lower_next = src_text[src[b]["s"] : src[b]["e"]]
            prev = res[:at].rstrip(" \t")
            sent_start = not prev or prev[-1] in ".!?\n"
            if sent_start:
                piece = piece[:1].upper() + piece[1:]
                if lower_next[:1].islower() and nxt[:1].isupper() and nxt.lower() != "i":
                    nxt = nxt[:1].lower() + nxt[1:]
            res = res[:at] + piece + " " + nxt + res[o["e"] :]
        else:
            # span at the end: put before the final punctuation
            m = re.search(r"[.!?]*\s*$", res)
            res = res[: m.start()] + " " + piece + res[m.start() :]
    return res


def apply(src_text, out_text):
    """The model's text with any wrongly deleted words put back (unchanged if none)."""
    bad = check(src_text, out_text)
    return restore(src_text, out_text, bad) if bad else out_text
