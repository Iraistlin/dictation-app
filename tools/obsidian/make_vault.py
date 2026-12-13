"""Makes the repo itself an Obsidian vault, with the Graphify code map as notes.

Open the repo folder as a vault: the file list shows the real folders and code
(every file type is shown). This script reads graphify-out/graph.json and writes
code-map/: one note per source file, filed by area (phone app, Mac app, shared
rules, training, builds, docs), each linking to the real file it describes and
to the files it connects to. It also writes the vault settings in .obsidian/
(show code files, leave build output out, Graph view colors by area, real files
shown as nodes). Graph view then draws the actual files and how they connect.

Graphify's own Obsidian export makes a note for every function (about 1,800),
which is too busy to read; this keeps it to files.

Run from the repo root after `graphify update .`:
    python3 tools/obsidian/make_vault.py
The "Refresh the code map" workflow runs it on main, so pulling the repo updates it.
"""

import json
import os
import shutil
from collections import Counter, defaultdict

GRAPH = "graphify-out/graph.json"
OUT = "code-map"
SETTINGS = ".obsidian"

# Left out of search and Graph view: build output, caches and machine-made files.
EXCLUDED = [
    "build/",
    ".gradle/",
    ".kotlin/",
    "mac/.build/",
    "graphify-out/",
    "app/src/main/jniLibs/",
    "crispasr/",
    "build-android/",
    "engine-mac/",
    "model/",
    "out/",
    "ktlint-baseline.xml",
    "swiftlint-baseline.json",
]

# Real files by area, for Graph view colors (first match wins, so Mac comes before
# the phone: "Mac app/" contains "app/").
REAL_PATHS = {
    "Shared rules": ["textcore/", "mac/Sources/DictationText/", "mac/Tests/", "testdata/"],
    "Mac app": ["mac/"],
    "Phone app": ["app/"],
    "Training": ["tools/", "llm-cli/"],
    "Builds": [],
    "Docs": ["docs/"],
}
GRAPH_ORDER = ["Shared rules", "Mac app", "Phone app", "Training", "Builds", "Docs"]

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
        shutil.rmtree(OUT)
    os.makedirs(OUT)
    os.makedirs(SETTINGS, exist_ok=True)

    per_area = defaultdict(list)
    for f in files:
        ar = area(f)
        per_area[ar].append(f)
        # Obsidian skips folders that start with a dot, so those files get no link.
        real = f"[[{f}]]" if not any(part.startswith(".") for part in f.split("/")) else f"`{f}`"
        lines = [f"# {names[f]}", "", f"File: {real} · {ar}", ""]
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
        "A map of the dictation app, made from the Graphify code map. Each note is one file of the repo:",
        "it links to the real file and to the files it calls, uses or imports. Open Graph view (Cmd+G)",
        "to see the real files and how they connect, colored by area. The folders beside this one are",
        "the app's actual code. The map is rebuilt from the code after every change on main.",
        "",
    ]
    start += [f"- [[{ar}]]: {blurb} ({len(per_area.get(ar, []))} files)" for ar, _, blurb in AREAS]
    with open(os.path.join(OUT, "Start here.md"), "w", encoding="utf-8") as out:
        out.write("\n".join(start) + "\n")

    colors = dict((ar, color) for ar, color, _ in AREAS)
    groups = []
    for ar in GRAPH_ORDER:
        query = " OR ".join([f'path:"{OUT}/{ar}"'] + [f'path:"{p}"' for p in REAL_PATHS[ar]])
        groups.append({"query": query, "color": {"a": 1, "rgb": colors[ar]}})
    graph_settings = {
        "colorGroups": groups,
        "showAttachments": True,
        "hideUnresolved": True,
        "showOrphans": False,
        "showArrow": False,
    }
    app_settings = {
        "showUnsupportedFiles": True,
        "userIgnoreFilters": EXCLUDED,
        "alwaysUpdateLinks": False,
    }
    for name, data in (("graph.json", graph_settings), ("app.json", app_settings)):
        with open(os.path.join(SETTINGS, name), "w", encoding="utf-8") as out:
            json.dump(data, out, indent=2)
            out.write("\n")
    print(f"Obsidian vault: the repo, with {len(files)} file notes in {OUT}/")


if __name__ == "__main__":
    main()
