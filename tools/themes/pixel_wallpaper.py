#!/usr/bin/env python3
"""Draws the Pixel theme's wallpaper: a lakeside cabin at dusk, as 2D pixel art.

Everything is made here from code (no outside art), at 480 by 300 and then
scaled up 6 times with hard edges, so each art pixel stays a crisp square.

    python3 tools/themes/pixel_wallpaper.py out.png [scale]
"""

import math
import random
import sys

import numpy as np
from PIL import Image

W, H = 480, 300
HORIZON = 196  # where the lake starts
rng = random.Random(7)

# A small palette, as pixel art keeps one.
P = {
    "sky0": (22, 18, 48),
    "sky1": (37, 28, 78),
    "sky2": (66, 40, 110),
    "sky3": (112, 52, 128),
    "sky4": (170, 66, 122),
    "sky5": (226, 96, 104),
    "sky6": (247, 150, 96),
    "sky7": (255, 205, 120),
    "sun": (255, 236, 170),
    "sunrim": (255, 214, 120),
    "cloud_lit": (255, 182, 140),
    "cloud": (214, 116, 146),
    "cloud_dark": (178, 100, 158),
    "mtn_far": (122, 66, 128),
    "mtn_far_lit": (168, 86, 132),
    "mtn_mid": (78, 44, 104),
    "mtn_mid_lit": (118, 58, 118),
    "mtn_near": (46, 30, 78),
    "mtn_near_snow": (150, 120, 170),
    "hill": (28, 22, 56),
    "tree": (16, 14, 36),
    "tree_lit": (40, 30, 70),
    "shore": (20, 16, 40),
    "water_line": (255, 190, 120),
    "cabin": (54, 34, 56),
    "roof": (34, 22, 44),
    "window": (255, 206, 110),
    "glow": (120, 70, 70),
    "smoke": (96, 78, 120),
    "grass": (44, 34, 78),
    "path": (64, 46, 84),
    "star": (255, 250, 230),
    "star_dim": (170, 150, 210),
    "firefly": (255, 240, 150),
}

img = np.zeros((H, W, 3), dtype=np.uint8)

BAYER = np.array([[0, 8, 2, 10], [12, 4, 14, 6], [3, 11, 1, 9], [15, 7, 13, 5]]) / 16.0


def put(x, y, c):
    if 0 <= x < W and 0 <= y < H:
        img[y, x] = c


def rect(x0, y0, x1, y1, c):
    x0, x1 = max(0, x0), min(W, x1)
    y0, y1 = max(0, y0), min(H, y1)
    if x0 < x1 and y0 < y1:
        img[y0:y1, x0:x1] = c


# --- Sky: banded gradient with ordered dithering between bands --------------------
bands = ["sky0", "sky1", "sky2", "sky3", "sky4", "sky5", "sky6", "sky7"]
stops = [0, 40, 78, 112, 140, 164, 182, 196]
for y in range(HORIZON):
    # which band, and how far into it
    for i in range(len(stops) - 1):
        if stops[i] <= y < stops[i + 1]:
            t = (y - stops[i]) / (stops[i + 1] - stops[i])
            a, b = P[bands[i]], P[bands[i + 1]]
            break
    for x in range(W):
        img[y, x] = b if t > BAYER[y % 4, x % 4] * 0.9 + 0.05 else a

sky = img.copy()  # the bare sky, for the lake to mirror where the sun is

# --- Stars, only in the dark top ------------------------------------------------------
for _ in range(170):
    x, y = rng.randrange(W), int(rng.random() ** 1.8 * 110)
    c = P["star"] if rng.random() < 0.3 else P["star_dim"]
    put(x, y, c)
for x, y in [(60, 22), (402, 30), (300, 12), (150, 48), (440, 70)]:  # a few twinkles, plus shaped
    for dx, dy in [(0, 0), (1, 0), (-1, 0), (0, 1), (0, -1)]:
        put(x + dx, y + dy, P["star"] if (dx, dy) == (0, 0) else P["star_dim"])

# --- Sun, half set, low on the right --------------------------------------------------
SX, SY, SR = 338, 160, 30
for y in range(SY - SR - 6, SY + SR + 6):
    for x in range(SX - SR - 6, SX + SR + 6):
        d = math.hypot(x - SX, y - SY)
        if d <= SR:
            # horizontal gaps across the lower half, the classic synth sun
            if y > SY - 2 and (y - SY) % 5 in (3, 4) and (y - SY) // 5 < 6:
                continue
            put(x, y, P["sun"] if d < SR - 2 else P["sunrim"])


# --- Clouds: blobby rows lit from below ----------------------------------------------
def cloud(cx, cy, length, rows=5):
    """A flat-bottomed cumulus: stacked round puffs, dark on top, lit pink underneath."""
    puffs = []
    x = cx - length // 2
    while x < cx + length // 2:
        r = rng.randrange(4, 9)
        puffs.append((x, r))
        x += r + rng.randrange(1, 4)
    mask = {}
    for px, r in puffs:
        for dy in range(-r, 1):
            half = int(math.sqrt(max(0, r * r - dy * dy)) * 1.3)
            for xx in range(px - half, px + half + 1):
                mask[(xx, cy + dy)] = True
    for xx, yy in mask:
        depth = cy - yy
        if depth <= 1:
            c = P["cloud_lit"]
        elif depth <= 3:
            c = P["cloud"]
        else:
            c = P["cloud_dark"]
        put(xx, yy, c)


cloud(96, 124, 64)
cloud(214, 92, 40)
cloud(430, 108, 56)
cloud(30, 150, 30)
cloud(282, 140, 36)


# --- Mountain ranges -------------------------------------------------------------------
def ridge(base, amp, rough, seed, step=1):
    r = random.Random(seed)
    ys, h = [], 0.0
    phase = [r.random() * 6.28 for _ in range(4)]
    for x in range(W):
        h = (
            (1 - abs(math.sin(x / 47 + phase[0]))) * 0.9
            - 0.4
            + math.sin(x / 23 + phase[1]) * 0.3
            + math.sin(x / 11 + phase[2]) * 0.15 * rough
            + math.sin(x / 5 + phase[3]) * 0.05 * rough
        )
        ys.append(int(base - amp * (h * 0.5 + 0.5)))
    # quantize to steps so slopes read as pixel stairs
    return [y - (y % step) for y in ys]


far = ridge(186, 52, 1.0, 3, 1)
mid = ridge(192, 40, 1.4, 11, 1)
near = ridge(198, 30, 1.8, 21, 1)


def shade(ridge_ys, dark, lit, depth, seed):
    """Flat faces: from each peak a crease runs steeply down to the right; the slope
    right of it faces the low sun and is lit, the rest is in shade."""
    peaks = [
        x for x in range(2, W - 2) if ridge_ys[x] <= min(ridge_ys[x - 2 : x + 3]) and ridge_ys[x] < ridge_ys[x + 2]
    ]
    owner = [None] * W
    for p in peaks:
        x = p
        while x < W and (x == p or ridge_ys[x] >= ridge_ys[x - 1]):
            owner[x] = p
            x += 1
    for x in range(W):
        for y in range(ridge_ys[x], HORIZON):
            on = False
            p = owner[x]
            if p is not None:
                crease_x = p + (y - ridge_ys[p]) / 2.4
                on = x > crease_x and y - ridge_ys[x] < depth
                # dither the crease and the lower edge so the faces don't end in a hard line
                if on and x - crease_x < 1.5 and BAYER[y % 4, x % 4] > 0.5:
                    on = False
            img[y, x] = lit if on else dark


shade(far, P["mtn_far"], P["mtn_far_lit"], 30, 1)
shade(mid, P["mtn_mid"], P["mtn_mid_lit"], 30, 2)
for x in range(W):
    for y in range(near[x], HORIZON):
        img[y, x] = P["mtn_near"]
    # snow caps on the highest near peaks
    if near[x] < 174:
        for y in range(near[x], near[x] + 2 + (174 - near[x]) // 4):
            if y < HORIZON:
                img[y, x] = P["mtn_near_snow"]

# --- Lake: mirrored sky and sun, broken into shimmer lines ----------------------------
for y in range(HORIZON, H):
    src = HORIZON - (y - HORIZON) - 1
    for x in range(W):
        if src >= 0:
            c = img[src, x].astype(int)
            if tuple(c) in (P["sun"], P["sunrim"]):
                c = sky[src, x].astype(int)
            c = (c * 0.72).astype(np.uint8)  # water is darker than sky
        else:
            c = np.array(P["sky0"], dtype=np.uint8)
        img[y, x] = c
# shimmer: short bright dashes under the sun, sparser further away
for y in range(HORIZON + 1, H - 40, 2):
    spread = 6 + (y - HORIZON) * 0.9
    for _ in range(3):
        x = int(SX + rng.uniform(-spread, spread))
        ln = rng.randrange(3, 9)
        for dx in range(ln):
            put(x + dx, y, P["water_line"] if y < HORIZON + 30 else P["sky5"])
# dark ripple lines across the whole lake
for y in range(HORIZON + 3, H, 5):
    for x in range(rng.randrange(0, 20), W, rng.randrange(18, 30)):
        for dx in range(rng.randrange(4, 12)):
            put(x + dx, y, P["shore"])

# --- Left shore: hill, pines, cabin --------------------------------------------------------
shore = [int(H - 22 - 64 * max(0.0, 1 - (x / 250) ** 2) ** 0.8) for x in range(W)]
for x in range(W):
    top = shore[x]
    for y in range(max(0, top), H):
        img[y, x] = P["hill"]
# a thin far shore on the right, under the mountains
for x in range(250, W):
    rect(x, HORIZON, x + 1, HORIZON + 2 + (x % 7 == 0), P["shore"])


def pine(x, base, h, lit=False):
    # a stepped triangle, two pixels wider each tier
    trunk = max(1, h // 10)
    rect(x - trunk // 2, base - h // 6, x + trunk // 2 + 1, base, P["tree"])
    tiers = max(3, h // 7)
    for t in range(tiers):
        ty = base - h // 6 - t * (h * 5 // 6) // tiers
        w = (tiers - t) * 2 + 1
        for row in range(4):
            yy = ty - row
            ww = max(1, w - row)
            rect(x - ww, yy, x + ww + 1, yy + 1, P["tree"])
            if lit:
                put(x + ww, yy, P["tree_lit"])
    rect(x, base - h, x + 1, base - h + 3, P["tree"])


# far pines along the right shore
for x in range(262, W, 5):
    pine(x + rng.randrange(-1, 2), HORIZON + 2, rng.randrange(8, 15))
# near pines on the hill
for x in list(range(-6, 130, 11)) + [150, 172, 204]:
    base = shore[max(0, min(W - 1, x))] + 4
    pine(x + rng.randrange(-2, 3), base, rng.randrange(34, 62), lit=True)

# cabin on the hill between pines
CX, CY = 128, shore[128] - 1
rect(CX - 14, CY - 14, CX + 14, CY + 1, P["cabin"])
for r in range(10):  # roof
    rect(CX - 17 + r, CY - 14 - r, CX + 17 - r, CY - 13 - r, P["roof"])
rect(CX + 6, CY - 26, CX + 10, CY - 16, P["roof"])  # chimney
rect(CX - 9, CY - 10, CX - 3, CY - 4, P["window"])
rect(CX + 3, CY - 10, CX + 9, CY - 4, P["window"])
for wx in (CX - 6, CX + 6):
    for wy in (CY - 10, CY - 9, CY - 8):
        put(wx, wy, P["cabin"])
rect(CX - 1, CY - 9, CX + 2, CY + 1, P["roof"])  # door
# window light on the ground and its reflection
for dx in range(-12, 13):
    put(CX + dx, CY + 1, P["glow"])
# smoke puffs drifting right
for i, (dx, dy) in enumerate([(9, -30), (12, -36), (17, -41), (23, -45)]):
    s = 2 + i // 2
    rect(CX + dx, CY + dy, CX + dx + s, CY + dy + s, P["smoke"])

# grass tufts along the hill's edge and a path down from the door
for x in range(0, 250, 3):
    y = shore[x]
    if rng.random() < 0.6:
        put(x, y - 1, P["grass"])
        put(x + 1, y - 2, P["grass"])
px, py = CX, CY + 1
while py < H:
    rect(px - 2, py, px + 2, py + 1, P["path"])
    py += 1
    px += 1 if (py // 3) % 2 == 0 else 0
# reeds at the near edge of the lake
for x in range(250, W, 2):
    if rng.random() < 0.35:
        h = rng.randrange(2, 6)
        rect(x, H - 22 - h, x + 1, H - 22, P["grass"])

# fireflies over the shore
for _ in range(14):
    x, y = rng.randrange(20, 230), rng.randrange(HORIZON - 4, H - 20)
    if (img[y, x] == P["hill"]).all() or y > HORIZON:
        put(x, y, P["firefly"])

out = sys.argv[1] if len(sys.argv) > 1 else "pixel.png"
scale = int(sys.argv[2]) if len(sys.argv) > 2 else 6
Image.fromarray(img).resize((W * scale, H * scale), Image.NEAREST).save(out, optimize=True)
print(out, W * scale, H * scale)
