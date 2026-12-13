"""Fact checks shared by the rewrite data filter and the rewrite scoring:
numbers and names in the source must survive a rewrite, and a rewrite must
not bring in numbers or names the source never said."""

import difflib
import re

COMMON_CAPS = {
    "i",
    "i'm",
    "i'll",
    "i'd",
    "i've",
    "the",
    "a",
    "an",
    "we",
    "you",
    "he",
    "she",
    "they",
    "it",
    "this",
    "that",
    "please",
    "thanks",
    "thank",
    "hi",
    "hello",
    "hey",
    "dear",
    "also",
    "and",
    "but",
    "so",
    "if",
    "my",
    "our",
    "your",
    "next",
    "in",
    "on",
    "at",
    "for",
    "to",
    "with",
    "as",
    "after",
    "before",
    "once",
    "when",
    "otherwise",
    "best",
    "regards",
    "sincerely",
    "key",
    "points",
    "summary",
    "could",
    "can",
    "would",
    "will",
    "let",
    "let's",
    "there",
    "here",
    "what",
    "how",
    "is",
    "are",
    "do",
    "did",
    "please,",
    "kind",
    "warm",
    "unfortunately",
    "additionally",
    "however",
    "first",
    "second",
    "third",
    "finally",
    "then",
    "note",
    "action",
    "items",
    "decision",
    "decisions",
    "am",
    "pm",
    "a.m",
    "p.m",
    "ok",
    "okay",
    "dr",
    "mr",
    "ms",
    "mrs",
    "aunt",
    "uncle",
}


ONES = (
    "zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen "
    "sixteen seventeen eighteen nineteen".split()
)
TENS = "twenty thirty forty fifty sixty seventy eighty ninety".split()
ORD = {
    "first": 1,
    "second": 2,
    "third": 3,
    "fourth": 4,
    "fifth": 5,
    "sixth": 6,
    "seventh": 7,
    "eighth": 8,
    "ninth": 9,
    "tenth": 10,
    "eleventh": 11,
    "twelfth": 12,
    "thirteenth": 13,
    "fifteenth": 15,
    "twentieth": 20,
    "thirtieth": 30,
}
WORDNUM = {w: i for i, w in enumerate(ONES)} | {w: 20 + 10 * i for i, w in enumerate(TENS)} | ORD
TITLES = {"dr", "mr", "ms", "mrs", "st", "jr"}  # "Dr." does not end a sentence


def spelled(text):
    """Turns spelled-out numbers into digits ("twenty five" -> "25", "third" -> "3"),
    so "the third time" and "the 3rd time" count as the same fact. "one" and
    "second" are left alone: too often they are not numbers."""
    toks = re.split(r"(\W+)", text)
    out, i = [], 0
    while i < len(toks):
        w = toks[i].lower()
        if w in WORDNUM and w not in ("one", "second", "zero"):
            v = WORDNUM[w]
            if w in TENS and i + 2 < len(toks) and toks[i + 1] in (" ", "-") and toks[i + 2].lower() in ONES[1:10]:
                v += WORDNUM[toks[i + 2].lower()]
                i += 2
            out.append(str(v))
        else:
            out.append(toks[i])
        i += 1
    return "".join(out)


def numbers(text):
    t = spelled(text).replace(",", "")
    out = set()
    for m in re.finditer(r"\d+(?:\.\d+)?", t):
        v = m.group(0)
        out.add(v.rstrip("0").rstrip(".") if "." in v else v)
    return out


def names(text):
    """Capitalized words that are not just the first word of a sentence or line."""
    out = set()
    for line in text.split("\n"):
        toks = re.findall(r"[A-Za-z][A-Za-z'-]*|[.!?:]|\d+(?:\.\d+)?", line)
        start, prev = True, ""
        for t in toks:
            if t in ".!?:":
                if not (t == "." and prev.lower() in TITLES):
                    start = True
            else:
                # Numbers are never capitalized, but they still end a sentence start.
                if t[0].isupper() and not start and len(t) > 1 and t.lower() not in COMMON_CAPS:
                    out.add(re.sub(r"'s$", "", t.lower()))
                start = False
            prev = t
    return out


def has(name, text):
    return re.search(r"\b" + re.escape(name) + r"\b", text.lower()) is not None


def check(src, out, task):
    """Returns a list of problems (empty if the rewrite keeps the facts)."""
    probs = []
    sn, on = numbers(src), numbers(out)
    sa, oa = names(src), names(out)
    if on - sn:
        probs.append("new numbers " + ",".join(sorted(on - sn)))
    new_names = {n for n in oa - sa if not has(n, src)}
    if new_names:
        probs.append("new names " + ",".join(sorted(new_names)))
    lost = {n for n in sa if not has(n, out)}
    if task == "summary":
        # A summary may drop details, but not most of who and where it is about.
        if len(sa) >= 2 and len(lost) > len(sa) / 2:
            probs.append("lost names " + ",".join(sorted(lost)))
    else:
        if sn - on:
            probs.append("lost numbers " + ",".join(sorted(sn - on)))
        if lost:
            probs.append("lost names " + ",".join(sorted(lost)))
    return probs


def tokens(text):
    return re.findall(r"[a-z0-9']+", text.lower())


def shape(src, out, task):
    sw, ow = len(src.split()), len(out.split())
    if not out.strip():
        return "empty"
    if task == "keypoints":
        lines = [l for l in out.split("\n") if l.strip()]
        if len(lines) < 2 or not all(l.lstrip().startswith(("- ", "• ", "* ")) for l in lines):
            return "not a list"
    if task == "summary":
        plain = re.sub(r"\b(a\.m|p\.m|dr|mr|ms|mrs|st|jr|e\.g|i\.e|etc)\.", "x", out.strip(), flags=re.I)
        if len(re.findall(r"[.!?](\s|$)", plain)) > 2 or ow > max(25, 0.6 * sw):
            return "too long for a summary"
    if task == "short" and ow > 0.8 * sw:
        return "not shorter"
    if task == "long" and ow < 1.1 * sw:
        return "not longer"
    if task in ("formal", "rephrase", "friendly", "casual") and not (0.5 * sw <= ow <= 1.8 * sw):
        return "length way off"
    if task == "long":
        # A long version made by pasting the dictation and adding more after it,
        # or by saying the same sentence twice, teaches padding, not writing.
        a, b = tokens(src), tokens(out)
        m = difflib.SequenceMatcher(None, a, b, autojunk=False).find_longest_match(0, len(a), 0, len(b))
        if a and m.size > 0.6 * len(a):
            return "padded copy"
        sents = [" ".join(tokens(x)) for x in re.split(r"[.!?]\s+", out)]
        sents = [x for x in sents if len(x.split()) >= 6]
        if len(sents) != len(set(sents)):
            return "repeats itself"
    if task in ("formal", "rephrase", "friendly", "casual", "short", "long"):
        # A rewrite that hands the dictation back nearly word for word would
        # teach the model to copy.
        a, b = tokens(src), tokens(out)
        if difflib.SequenceMatcher(None, a, b, autojunk=False).ratio() > 0.9:
            return "unchanged"
    return None
