"""Turns the Graphify code map into an Obsidian vault you can browse with Graph view.

Reads graphify-out/graph.json and writes docs/obsidian/: one note per source file,
filed by area (phone app, Mac app, shared rules, training, builds, docs), each
saying what the file is, what it defines and which files it connects to as
[[links]]. Obsidian's Graph view then draws the whole app, colored by area.

Graphify's own Obsidian export makes a note for every function (about 1,800),
which is too busy to read; this keeps it to files.

Run from the repo root after `graphify update .`:
    python3 tools/obsidian/make_vault.py
The "Refresh the code map" workflow runs it on main, so the vault stays current.
"""

import json
import os
import shutil
from collections import Counter, defaultdict

GRAPH = "graphify-out/graph.json"
OUT = "docs/obsidian"

# Area folder, its color in Graph view, and a line for the start page.
AREAS = [
    ("Phone app", 0x4C9AFF, "The Android app: screens, recording, the speech engine and the text model."),
    ("Mac app", 0xB07CFF, "The Mac app: the window, the hotkey pill, typing into other apps, and the engines."),
    (
        "Shared rules",
        0x36B37E,
        "Voice commands, cleanup and your words, written once for the phone and once for the Mac.",
    ),
    ("Training", 0xFFAB00, "Making examples, training the text model and grading it."),
    ("Builds", 0xFF5630, "GitHub Actions workflows that build, test and release both apps."),
    ("Docs", 0x8993A4, "Notes and guides in the repo."),
]

# What a link between two files means, in plain words.
RELATIONS = {
    "calls": "calls",
    "indirect_call": "calls",
    "dispatches_to": "calls",
    "references": "uses",
    "imports": "imports",
    "imports_from": "imports",
    "implements": "implements",
    "inherits": "builds on",
    "case_of": "uses",
    "method": "uses",
    "contains": "uses",
    "rationale_for": "explains",
}

REVERSED = {
    "calls": "called by",
    "uses": "used by",
    "imports": "imported by",
    "implements": "implemented by",
    "builds on": "built on by",
    "explains": "explained by",
}


def area(path):
    if path.startswith(("textcore/", "mac/Sources/DictationText/", "mac/Tests/", "testdata/")):
        return "Shared rules"
    if path.startswith("app/"):
        return "Phone app"
    if path.startswith("mac/"):
        return "Mac app"
    if path.startswith(("tools/", "llm-cli/")):
        return "Training"
    if path.startswith(".github/"):
        return "Builds"
    return "Docs"


def note_names(files):
    """A short, unique note name per file: the file name, or more of its path when two share one."""
    by_base = defaultdict(list)
    for f in files:
        # No dots in note names: Obsidian would read "Main.kt" in a link as a file of type .kt.
        stem, ext = os.path.splitext(os.path.basename(f))
        base = f"{stem} · {ext[1:]}" if ext and stem else os.path.basename(f).replace(".", "")
        by_base[base.replace(".", "·")].append(f)
    names = {}
    for base, paths in by_base.items():
        for f in paths:
            if len(paths) == 1:
                names[f] = base
            else:
                parent = os.path.basename(os.path.dirname(f)) or "root"
                names[f] = f"{base} ({parent})"
    # Two files can still share "name (folder)"; fall back to the whole path.
    seen = Counter(names.values())
    for f, n in names.items():
        if seen[n] > 1:
            names[f] = f.replace("/", " ∕ ").replace(".", "·")
    return {f: n.replace("[", "(").replace("]", ")").replace("#", "").replace("|", "-") for f, n in names.items()}


def main():
    g = json.load(open(GRAPH, encoding="utf-8"))
    nodes = {n["id"]: n for n in g["nodes"]}
    file_of = {i: n.get("source_file") for i, n in nodes.items() if n.get("source_file")}
    files = sorted(set(file_of.values()))
    names = note_names(files)

    about, defines = {}, defaultdict(list)
    for n in sorted(g["nodes"], key=lambda n: (n.get("source_file", ""), n.get("source_location", ""))):
        f = n.get("source_file")
        if not f:
            continue
        if n.get("file_type") == "rationale":
            about.setdefault(f, n["label"])
        elif n.get("file_type") == "code" and n.get("_callable_class"):
            defines[f].append(n["label"])

    links = defaultdict(Counter)  # file -> Counter of (other file, plain relation)
    for e in g["links"]:
        a, b = file_of.get(e["source"]), file_of.get(e["target"])
        if a and b and a != b:
            rel = RELATIONS.get(e.get("relation"), "uses")
            links[a][(b, rel)] += 1
            links[b][(a, REVERSED[rel])] += 1

    if os.path.isdir(OUT):
        for entry in os.listdir(OUT):
            if entry != ".obsidian":
                p = os.path.join(OUT, entry)
                shutil.rmtree(p) if os.path.isdir(p) else os.remove(p)
    os.makedirs(os.path.join(OUT, ".obsidian"), exist_ok=True)

    per_area = defaultdict(list)
    for f in files:
        ar = area(f)
        per_area[ar].append(f)
        lines = [f"# {names[f]}", "", f"`{f}` · {ar}", ""]
        if f in about:
            lines += [about[f], ""]
        if defines[f]:
            shown = sorted(set(defines[f]))
            more = f" and {len(shown) - 12} more" if len(shown) > 12 else ""
            lines += ["**Defines:** " + ", ".join(shown[:12]) + more, ""]
        lines += [f"Part of [[{ar}]].", ""]
        if links[f]:
            lines += ["## Connects to", ""]
            grouped = defaultdict(list)
            for (other, rel), count in links[f].items():
                grouped[other].append((rel, count))
            for other in sorted(grouped, key=lambda o: (-sum(c for _, c in grouped[o]), o)):
                kinds = ", ".join(f"{rel} ×{c}" if c > 1 else rel for rel, c in sorted(grouped[other]))
                lines.append(f"- [[{names[other]}]]: {kinds}")
            lines.append("")
        folder = os.path.join(OUT, ar)
        os.makedirs(folder, exist_ok=True)
        with open(os.path.join(folder, names[f] + ".md"), "w", encoding="utf-8") as out:
            out.write("\n".join(lines))

    for ar, color, blurb in AREAS:
        lines = [f"# {ar}", "", blurb, "", "Back to [[Start here]].", ""]
        lines += [f"- [[{names[f]}]]" for f in per_area.get(ar, [])]
        with open(os.path.join(OUT, ar + ".md"), "w", encoding="utf-8") as out:
            out.write("\n".join(lines) + "\n")

    start = [
        "# Start here",
        "",
        "A map of the dictation app, made from the Graphify code map. Each note is one file of the repo;",
        "its links are the files it calls, uses or imports. Open Graph view (the graph icon on the left)",
        "to see it all, colored by area. It is rebuilt from the code after every change on main.",
        "",
    ]
    start += [f"- [[{ar}]]: {blurb} ({len(per_area.get(ar, []))} files)" for ar, _, blurb in AREAS]
    with open(os.path.join(OUT, "Start here.md"), "w", encoding="utf-8") as out:
        out.write("\n".join(start) + "\n")

    graph_settings = {
        "colorGroups": [{"query": f'path:"{ar}"', "color": {"a": 1, "rgb": color}} for ar, color, _ in AREAS],
        "showOrphans": False,
        "showArrow": False,
    }
    with open(os.path.join(OUT, ".obsidian", "graph.json"), "w", encoding="utf-8") as out:
        json.dump(graph_settings, out, indent=2)
        out.write("\n")
    print(f"Obsidian vault: {len(files)} file notes in {OUT}/")


if __name__ == "__main__":
    main()
