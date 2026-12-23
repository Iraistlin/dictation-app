"""Scores dictation cleanup on testdata/cleanup-eval/cases.txt.

Every case first goes through a Python copy of the app's cleanup rules (um/uh
and doubled words). "rules" stops there. "model" then asks a llama-server for
a cleaned version and keeps it only if it passes the guard: the reply's words
must be the input's words in order with some left out (nothing added or
changed), and at least half the words must remain. Otherwise the rules
output stands.

Usage: cleanup_eval.py CASES [--server URL] [--mode rules|model]
       [--prompt trained|fewshot] [--label NAME] [--json OUT]
"""

import argparse
import json
import os
import re
import statistics
import sys
import time
import urllib.request

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import strict_guard  # noqa: E402

TRAINED_SYSTEM = (
    "Clean up this dictation. Remove filler words, repeated words, false starts and words "
    "the speaker corrected. Fix punctuation and capitals, write money, times, dates and "
    "percentages in digits, and put spoken lists on separate lines. Keep every other word "
    "and every line break exactly as they are."
)

FEWSHOT_SYSTEM = TRAINED_SYSTEM + (
    ' Remove "like", "you know" and "I mean" only when they are fillers; keep them when they '
    'carry meaning ("this is like that", "do you know", "I mean it"). When the speaker '
    'corrects themselves ("Tuesday, no, Wednesday"), keep only the correction. Reply with the '
    "cleaned text only."
)

FEWSHOT = [
    ("So we were, like, totally lost by then.", "So we were totally lost by then."),
    ("I feel like this is like the last one.", "I feel like this is like the last one."),
    ("You know, we could, we could just walk there.", "We could just walk there."),
    ("Do you know if the store is open?", "Do you know if the store is open?"),
    ("Book it for Friday, no, Saturday at seven.", "Book it for Saturday at seven."),
    ("I mean, it's fine, I mean it.", "It's fine, I mean it."),
    ("the room is two hundred dollars a night is that ok", "The room is $200 a night. Is that OK?"),
    ("Groceries one apples two rice three coffee", "Groceries:\n1. Apples\n2. Rice\n3. Coffee"),
    ("Hi Dana\nI'll send it um tonight", "Hi Dana\nI'll send it tonight."),
]

FILLERS = {"um", "umm", "uh", "uhh", "uhm", "er", "erm", "hmm", "mm", "mhm"}
KEEP_DOUBLED = {"that", "had", "very", "really", "so", "no", "bye", "ha", "is", "do", "knock", "well"}


def key(w):
    return re.sub(r"[^a-z0-9']", "", w.lower().replace("’", "'"))


COMMANDS = sorted(
    [
        (("new", "paragraph"), "para"),
        (("next", "paragraph"), "para"),
        (("new", "line"), "line"),
        (("newline",), "line"),
        (("next", "line"), "line"),
        (("scratch", "that"), "scratch"),
        (("delete", "that"), "scratch"),
        (("full", "stop"), "."),
        (("period",), "."),
        (("comma",), ","),
        (("question", "mark"), "?"),
        (("exclamation", "point"), "!"),
        (("exclamation", "mark"), "!"),
        (("colon",), ":"),
        (("semicolon",), ";"),
    ],
    key=lambda c: -len(c[0]),
)
LITERAL_BEFORE = {
    "a",
    "an",
    "the",
    "this",
    "that",
    "these",
    "those",
    "each",
    "every",
    "one",
    "any",
    "no",
    "my",
    "your",
    "his",
    "her",
    "its",
    "our",
    "their",
    "per",
    "same",
    "first",
    "last",
}
LITERAL_AFTER = {"of", "in", "for", "when", "where", "is", "was", "to", "that", "and", "has", "had"}


RESTART_FIRST = {"the", "a", "an", "my", "your", "our", "their", "some"}
RESTART_DETS = {"the", "a", "an", "my", "your", "his", "her", "our", "their", "this", "that", "these", "those", "some"}
RESTART_PREPS = {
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
}
RESTART_POSS = {"my", "your", "his", "her", "our", "their"}
# Verbs that start a request ("Tell, uh, ask Priya"). Leaves out words that are also calls to attention
# ("stop", "wait", "look", "come", "go", "see", "listen").
RESTART_VERBS = {
    "tell",
    "ask",
    "send",
    "forward",
    "call",
    "text",
    "email",
    "bring",
    "take",
    "get",
    "grab",
    "put",
    "move",
    "set",
    "check",
    "buy",
    "pick",
    "give",
    "show",
    "add",
    "book",
    "cancel",
    "find",
    "make",
    "remind",
    "write",
    "read",
    "open",
    "close",
    "turn",
    "pay",
    "order",
    "invite",
    "schedule",
    "drop",
}
RESTART_WH = {"what", "where", "when", "who", "why", "how", "which"}
RESTART_AUX = {
    "did",
    "do",
    "does",
    "is",
    "are",
    "was",
    "were",
    "can",
    "could",
    "will",
    "would",
    "should",
    "has",
    "have",
}


def restarts(ws):
    """Drops the plainest false starts before anything else runs: a cut-off word said again in full
    ("res-, reschedule", "the stap- the stapler") and a little word swapped for another of its kind
    ("a, the cake", "the, my charger", "on the, under the mat")."""
    out = []
    i = 0
    while i < len(ws):
        w = ws[i]
        m = re.fullmatch(r"([A-Za-z]{2,8})-,?", w)
        if m:
            frag = m.group(1).lower()
            ahead = [key(x) for x in ws[i + 1 : i + 3]]
            if any(a.startswith(frag) and len(a) > len(frag) for a in ahead):
                i += 1
                continue

        def ok_after(j):  # the swapped-in word isn't the start of a list ("this, that, and the other")
            return j + 1 >= len(ws) or (not ws[j].endswith(",") and key(ws[j + 1]) not in ("and", "or"))

        if (
            w.endswith(",")
            and key(w) in RESTART_FIRST
            and i + 1 < len(ws)
            and key(ws[i + 1]) in RESTART_DETS
            and key(ws[i + 1]) != key(w)
            and ok_after(i + 1)
        ):
            i += 1
            continue
        if (
            i + 3 < len(ws)
            and key(w) in RESTART_PREPS
            and ws[i + 1].endswith(",")
            and key(ws[i + 1]) in RESTART_DETS
            and key(ws[i + 2]) in RESTART_PREPS
            and key(ws[i + 3]) in RESTART_DETS
            and ok_after(i + 3)
            and not w.endswith(",")
        ):
            i += 2
            continue
        starts = i == 0 or ws[i - 1][-1:] in ".?!"
        nxt = i + 1
        while nxt < len(ws) and key(ws[nxt]) in FILLERS:
            nxt += 1
        # "Tell, uh, ask Priya": a request verb swapped for another
        if (
            starts
            and w.endswith(",")
            and key(w) in RESTART_VERBS
            and nxt < len(ws)
            and key(ws[nxt]) in RESTART_VERBS
            and key(ws[nxt]) != key(w)
            and ok_after(nxt)
        ):
            i += 1
            continue
        # "my brother's, my cousin": an owner swapped for another
        if (
            i + 3 < len(ws)
            and key(w) in RESTART_POSS | RESTART_FIRST
            and not w.endswith(",")
            and ws[i + 1].endswith("'s,")
            and key(ws[i + 2]) in RESTART_POSS
            and ok_after(i + 3)
        ):
            i += 2
            continue
        # "Where did, when did you": a question word swapped for another before the question went anywhere
        if starts and key(w) in RESTART_WH and not w.endswith(","):
            j = i + 1
            while j < min(len(ws), i + 3) and not ws[j].endswith(","):
                j += 1
            mid = [key(x) for x in ws[i + 1 : j + 1]]
            if (
                j < min(len(ws), i + 3)
                and j + 1 < len(ws)
                and all(m in RESTART_AUX for m in mid)
                and key(ws[j + 1]) in RESTART_WH
                and key(ws[j + 1]) != key(w)
            ):
                i = j + 1
                continue
        out.append(w)
        i += 1
    return out


def rules(text):
    """A Python copy of DictationFormatter's main parts: um/uh, doubled words, plain
    restarts and the voice commands. Close enough to score against; the Kotlin and
    Swift versions are the real ones."""
    ws = re.sub(r"\n", " \n ", text).split(" ")
    ws = restarts([w for w in ws if w.strip() or w == "\n"])
    out = []  # strings; "\n" items are line breaks

    def cap_next():
        return not out or out[-1] in ("\n", "\n\n") or out[-1][-1:] in ".?!"

    i = 0
    while i < len(ws):
        w = ws[i]
        if w == "\n":
            out.append("\n")
            i += 1
            continue
        k = key(w)
        cmd = None
        for phrase, kind in COMMANDS:
            n = len(phrase)
            if tuple(key(x) for x in ws[i : i + n]) != phrase:
                continue
            # "new, line" is two words, not a command.
            if any(re.search(r"[^\w']$", x) for x in ws[i : i + n - 1]):
                continue
            cmd = (phrase, kind)
            break
        if cmd:
            phrase, kind = cmd
            n = len(phrase)
            last = ws[i + n - 1]
            after = ws[i + n] if i + n < len(ws) else None
            before = ws[i - 1] if i > 0 else None
            if kind == "scratch":
                is_cmd = after is None or bool(re.search(r"[^\w']$", last)) or after[:1].isupper()
            elif after is None:
                is_cmd = True
            elif before is not None and re.fullmatch(r"[\w']+", before) and key(before) in LITERAL_BEFORE:
                is_cmd = False
            elif n == 1 and re.fullmatch(r"[\w']+", last) and key(after) in LITERAL_AFTER:
                is_cmd = False
            else:
                is_cmd = True
            if is_cmd:
                if kind == "scratch":
                    j = len(out) - 1
                    if j >= 0 and out[j][-1:] in ".?!":
                        j -= 1
                    while j >= 0 and out[j][-1:] not in ".?!" and out[j] not in ("\n", "\n\n"):
                        j -= 1
                    del out[j + 1 :]
                elif kind in ("line", "para"):
                    if out and out[-1][-1:] in ",;":
                        out[-1] = out[-1][:-1]
                    out.append("\n" if kind == "line" else "\n\n")
                elif out:
                    out[-1] = out[-1].rstrip(",.;:?!") + kind
                i += n
                continue
        if k in FILLERS:
            end = "".join(ch for ch in w if ch in ".?!")
            if end and out:
                out[-1] = out[-1].rstrip(",") + end
            elif w.endswith(",") and out and out[-1].endswith(","):
                out[-1] = out[-1][:-1]
            i += 1
            continue
        if i + 1 < len(ws) and re.fullmatch(r"[\w']+", w) and k == key(ws[i + 1]) and k not in KEEP_DOUBLED:
            i += 1
            continue
        if cap_next() and w[:1].islower():
            w = w[0].upper() + w[1:]
        out.append(w)
        i += 1
    s = ""
    for t in out:
        if t.startswith("\n"):
            s = s.rstrip(" ") + t
        else:
            s += ("" if not s or s.endswith("\n") else " ") + t
    return re.sub(r"^[,\s]+", "", s)


NUM = {
    w: i
    for i, w in enumerate(
        "zero one two three four five six seven eight nine ten eleven twelve thirteen "
        "fourteen fifteen sixteen seventeen eighteen nineteen".split()
    )
}
NUM.update({w: 10 * (i + 2) for i, w in enumerate("twenty thirty forty fifty sixty seventy eighty ninety".split())})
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
    "twentieth": 20,
    "thirtieth": 30,
}
SCALE = {"hundred": 100, "thousand": 1000, "million": 1000000}


def norm_numbers(ws):
    """Turns spoken numbers into digits so "twenty five dollars" and "$25" compare equal."""
    out, cur, have, last_small = [], 0, False, None

    def flush():
        nonlocal cur, have, last_small
        if have:
            out.append(str(cur))
        cur, have, last_small = 0, False, None

    for i, w in enumerate(ws):
        if w in NUM:
            v = NUM[w]
            if have and (last_small is not None and (v >= 10 or last_small < 10 or last_small % 10)):
                flush()
            cur += v
            have = True
            last_small = v
        elif w in SCALE and have:
            cur *= SCALE[w]
            last_small = None
        elif w in ORD:
            flush()
            out.append(str(ORD[w]))
        elif w == "and" and have and i + 1 < len(ws) and ws[i + 1] in NUM:
            continue  # "one hundred and five", but not "at ten and he"
        else:
            flush()
            out.append(w)
    flush()
    return out


def words(s):
    """Words for comparing: lower case, no punctuation, numbers as digits."""
    s = s.replace("’", "'").lower()
    s = re.sub(r"\$(\d[\d,]*)", lambda m: m.group(1).replace(",", "") + " dollars", s)
    s = re.sub(r"(\d),(\d{3})", r"\1\2", s)
    s = re.sub(r"(\d)%", r"\1 percent", s)
    s = re.sub(r"(\d)(st|nd|rd|th)\b", r"\1", s)
    s = re.sub(r"\b([ap])\.?m\.?(?=\W|$)", r"\1m", s)
    s = re.sub(r"(\d)(am|pm)\b", r"\1 \2", s)
    ws = re.findall(r"[a-z']+|\d+", s)
    ws = [w.strip("'") for w in ws if w.strip("'")]
    return norm_numbers(ws)


def layout(s):
    """Text as it should look: spaces tidied, quotes plain, line breaks kept."""
    s = s.replace("’", "'").replace("“", '"').replace("”", '"')
    lines = [re.sub(r"[ \t]+", " ", l).strip() for l in s.strip().split("\n")]
    return "\n".join(lines)


def subsequence(small, big):
    it = iter(big)
    return all(any(w == x for x in it) for w in small)


# Words that start a spoken correction, after words() has run.
CUE_WORDS = {"wait", "no", "sorry", "actually", "mean", "scratch", "rather", "make", "meant"}


def only_deletions(src, out):
    """The reply only takes words out. After a correction cue, the corrected words may also
    move up to where the mistake was ("two dozen eggs, wait, make that three dozen" to
    "three dozen eggs")."""
    s, o = words(src), words(out)
    if subsequence(o, s):
        return True
    cues = [i for i, w in enumerate(s) if w in CUE_WORDS]
    if not cues or len(s) > 40 or not CORRECTION_CUE.search(src):
        return False
    for a in range(cues[0] + 1, len(s)):
        for b in range(a + 1, len(s) + 1):
            rest = s[:a] + s[b:]
            if any(subsequence(o, rest[:p] + s[a:b] + rest[p:]) for p in range(a)):
                return True
    return False


# A spoken correction ("left, wait, right") can rightly remove half the words,
# so with one of these cues the cleanup may keep as little as 30%.
CORRECTION_CUE = re.compile(r"\b(wait|no|sorry|actually|i mean|scratch that|rather|make that|i meant)\b", re.I)


# Marks people say out loud ("open paren", "slash"); the model may not take them out or turn them into words.
KEPT_SYMBOLS = ["(", ")", "[", "]", "{", "}", "/", '"“”']


def guarded(src, reply):
    if not reply.strip():
        return src, "empty"
    if not only_deletions(src, reply):
        return src, "changed words"
    # A cut the word check reads as false starts ("So I was, the thing we, we need ...") may go as low too.
    floor = 0.3 if CORRECTION_CUE.search(src) or strict_guard.check(src, reply) == [] else 0.5
    if len(words(reply)) < floor * len(words(src)):
        return src, "cut too much"
    if reply.count("\n") < src.count("\n"):
        return src, "dropped a line break"
    if any(sum(c in g for c in reply) < sum(c in g for c in src) for g in KEPT_SYMBOLS):
        return src, "dropped a symbol"
    # The stricter word check, as in the apps: real words the model dropped go back in.
    return strict_guard.apply(src, reply), None


def parse_cases(path):
    cases, cur = [], {}
    for raw in open(path, encoding="utf-8").read().split("\n") + [""]:
        line = raw.rstrip()
        if not line:
            if cur:
                cases.append(cur)
                cur = {}
            continue
        if line.startswith("#"):
            continue
        k, _, v = line.partition(":")
        v = v[1:] if v.startswith(" ") else v
        v = v.replace("\\n", "\n")
        if k == "want":
            cur.setdefault("want", []).append(v)
        else:
            cur[k] = v
    for c in cases:
        assert {"name", "area", "kind", "in", "want"} <= c.keys(), c
    return cases


def ask(server, text, prompt):
    if prompt == "trained":
        messages = [{"role": "system", "content": TRAINED_SYSTEM}]
    else:
        messages = [{"role": "system", "content": FEWSHOT_SYSTEM}]
        for a, b in FEWSHOT:
            messages += [{"role": "user", "content": a}, {"role": "assistant", "content": b}]
    messages.append({"role": "user", "content": text})
    body = {
        "messages": messages,
        "temperature": 0,
        "max_tokens": 200,
        "cache_prompt": True,
        "chat_template_kwargs": {"enable_thinking": False},
    }
    req = urllib.request.Request(
        server + "/v1/chat/completions", data=json.dumps(body).encode(), headers={"Content-Type": "application/json"}
    )
    t0 = time.perf_counter()
    with urllib.request.urlopen(req, timeout=300) as r:
        data = json.load(r)
    ms = (time.perf_counter() - t0) * 1000
    reply = data["choices"][0]["message"].get("content") or ""
    reply = re.sub(r"<think>.*?</think>", "", reply, flags=re.S).strip().strip('"').strip()
    return reply, ms


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("cases")
    ap.add_argument("--server", default="http://127.0.0.1:8080")
    ap.add_argument("--mode", choices=["rules", "model"], default="model")
    ap.add_argument("--prompt", choices=["trained", "fewshot"], default="trained")
    ap.add_argument("--label", default="")
    ap.add_argument("--json")
    a = ap.parse_args()
    cases = parse_cases(a.cases)
    rows, times, guard = [], [], {}
    for c in cases:
        base = rules(c["in"])
        out, why, raw = base, None, ""
        if a.mode == "model":
            raw, ms = ask(a.server, base, a.prompt)
            times.append(ms)
            out, why = guarded(base, raw)
            if why:
                guard[why] = guard.get(why, 0) + 1
        if c.get("exact") == "yes":
            ok = any(layout(out) == layout(w) for w in c["want"])
        else:
            ok = any(words(out) == words(w) for w in c["want"])
        # content lost: a word every acceptable answer has is missing from the result
        need = set.intersection(*[set(words(w)) for w in c["want"]])
        lost = sorted(need - set(words(out)))
        rows.append(
            {
                "name": c["name"],
                "area": c["area"],
                "kind": c["kind"],
                "in": c["in"],
                "out": out,
                "raw": raw,
                "guard": why,
                "ok": ok,
                "lost": lost,
            }
        )
        mark = "ok  " if ok else ("LOST" if lost else "miss")
        print(
            f"{mark} [{c['area']}/{c['kind']}] {c['in']!r}\n     -> {out!r}"
            + (f"  (guard: {why}; model said {raw!r})" if why else "")
        )
    scored = [r for r in rows if r["kind"] != "unsure"]
    total = sum(r["ok"] for r in scored)
    by = lambda f: {
        k: f"{sum(r['ok'] for r in scored if r[f] == k)}/{sum(1 for r in scored if r[f] == k)}"
        for k in sorted({r[f] for r in scored})
    }
    keep_changed = sum(1 for r in scored if r["kind"] == "keep" and not r["ok"])
    lost = sum(1 for r in scored if r["lost"])
    med = statistics.median(times) if times else 0
    summary = {
        "label": a.label or a.mode,
        "score": f"{total}/{len(scored)}",
        "by_kind": by("kind"),
        "by_area": by("area"),
        "keep_changed": keep_changed,
        "content_lost": lost,
        "guard": guard,
        "median_ms": round(med),
    }
    print("RESULT " + json.dumps(summary))
    if a.json:
        json.dump({"summary": summary, "rows": rows}, open(a.json, "w"), indent=1)


if __name__ == "__main__":
    main()
