"""Folds a LoRA adapter from train.py into a copy of the original Hugging Face
model, so llama.cpp's converter sees an ordinary model with new weights.

Usage: merge.py HF_REPO ADAPTER_DIR OUT_DIR
"""

import glob
import json
import os
import shutil
import sys
import mlx.core as mx

# Merging is light work, and the GPU on GitHub's runners can time out while
# saving, so do it on the CPU.
mx.set_default_device(mx.cpu)
from huggingface_hub import snapshot_download  # noqa: E402 (after the device is set)

repo, adir, out = sys.argv[1:4]
src = snapshot_download(repo)
if os.path.exists(out):
    shutil.rmtree(out)
shutil.copytree(src, out, symlinks=False)

cfg = json.load(open(os.path.join(adir, "adapter_config.json")))
scale = cfg["lora_parameters"]["scale"]
ad = mx.load(os.path.join(adir, "adapters.safetensors"))
pairs = {}
for k, v in ad.items():
    base, _, part = k.rpartition(".")
    pairs.setdefault(base, {})[part] = v
print("adapted layers:", len(pairs))

todo = {b + ".weight": p for b, p in pairs.items()}
done = set()
for path in sorted(glob.glob(os.path.join(out, "*.safetensors"))):
    w, meta = mx.load(path, return_metadata=True)
    hit = False
    for k, p in todo.items():
        if k in w:
            W = w[k]
            delta = (scale * (p["lora_a"].astype(mx.float32) @ p["lora_b"].astype(mx.float32))).T
            assert delta.shape == W.shape, (k, delta.shape, W.shape)
            w[k] = (W.astype(mx.float32) + delta).astype(W.dtype)
            done.add(k)
            hit = True
    if hit:
        os.remove(path)
        mx.save_safetensors(path, w, metadata=meta or {"format": "pt"})
        print("updated", os.path.basename(path))
missing = set(todo) - done
if missing:
    raise SystemExit(f"{len(missing)} adapted layers have no matching weight, e.g. {sorted(missing)[:3]}")
print("merged", len(done), "weights into", out)
