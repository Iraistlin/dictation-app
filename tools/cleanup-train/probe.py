"""Checks that MiniCPM5 1B loads in MLX on GitHub's Mac and times a few LoRA steps
on the GPU and on the CPU, so the real training run can pick the faster one."""
import sys, time
import mlx.core as mx
import mlx.nn as nn
import mlx.optimizers as optim
from mlx_lm import load
from mlx_lm.tuner.utils import linear_to_lora_layers

repo = sys.argv[1]
model, tok = load(repo)
print("model type:", type(model).__name__, "layers:", len(model.layers))
msgs = [{"role": "system", "content": "Clean up this dictation."}, {"role": "user", "content": "So, um, we should, like, go."}]
for kw in ({}, {"enable_thinking": False}):
    try:
        print(f"template {kw}:", repr(tok.apply_chat_template(msgs, add_generation_prompt=True, tokenize=False, **kw)))
    except Exception as e:
        print("template error", kw, e)
print("eos:", tok.eos_token, tok.eos_token_id)

model.freeze()
linear_to_lora_layers(model, len(model.layers), {"rank": 16, "scale": 2.0, "dropout": 0.0})
n = sum(v.size for _, v in nn.utils.tree_flatten(model.trainable_parameters()))
print("trainable params:", n)

def loss_fn(m, x, y):
    logits = m(x)
    return nn.losses.cross_entropy(logits, y).mean()

for dev in (mx.gpu, mx.cpu):
    mx.set_default_device(dev)
    opt = optim.AdamW(learning_rate=1e-4)
    step = nn.value_and_grad(model, loss_fn)
    x = mx.random.randint(0, 1000, (8, 96)); y = mx.random.randint(0, 1000, (8, 96))
    for i in range(6):
        t = time.perf_counter()
        loss, g = step(model, x, y)
        opt.update(model, g)
        mx.eval(model.parameters(), opt.state, loss)
        if i >= 1:
            print(f"{dev}: step {i} {time.perf_counter() - t:.2f}s loss {loss.item():.3f}")
print("peak memory GB:", mx.get_peak_memory() / 1e9 if hasattr(mx, "get_peak_memory") else "n/a")
