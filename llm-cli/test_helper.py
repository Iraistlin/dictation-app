"""Checks the phone's text model helper end to end on a computer.

Starts the helper (built for the host) with the real text model, sends two
requests the way the app does (TextModel.kt), checks the answers, and checks
that the helper quits by itself once idle, which is how it hands its memory back.

Usage: python3 test_helper.py HELPER MODEL.gguf
"""

import json
import os
import subprocess
import sys
import time

HELPER, MODEL = sys.argv[1], sys.argv[2]
HERE = os.path.dirname(os.path.abspath(__file__))
TASKS = json.load(open(os.path.join(HERE, "..", "tools", "cleanup-train", "tasks.json")))


def prompt(task, text):
    # Same template as TextTask.prompt in textcore and LLM.swift on the Mac.
    return (
        f"<s><|im_start|>system\n{TASKS[task]}<|im_end|>\n"
        f"<|im_start|>user\n{text}<|im_end|>\n"
        "<|im_start|>assistant\n<think>\n\n</think>\n\n"
    )


def read_line(f):
    line = f.readline()
    if not line:
        raise SystemExit("The helper closed its output")
    return line.decode().rstrip("\n")


def ask(p, text, task, max_tokens):
    body = prompt(task, text).encode()
    p.stdin.write(f"GEN {max_tokens} {len(body)}\n".encode() + body)
    p.stdin.flush()
    head = read_line(p.stdout)
    if not head.startswith("OK "):
        raise SystemExit(f"Bad answer: {head}")
    n = int(head[3:])
    out = p.stdout.read(n).decode()
    return out.strip()


start = time.time()
p = subprocess.Popen([HELPER, MODEL, "4", "2048", "4"], stdin=subprocess.PIPE, stdout=subprocess.PIPE)
first = read_line(p.stdout)
print(f"start: {first} in {time.time() - start:.1f} s")
assert first == "READY", first

tests = [
    ("cleanup", "So um I think we should uh move the meeting to Friday.", 96),
    (
        "short",
        "I wanted to let everyone know that the team offsite is moving from Thursday to Friday "
        "because the venue had a booking problem, and lunch will still be at noon.",
        96,
    ),
]
for task, text, budget in tests:
    t = time.time()
    out = ask(p, text, task, budget)
    print(f"{task}: {time.time() - t:.1f} s -> {out!r}")
    assert out, f"{task} came back empty"
    if task == "cleanup":
        low = out.lower()
        assert " um " not in f" {low} " and " uh " not in f" {low} ", "cleanup kept a filler"
        assert "friday" in low, "cleanup lost a word"

# A bad request gets an error line and the helper keeps going.
p.stdin.write(b"HELLO\n")
p.stdin.flush()
assert read_line(p.stdout).startswith("ERR"), "a bad request should get ERR"

# Idle for longer than 4 seconds: the helper should quit by itself.
deadline = time.time() + 20
while p.poll() is None and time.time() < deadline:
    time.sleep(0.5)
assert p.poll() is not None, "the helper didn't quit when idle"
print("idle exit: ok")
print("All helper checks passed")
