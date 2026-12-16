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
