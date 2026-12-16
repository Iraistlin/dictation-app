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
import json, os, subprocess, sys

P = json.load(open("tools/cleanup-train/blend.json"))
SETS = P.get("sets", ["cases", "hard", "fresh", "fresh2"])
REWRITE_FILES = {"dictations": "testdata/rewrite-eval/dictations.txt",
                 "fresh2": "testdata/rewrite-eval/fresh2.txt"}


def sh(*cmd, check=True):
    print("+", " ".join(cmd), flush=True)
    return subprocess.run(cmd, check=check)


def score(label, model, rewrites):
    for s in SETS:
        sh("tools/cleanup-train/eval_gguf.sh", f"{label} {s}", model, "trained",
           f"testdata/cleanup-eval/{s}.txt", check=False)
    if sys.platform == "darwin":
        for r in rewrites:
            sh("tools/cleanup-train/rewrite_gguf.sh", f"{label} rewrites {r}", model, REWRITE_FILES[r],
               check=False)


def calibration():
    """Text the importance matrix is measured on: training examples in the
    model's own chat format, so the weights that matter for this job keep
    the most precision when quantized."""
    if os.path.exists("calib.txt"):
        return "calib.txt"
    from transformers import AutoTokenizer  # in the converter's environment
    tok = AutoTokenizer.from_pretrained(P.get("base", "openbmb/MiniCPM5-1B"), trust_remote_code=True)
    rows = []
    first = next(iter(P["runs"]))
    for path, n in ((f"runs/{first}/rewrites.jsonl", 300), ("calib-cleanup/train.jsonl", 300)):
        if os.path.exists(path):
            rows += [json.loads(l) for l in open(path) if l.strip()][:n]
    with open("calib.txt", "w") as f:
        for r in rows:
            f.write(tok.apply_chat_template(r["messages"], tokenize=False) + "\n")
    print("calibration rows", len(rows), flush=True)
    return "calib.txt"


def main():
    if not os.environ.get("SKIP_APP"):
        sh("curl", "-sfL", "-o", "app-model.gguf", os.environ["APP_MODEL"])
        score("App model", "app-model.gguf", P.get("app_rewrites", []))
        os.remove("app-model.gguf")
    base = P.get("base", "openbmb/MiniCPM5-1B")
    for b in P["blends"]:
        name, quant = b["name"], b.get("quant", "Q4_K_M")
        args = [f"runs/{r}/adapter={w}" for r, w in b["mix"].items()]
        assert abs(sum(b["mix"].values()) - 1) < 0.02, name
        sh(os.environ["MERGE_PY"], "tools/cleanup-train/merge.py", base, args[0], "merged", *args[1:])
        sh(os.environ["CONV_PY"], os.path.join(os.environ["LLAMA_CPP"], "convert_hf_to_gguf.py"), "merged",
           "--outtype", "f16", "--outfile", "f16.gguf")
        out = f"blend-{name}-{quant}.gguf"
        q = ["llama-quantize"]
        if b.get("imatrix"):
            sh("llama-imatrix", "-m", "f16.gguf", "-f", calibration(), "-o", "imatrix.gguf", "-c", "512",
               "--chunks", "200", "-ngl", "99")
            q += ["--imatrix", "imatrix.gguf"]
        sh(*q, "f16.gguf", out, quant)
        sh("rm", "-rf", os.path.abspath("merged"), os.path.abspath("f16.gguf"), os.path.abspath("imatrix.gguf"))
        score(f"Blend {name}", out, b.get("rewrites", []))
    sh("ls", "-la", *[f for f in os.listdir(".") if f.endswith(".gguf")])


main()
