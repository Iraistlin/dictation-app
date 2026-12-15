"""Folds a LoRA adapter from train.py into a copy of the original Hugging Face
model, so llama.cpp's converter sees an ordinary model with new weights.

Usage: merge.py HF_REPO ADAPTER_DIR[=WEIGHT] OUT_DIR [ADAPTER_DIR=WEIGHT ...]

With more than one adapter, each one's change to the weights is scaled by its
weight and the changes are added up, so "r8=0.5 r10=0.5" is the average of the
two models (a weight-space blend, as in model soups and WiSE-FT).
"""
import glob, json, os, shutil, sys
from huggingface_hub import snapshot_download

try:  # MLX on a Mac
    import mlx.core as mx

    # Merging is light work, and the GPU on GitHub's runners can time out
    # while saving, so do it on the CPU.
    mx.set_default_device(mx.cpu)

    def load(path):
        return mx.load(path)

    def load_with_meta(path):
        return mx.load(path, return_metadata=True)

    def f32(x):
        return x.astype(mx.float32)

    def cast(x, like):
        return x.astype(like.dtype)

    def save(path, w, meta):
        mx.save_safetensors(path, w, metadata=meta)
except ImportError:  # PyTorch anywhere else (Linux build machines)
    import torch
    from safetensors import safe_open
    from safetensors.torch import load_file, save_file

    def load(path):
        return load_file(path)

    def load_with_meta(path):
        with safe_open(path, "pt") as f:
            meta = f.metadata()
        return load_file(path), meta

    def f32(x):
        return x.to(torch.float32)

    def cast(x, like):
        return x.to(like.dtype).contiguous()

    def save(path, w, meta):
        save_file({k: v.contiguous() for k, v in w.items()}, path, metadata=meta)

repo, first, out = sys.argv[1:4]
specs = []
for s in [first] + sys.argv[4:]:
    d, _, wt = s.partition("=")
    specs.append((d, float(wt) if wt else 1.0))
src = snapshot_download(repo)
if os.path.exists(out):
    shutil.rmtree(out)
shutil.copytree(src, out, symlinks=False)

adapters = []
for adir, wt in specs:
    cfg = json.load(open(os.path.join(adir, "adapter_config.json")))
    scale = cfg["lora_parameters"]["scale"]
    ad = load(os.path.join(adir, "adapters.safetensors"))
    pairs = {}
    for k, v in ad.items():
        base, _, part = k.rpartition(".")
        pairs.setdefault(base, {})[part] = v
    print(adir, "weight", wt, "adapted layers:", len(pairs))
    adapters.append((scale * wt, pairs))

todo = {}
for scale, pairs in adapters:
    for b, p_ in pairs.items():
        todo.setdefault(b + ".weight", []).append((scale, p_))
done = set()
for path in sorted(glob.glob(os.path.join(out, "*.safetensors"))):
    w, meta = load_with_meta(path)
    hit = False
    for k, p in todo.items():
        if k in w:
            W = w[k]
            delta = sum(s * (f32(q["lora_a"]) @ f32(q["lora_b"])) for s, q in p).T
            assert tuple(delta.shape) == tuple(W.shape), (k, delta.shape, W.shape)
            w[k] = cast(f32(W) + delta, W)
            done.add(k); hit = True
    if hit:
        os.remove(path)
        save(path, w, meta or {"format": "pt"})
        print("updated", os.path.basename(path))
missing = set(todo) - done
if missing:
    raise SystemExit(f"{len(missing)} adapted layers have no matching weight, e.g. {sorted(missing)[:3]}")
print("merged", len(done), "weights into", out)
