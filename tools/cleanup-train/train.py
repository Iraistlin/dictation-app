"""LoRA-trains a chat model on cleanup examples with MLX, scoring only the
answer tokens, then writes the adapter in the layout mlx_lm.fuse reads.

Usage: train.py MODEL DATA_DIR OUT_DIR [--iters N] [--batch B] [--lr LR] [--rank R]
"""
import argparse, json, math, os, random, time
import mlx.core as mx
import mlx.nn as nn
import mlx.optimizers as optim
from mlx.utils import tree_flatten
from mlx_lm import load
from mlx_lm.tuner.utils import linear_to_lora_layers

ap = argparse.ArgumentParser()
ap.add_argument("model"); ap.add_argument("data"); ap.add_argument("out")
ap.add_argument("--iters", type=int, default=600)
ap.add_argument("--batch", type=int, default=8)
ap.add_argument("--lr", type=float, default=2e-4)
ap.add_argument("--rank", type=int, default=16)
ap.add_argument("--scale", type=float, default=2.0)
ap.add_argument("--max-len", type=int, default=320)
ap.add_argument("--batch-tokens", type=int, default=0,
                help="if set, long examples go in smaller batches so a batch holds at most this many tokens")
ap.add_argument("--seed", type=int, default=1)
ap.add_argument("--resume", default="", help="adapter folder from an earlier run to keep training from")
ap.add_argument("--minutes", type=float, default=0,
                help="if set, stop early and save after this long, so a slow machine still leaves an adapter")
ap.add_argument("--dpo", default="", help="preference pairs (jsonl: messages, chosen, rejected): train on them "
                "with DPO plus a share of the plain answer loss on the chosen answer")
ap.add_argument("--beta", type=float, default=0.1, help="DPO strength")
ap.add_argument("--sft-weight", type=float, default=0.5, help="with --dpo: weight of the chosen answer's own loss")
ap.add_argument("--pairs", type=int, default=4, help="with --dpo: pairs per step")
ap.add_argument("--time-schedule", action="store_true",
                help="with --minutes: the learning rate cools down by whichever runs out first, steps or time, "
                     "so a run cut short by the time budget still finishes its cool-down")
a = ap.parse_args()
random.seed(a.seed); mx.random.seed(a.seed)

model, tok = load(a.model)
warned = []


def encode(ex):
    msgs = ex["messages"]
    answer = msgs[-1]["content"]
    prompt = tok.apply_chat_template(msgs[:-1], add_generation_prompt=True, tokenize=False, enable_thinking=False)
    full = tok.apply_chat_template(msgs, tokenize=False, enable_thinking=False)
    if full.startswith(prompt):
        completion = full[len(prompt):]
    else:
        # The template drops the empty think block from past turns, so build the
        # answer the way the model will see it at run time: prompt, answer, end of turn.
        end = full[full.rfind(answer) + len(answer):]
        completion = answer + end
        if not warned:
            warned.append(1)
            print("completion built by hand; ends with", repr(end))
    p = tok.encode(prompt, add_special_tokens=False)
    c = tok.encode(completion, add_special_tokens=False)
    return p + c, len(p)


def read(name):
    rows = [json.loads(l) for l in open(os.path.join(a.data, name + ".jsonl"))]
    out = [encode(r) + (r.get("task", "cleanup"),) for r in rows]
    kept = [x for x in out if len(x[0]) <= a.max_len]
    if len(kept) < len(out):
        print(f"{name}: dropped {len(out) - len(kept)} examples longer than {a.max_len} tokens")
    return kept


train, valid = read("train"), read("valid")
print(f"train {len(train)} valid {len(valid)}; longest {max(len(t) for t, _, _ in train)} tokens")
ex_toks, ex_off, _ = train[0]
print("example prompt tail:", repr(tok.decode(ex_toks[max(0, ex_off - 12):ex_off])))
print("example answer:", repr(tok.decode(ex_toks[ex_off:])))

model.freeze()
lora = {"rank": a.rank, "scale": a.scale, "dropout": 0.0}
n_layers = len(model.layers)
linear_to_lora_layers(model, n_layers, lora)
print("trainable params:", sum(v.size for _, v in tree_flatten(model.trainable_parameters())))
if a.resume:
    # Each free machine only gets through a few hundred steps, so a round can
    # pick up where the last one stopped.
    w = mx.load(os.path.join(a.resume, "adapters.safetensors"))
    model.load_weights(list(w.items()), strict=False)
    have = dict(tree_flatten(model.trainable_parameters()))
    print(f"resumed {len(w)} adapter tensors from {a.resume} ({len(set(w) & set(have))} matched)")


def batches(data, size, shuffle=True):
    idx = sorted(range(len(data)), key=lambda i: len(data[i][0]))
    groups, g = [], []
    for i in idx:
        L = len(data[i][0])
        if g and (len(g) >= size or (a.batch_tokens and (len(g) + 1) * L > a.batch_tokens)):
            groups.append(g); g = []
        g.append(i)
    if g:
        groups.append(g)
    while True:
        if shuffle:
            random.shuffle(groups)
        for g in groups:
            seqs = [data[i] for i in g]
            L = max(len(s[0]) for s in seqs)
            arr = mx.array([s[0] + [0] * (L - len(s[0])) for s in seqs])
            offs = mx.array([s[1] for s in seqs])
            lens = mx.array([len(s[0]) for s in seqs])
            yield arr, offs, lens
        if not shuffle:
            return


# The output layer scores all 130k vocabulary entries for every token, which
# is most of the memory in a step. Only answer tokens are scored, so the
# model's body is wrapped to hand only those positions to the output layer.
# (The class is swapped rather than wrapped so parameter names stay the same.)
PICK = []
body = getattr(model, "model", None)
if body is not None:
    Base = type(body)

    class Picked(Base):
        def __call__(self, *args, **kw):
            h = Base.__call__(self, *args, **kw)
            if PICK:
                h = h.reshape(-1, h.shape[-1])[PICK[0]][None]
            return h

    body.__class__ = Picked
    print("scoring answer tokens only")


def answer_index(arr, offs, lens):
    """Flat positions (in the shifted batch) whose next token is answer."""
    import numpy as np
    B, L = arr.shape[0], arr.shape[1] - 1
    o, n = np.array(offs), np.array(lens)
    pos = np.arange(L)[None, :]
    m = (pos >= (o[:, None] - 1)) & (pos < (n[:, None] - 1))
    return mx.array(np.nonzero(m.reshape(-1))[0].astype(np.int32))


def loss_fn(m, arr, offs, lens):
    x, y = arr[:, :-1], arr[:, 1:]
    if body is not None:
        idx = answer_index(arr, offs, lens)
        PICK[:] = [idx]
        try:
            logits = m(x)[0]
        finally:
            PICK.clear()
        ce = nn.losses.cross_entropy(logits, y.reshape(-1)[idx])
        n = mx.array(idx.shape[0])
        return ce.sum() / n, n
    logits = m(x)
    pos = mx.arange(y.shape[1])[None, :]
    mask = (pos >= (offs[:, None] - 1)) & (pos < (lens[:, None] - 1))
    ce = nn.losses.cross_entropy(logits, y) * mask
    n = mask.sum()
    return ce.sum() / n, n


def seq_logprobs(m, arr, offs, lens):
    """Sum of the answer tokens' log-probabilities, one per sequence, and the answer token counts."""
    import numpy as np
    x, y = arr[:, :-1], arr[:, 1:]
    B, L = x.shape
    idx = answer_index(arr, offs, lens)
    PICK[:] = [idx]
    try:
        logits = m(x)[0]
    finally:
        PICK.clear()
    lp = -nn.losses.cross_entropy(logits, y.reshape(-1)[idx])
    owner = mx.array((np.array(idx) // L).astype(np.int32))
    onehot = (owner[None, :] == mx.arange(B)[:, None]).astype(lp.dtype)
    return onehot @ lp, onehot.sum(axis=1)


def pair_batch(chunk):
    """Chosen answers first, then rejected ones, padded into one batch."""
    seqs = [c[0] for c in chunk] + [c[1] for c in chunk]
    L = max(len(s[0]) for s in seqs)
    return (mx.array([s[0] + [0] * (L - len(s[0])) for s in seqs]), mx.array([s[1] for s in seqs]),
            mx.array([len(s[0]) for s in seqs]))


PAIRS, REF, PVALID, PVREF = [], None, [], None
if a.dpo:
    assert body is not None, "DPO needs the answer-only scoring"
    for r in (json.loads(l) for l in open(a.dpo) if l.strip()):
        c = encode({"messages": r["messages"] + [{"role": "assistant", "content": r["chosen"]}]})
        j = encode({"messages": r["messages"] + [{"role": "assistant", "content": r["rejected"]}]})
        if max(len(c[0]), len(j[0])) <= a.max_len:
            PAIRS.append((c, j, r.get("kind", "pair")))
    random.shuffle(PAIRS)
    PVALID, PAIRS = PAIRS[:120], PAIRS[120:]
    PAIRS = PAIRS[:a.iters * a.pairs]  # score only the pairs the run will use: the reference pass is slow on CPU

    def ref_scores(pairs):
        # the model as it starts is the reference: how much more it already favors each chosen answer
        out = []
        for i in range(0, len(pairs), a.pairs):
            lp, _ = seq_logprobs(model, *pair_batch(pairs[i:i + a.pairs]))
            mx.eval(lp)
            n = len(pairs[i:i + a.pairs])
            out += list(zip(lp[:n].tolist(), lp[n:].tolist()))
        return out
    t_ref = time.time()
    REF, PVREF = ref_scores(PAIRS), ref_scores(PVALID)
    print(f"dpo: {len(PAIRS)} pairs, {len(PVALID)} held out; reference scores in {time.time() - t_ref:.0f}s")


def dpo_loss(m, arr, offs, lens, ref):
    lp, n = seq_logprobs(m, arr, offs, lens)
    k = ref.shape[0]
    margin = (lp[:k] - ref[:, 0]) - (lp[k:] - ref[:, 1])
    pref = -nn.log_sigmoid(a.beta * margin).mean()
    sft = -(lp[:k].sum() / n[:k].sum())
    return pref + a.sft_weight * sft, (margin > 0).mean()


def dpo_valid():
    wins, tot = 0.0, 0
    for i in range(0, len(PVALID), a.pairs):
        chunk = PVALID[i:i + a.pairs]
        _, acc = dpo_loss(model, *pair_batch(chunk), mx.array(PVREF[i:i + a.pairs]))
        wins += acc.item() * len(chunk); tot += len(chunk)
    return wins / max(tot, 1)


def dpo_batches():
    order = list(range(len(PAIRS)))
    while True:
        random.shuffle(order)
        for i in range(0, len(order) - a.pairs + 1, a.pairs):
            ids = order[i:i + a.pairs]
            yield (*pair_batch([PAIRS[j] for j in ids]), mx.array([REF[j] for j in ids]))


warm = 30
sched = optim.join_schedules([optim.linear_schedule(1e-6, a.lr, warm),
                              optim.cosine_decay(a.lr, a.iters - warm, a.lr * 0.05)], [warm])
opt = optim.AdamW(learning_rate=a.lr if a.time_schedule else sched, weight_decay=0.0)
LR_MIN = a.lr * 0.05


def timed_lr(i, elapsed, t_warm):
    """Warm up by steps, then a cosine cool-down over progress, where progress is
    the larger of the share of steps done and the share of the time budget used.
    Each round has stopped on time at 300 to 350 of 480 steps, with the cosine
    schedule still near half its peak; finishing the cool-down is what turns
    those last steps into gains (WSD and WSM schedules, 2024 and 2025)."""
    if i <= warm:
        return 1e-6 + (a.lr - 1e-6) * i / warm
    p = (i - warm) / max(1, a.iters - warm)
    if a.minutes:
        budget = a.minutes * 60 - t_warm
        p = max(p, (elapsed - t_warm) / max(1.0, budget))
    p = min(p, 1.0)
    return LR_MIN + 0.5 * (a.lr - LR_MIN) * (1 + math.cos(math.pi * p)), p
step = nn.value_and_grad(model, dpo_loss if a.dpo else loss_fn)


TASKS = sorted({x[2] for x in valid})


def val_loss():
    parts = []
    for t in TASKS:
        tot, cnt = 0.0, 0
        for arr, offs, lens in batches([x for x in valid if x[2] == t], a.batch, shuffle=False):
            l, n = loss_fn(model, arr, offs, lens)
            tot += l.item() * n.item(); cnt += n.item()
        parts.append(f"{t} {tot / max(cnt, 1):.4f}")
    return ", ".join(parts)


print(f"start val loss {val_loss()}")
if a.dpo:
    print(f"dpo: held-out pairs where the chosen answer gains more than the rejected one: {dpo_valid():.2f} (0 at the start)")
it = dpo_batches() if a.dpo else batches(train, a.batch)
t0 = time.time(); run = []; t_warm = None
for i in range(1, a.iters + 1):
    if a.minutes and time.time() - t0 > a.minutes * 60:
        print(f"stopping at iter {i - 1} of {a.iters}: time budget reached")
        break
    if a.time_schedule:
        r = timed_lr(i, time.time() - t0, t_warm or 0.0)
        if i <= warm:
            opt.learning_rate = mx.array(r)
            if i == warm:
                t_warm = time.time() - t0
        else:
            lr_now, prog = r
            if prog >= 1.0 and i > warm + 1:
                print(f"stopping at iter {i - 1} of {a.iters}: cool-down finished")
                break
            opt.learning_rate = mx.array(lr_now)
    (l, n), g = step(model, *next(it))
    opt.update(model, g)
    mx.eval(model.parameters(), opt.state, l)
    run.append(l.item())
    if i % 50 == 0:
        print(f"iter {i} train loss {sum(run)/len(run):.4f} lr {opt.learning_rate.item():.2e} {time.time()-t0:.0f}s")
        run = []
    if i % 200 == 0 or i == a.iters:
        print(f"iter {i} val loss {val_loss()}", flush=True)
        if a.dpo:
            print(f"iter {i} dpo held-out win rate {dpo_valid():.2f}", flush=True)

print(f"final val loss {val_loss()}")
if a.dpo:
    print(f"final dpo held-out win rate {dpo_valid():.2f}")
os.makedirs(a.out, exist_ok=True)
mx.save_safetensors(os.path.join(a.out, "adapters.safetensors"), dict(tree_flatten(model.trainable_parameters())))
json.dump({"fine_tune_type": "lora", "num_layers": n_layers, "lora_parameters": lora},
          open(os.path.join(a.out, "adapter_config.json"), "w"), indent=1)
print("peak memory GB:", round(mx.get_peak_memory() / 1e9, 2))
print("saved", a.out)
