"""Fact checks shared by the rewrite data filter and the rewrite scoring:
numbers and names in the source must survive a rewrite, and a rewrite must
not bring in numbers or names the source never said."""
import re

COMMON_CAPS = {"i", "i'm", "i'll", "i'd", "i've", "the", "a", "an", "we", "you", "he", "she", "they", "it",
               "this", "that", "please", "thanks", "thank", "hi", "hello", "hey", "dear", "also", "and", "but",
               "so", "if", "my", "our", "your", "next", "in", "on", "at", "for", "to", "with", "as", "after",
               "before", "once", "when", "otherwise", "best", "regards", "sincerely", "key", "points", "summary",
               "could", "can", "would", "will", "let", "let's", "there", "here", "what", "how", "is", "are",
               "do", "did", "please,", "kind", "warm", "unfortunately", "additionally", "however", "first",
               "second", "third", "finally", "then", "note", "action", "items", "decision", "decisions",
               "am", "pm", "a.m", "p.m", "ok", "okay", "dr", "mr", "ms", "mrs", "aunt", "uncle"}


def numbers(text):
    t = text.replace(",", "")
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
                if not (t == "." and prev.lower() in {"dr", "mr", "ms", "mrs", "st", "jr"}):
                    start = True
                prev = t
                continue
            prev = t
            if t[0].isdigit():
                start = False
                continue
            w = t
            if w[:1].isupper() and not start and len(w) > 1 and w.lower() not in COMMON_CAPS:
                out.add(re.sub(r"'s$", "", w.lower()))
            start = False
    return out


def check(src, out, task):
    """Returns a list of problems (empty if the rewrite keeps the facts)."""
    probs = []
    sn, on = numbers(src), numbers(out)
    sa, oa = names(src), names(out)
    if on - sn:
        probs.append("new numbers " + ",".join(sorted(on - sn)))
    has = lambda n, t: re.search(r"\b" + re.escape(n) + r"\b", t.lower()) is not None
    new_names = {n for n in oa - sa if not has(n, src)}
    if new_names:
        probs.append("new names " + ",".join(sorted(new_names)))
    if task != "summary":
        if sn - on:
            probs.append("lost numbers " + ",".join(sorted(sn - on)))
        lost = {n for n in sa if not has(n, out)}
        if lost:
            probs.append("lost names " + ",".join(sorted(lost)))
    return probs


def shape(src, out, task):
    sw, ow = len(src.split()), len(out.split())
    if not out.strip():
        return "empty"
    if task == "keypoints":
        lines = [l for l in out.split("\n") if l.strip()]
        if len(lines) < 2 or not all(l.lstrip().startswith(("- ", "• ", "* ")) for l in lines):
            return "not a list"
    if task == "summary":
        if len(re.findall(r"[.!?](\s|$)", out.strip())) > 2 or ow > 0.6 * sw:
            return "too long for a summary"
    if task == "short" and ow > 0.8 * sw:
        return "not shorter"
    if task == "long" and ow < 1.1 * sw:
        return "not longer"
    if task in ("formal", "rephrase") and not (0.5 * sw <= ow <= 1.8 * sw):
        return "length way off"
    return None
