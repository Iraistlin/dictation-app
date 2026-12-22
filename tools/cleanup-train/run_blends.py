"""Makes and scores every blend in blend.json (run by blend-eval.yml).

blend.json names trained rounds by a short name and their run ids, then lists
blends. Each blend gives every round's share of the change to the weights
(shares add up to 1), a quantization, whether to use an importance matrix,
and which rewrite sets to write for the judge. The model in the apps is
scored first, on the same sets.

Needs MERGE_PY (python with MLX or torch), CONV_PY (python for llama.cpp's
converter) and LLAMA_CPP (its source folder) in the environment, and each
round's rewrite-train artifact unpacked in runs/NAME.
"""

import json
import os
import subprocess
import sys

with open("tools/cleanup-train/blend.json") as f:
    P = json.load(f)
BASE = P.get("base", "openbmb/MiniCPM5-1B")
SETS = P.get("sets", ["cases", "hard", "fresh", "fresh2"])
REWRITE_FILES = {
    "dictations": "testdata/rewrite-eval/dictations.txt",
    "fresh2": "testdata/rewrite-eval/fresh2.txt",
}


def sh(*cmd, check=True):
    print("+", " ".join(cmd), flush=True)
    return subprocess.run(cmd, check=check)


def score(label, model, rewrites, retry=False, variants=()):
    for s in SETS:
        sh("tools/cleanup-train/eval_gguf.sh", f"{label} {s}", model, "trained", f"testdata/cleanup-eval/{s}.txt",
           check=False)
    if sys.platform == "darwin":
        for r in rewrites:
            sh("tools/cleanup-train/rewrite_gguf.sh", f"{label} rewrites {r}", model, REWRITE_FILES[r], check=False)
            if retry:
                os.environ["RETRY"] = "1"
                sh("tools/cleanup-train/rewrite_gguf.sh", f"{label} rewrites {r} retry", model, REWRITE_FILES[r],
                   check=False)
                del os.environ["RETRY"]
        # sampling variants: {"name", "args": rewrite_eval.py run options, "retry": bool}
        for v in variants:
            for r in v.get("sets", rewrites):
                os.environ["RW_ARGS"] = " ".join(v["args"])
                if v.get("retry", True):
                    os.environ["RETRY"] = "1"
                sh("tools/cleanup-train/rewrite_gguf.sh", f"{label} rewrites {r} {v['name']}", model, REWRITE_FILES[r],
                   check=False)
                os.environ.pop("RETRY", None)
                del os.environ["RW_ARGS"]


def calibration(shuffle=False):
    """Text for the importance matrix: training examples in the model's own chat format.
    shuffle: a random spread of each file rather than its first rows."""
    name = "calib-shuffled.txt" if shuffle else "calib.txt"
    if not os.path.exists(name):
        first = next(iter(P["runs"]))
        sh(os.environ["CONV_PY"], "-I", "tools/cleanup-train/calib.py", *(["--shuffle"] if shuffle else []),
           f"runs/{first}/rewrites.jsonl", "calib-cleanup/train.jsonl", name)
    return name


def make(b):
    """Folds the blend into one model and quantizes it; returns the GGUF's name."""
    quant = b.get("quant", "Q4_K_M")
    assert abs(sum(b["mix"].values()) - 1) < 0.02, b["name"]
    args = [f"runs/{r}/adapter={w}" for r, w in b["mix"].items()]
    sh(os.environ["MERGE_PY"], "tools/cleanup-train/merge.py", BASE, args[0], "merged", *args[1:])
    sh(os.environ["CONV_PY"], os.path.join(os.environ["LLAMA_CPP"], "convert_hf_to_gguf.py"), "merged",
       "--outtype", "f16", "--outfile", "f16.gguf")
    out = f"blend-{b['name']}-{quant}.gguf"
    q = ["llama-quantize"]
    if b.get("imatrix"):
        sh("llama-imatrix", "-m", "f16.gguf", "-f", calibration(b.get("imatrix") == "shuffled"), "-o", "imatrix.gguf", "-c", "512",
           "--chunks", "200", "-ngl", "99")
        q += ["--imatrix", "imatrix.gguf"]
    sh(*q, "f16.gguf", out, quant)
    return out


def main():
    if not (os.environ.get("SKIP_APP") or P.get("skip_app")):
        sh("curl", "-sfL", "-o", "app-model.gguf", os.environ["APP_MODEL"])
        score("App model", "app-model.gguf", P.get("app_rewrites", []))
        os.remove("app-model.gguf")
    for b in P["blends"]:
        try:  # one blend failing shouldn't lose the others' scores
            if b.get("url"):  # a published model: no need to blend it again
                out = f"blend-{b['name']}.gguf"
                sh("curl", "-sfL", "-o", out, b["url"])
            else:
                out = make(b)
        except (subprocess.CalledProcessError, OSError, AssertionError) as e:
            print("blend", b["name"], "failed:", e, flush=True)
            continue
        finally:
            sh("rm", "-rf", *(os.path.abspath(p) for p in ("merged", "f16.gguf", "imatrix.gguf")))
        score(f"Blend {b['name']}", out, b.get("rewrites", []), b.get("retry", False), b.get("variants", ()))
    sh("ls", "-la", *[f for f in os.listdir(".") if f.endswith(".gguf")])


main()
