# What helped a 1B model beat round 8 (Dec 15, 2026)

Goal: better smart cleanup than round 8 without a bigger model or more RAM.
All numbers are Q4_K_M on GitHub's macOS-15 machines unless marked Linux.
Cleanup sets: cases (95), hard (33), fresh (30, written before any model saw it).

## What the research suggested
- Weight averaging of fine-tuned models (model soups, Wortsman et al. 2022,
  arxiv.org/abs/2203.05482; WiSE-FT, arxiv.org/abs/2109.01903) often beats
  each model alone and keeps more of the earlier model's skills.
- Checkpoint averaging can stand in for a learning-rate cool-down (WSM, 2025,
  arxiv.org/abs/2507.17634), and runs that stop before the cool-down finishes
  leave quality on the table.
- LoRA forgets less than full fine-tuning but also learns less
  (arxiv.org/abs/2405.09673): mixing old and new skills is a trade.
- A cheap rule check on the output beats asking the model to never drop
  words: the model's job is fuzzy, the check's job ("did a real word go
  missing?") is not.

## What we tried and what happened
| Model | cases | hard | fresh | words lost | rewrites /120 |
|---|---|---|---|---|---|
| round 8 (in the apps) | 89 | 28 | 29 | 3 | 89 |
| round 10 | 90 | 30 | (29, Linux) | 4+ | 86 |
| round 11 | 92 | 33 | (30, Linux) | 1 | 88 |
| round 12 (finished cool-down) | 93 | 30 | 30 | 1 | 85 |
| blend 1/2 round 8 + 1/2 round 10 | 94 | 30 | 29 | 3 | 90 |
| blend 1/2 round 8 + 1/2 round 11 | 95 | 31 | 29 | 1 | 87 |
| blend 1/4 round 8 + 3/4 round 11 | 95 | 33 | 30 | 0 | 80 |

All of these are 688 MB with peak memory 654-680 MB, the same as round 8.

- Blending in weight space (merge.py, blend-eval.yml) was the biggest win:
  every blend beat both parents on cleanup, and the half-and-half blends kept
  round 8's rewrites.
- Finishing the cool-down on time (train.py --time-schedule, round 12) did
  not beat round 11.
- The stricter word check (strict_guard.py, RealWordCheck in both apps) puts
  back any real word the model drops. With it every model above loses 0
  words; round 8 goes 89 to 91 on cases and 29 to 30 on fresh.
