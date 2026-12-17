#!/usr/bin/env python3
"""Draws the Feudal Japan theme's wallpaper: a castle above a still lake at dusk.

Everything is made here from code (no outside art): a dusk sky with a low sun, a
snow-capped mountain, misty hills, a castle keep with curved roofs, a red torii gate
standing in the water, a cherry branch with falling petals, and the lake's reflection.

    python3 tools/themes/japan_wallpaper.py out.jpg [width]
"""

import math
import random
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

OUT = sys.argv[1] if len(sys.argv) > 1 else "japan.jpg"
W = int(sys.argv[2]) if len(sys.argv) > 2 else 2880
H = W * 10 // 16
S = W / 1440.0  # sizes below are written for 1440 by 900
rng = random.Random(21)

yy, xx = np.mgrid[0:H, 0:W].astype(np.float32)
u, v = xx / W, yy / H


def col(*c):
    return np.array(c, dtype=np.float32) / 255.0


def lerp(a, b, t):
    t = np.clip(t, 0, 1)
    if np.ndim(t) == 2:
        t = t[..., None]
    return a + (b - a) * t


def smooth(t):
    t = np.clip(t, 0, 1)
    return t * t * (3 - 2 * t)


def value_noise(w, h, cell, seed):
    r = np.random.default_rng(seed)
    gw, gh = int(w / cell) + 3, int(h / cell) + 3
    g = r.random((gh, gw)).astype(np.float32)
    ys, xs = np.mgrid[0:h, 0:w].astype(np.float32)
    fx, fy = xs / cell, ys / cell
    x0, y0 = fx.astype(int), fy.astype(int)
    tx, ty = smooth(fx - x0), smooth(fy - y0)
    a = g[y0, x0] + (g[y0, x0 + 1] - g[y0, x0]) * tx
    b = g[y0 + 1, x0] + (g[y0 + 1, x0 + 1] - g[y0 + 1, x0]) * tx
    return a + (b - a) * ty


def fbm(w, h, cell, octaves, seed, gain=0.5):
    total, amp, norm = np.zeros((h, w), np.float32), 1.0, 0.0
    for o in range(octaves):
        total += value_noise(w, h, cell / (2**o), seed + o * 17) * amp
        norm += amp
        amp *= gain
    return total / norm


def to_np(layer):
    return np.asarray(layer, dtype=np.float32) / 255.0


def over(img, layer):
    """Alpha-composites an RGBA PIL layer over the float image."""
    a = to_np(layer)
    return img * (1 - a[..., 3:4]) + a[..., :3] * a[..., 3:4]


def add(img, layer, gain=1.0):
    """Adds light: the layer's color times its alpha."""
    a = to_np(layer)
    return img + a[..., :3] * a[..., 3:4] * gain


def glow(layer, radius, gain=1.0):
    """A soft halo around everything drawn on the layer, as light to add (color times alpha)."""
    a = to_np(layer)
    light = Image.fromarray((np.clip(a[..., :3] * a[..., 3:4], 0, 1) * 255).astype(np.uint8))
    blurred = np.asarray(light.filter(ImageFilter.GaussianBlur(radius * S)), np.float32) / 255
    return blurred, gain


def add_glow(img, halo):
    blurred, gain = halo
    return img + blurred * gain


VERMILION = (206, 58, 38)
ROOF = (34, 36, 48)
WALL = (228, 214, 206)
STONE = (100, 86, 98)
BLOSSOM = [(255, 196, 214), (250, 170, 198), (255, 220, 230), (240, 150, 182)]
WATER = 700  # the lake's shore, in 1440 by 900 units


def P(x, y):
    return (x * S, y * H / 900)


def new():
    layer = Image.new("RGBA", (W, H))
    return layer, ImageDraw.Draw(layer)


def roof(d, cx, y, w, h, lift, fill):
    """A curved roof: the eaves sweep up at both ends, the ridge is narrower."""
    pts = []
    for i in range(41):
        t = i / 40 * 2 - 1
        pts.append(P(cx + t * w / 2, y - lift * abs(t) ** 3))
    for i in range(41):
        t = 1 - i / 40 * 2
        pts.append(P(cx + t * w * 0.3, y - h - lift * 0.3 * abs(t) ** 3))
    d.polygon(pts, fill=fill)


def keep(d, cx, base, scale):
    """A castle keep: a sloped stone base, then white storeys under curved roofs."""
    sw, sh = 190 * scale, 70 * scale
    d.polygon(
        [P(cx - sw / 2, base), P(cx + sw / 2, base), P(cx + sw * 0.4, base - sh), P(cx - sw * 0.4, base - sh)],
        fill=STONE + (255,),
    )
    for k in range(5):
        yk = base - sh * (k + 1) / 6
        half = sw / 2 - (sw * 0.1) * (k + 1) / 6
        d.line([P(cx - half, yk), P(cx + half, yk)], fill=(70, 66, 72, 255), width=max(1, int(S)))
    y = base - sh
    widths = [150, 118, 88, 62]
    for i, ww in enumerate(widths):
        ww *= scale
        wh = (34 if i < 3 else 30) * scale
        d.rectangle([P(cx - ww / 2, y - wh), P(cx + ww / 2, y)], fill=WALL + (255,))
        n = max(2, int(ww / (22 * scale)))
        for j in range(n):
            wx = cx - ww / 2 + ww * (j + 0.5) / n
            d.rectangle([P(wx - 3 * scale, y - wh * 0.62), P(wx + 3 * scale, y - wh * 0.32)], fill=(40, 40, 50, 255))
        y -= wh
        roof(d, cx, y + 4 * scale, ww * 1.42, 16 * scale, 14 * scale, ROOF + (255,))
        if i == 1:  # a gable on the middle roof
            d.polygon(
                [P(cx - 22 * scale, y - 6 * scale), P(cx, y - 26 * scale), P(cx + 22 * scale, y - 6 * scale)],
                fill=ROOF + (255,),
            )
            d.polygon(
                [P(cx - 14 * scale, y - 8 * scale), P(cx, y - 20 * scale), P(cx + 14 * scale, y - 8 * scale)],
                fill=WALL + (255,),
            )
        y -= 14 * scale
    # golden ridge ornaments
    for sgn in (-1, 1):
        x0 = cx + sgn * 15 * scale
        d.polygon(
            [P(x0, y + 6 * scale), P(x0 + sgn * 5 * scale, y - 6 * scale), P(x0 + sgn * 9 * scale, y + 6 * scale)],
            fill=(226, 180, 80, 255),
        )


def torii(d, cx, base, h, fill):
    w = h * 1.05
    pw = h * 0.07
    for sgn in (-1, 1):
        x = cx + sgn * w * 0.34
        d.polygon(
            [
                P(x - pw / 2 * 1.15, base),
                P(x + pw / 2 * 1.15, base),
                P(x + pw / 2, base - h * 0.9),
                P(x - pw / 2, base - h * 0.9),
            ],
            fill=fill,
        )
        d.rectangle([P(x - pw * 0.7, base - h * 0.06), P(x + pw * 0.7, base)], fill=(30, 24, 26, 255))
    # nuki, the lower beam
    d.rectangle([P(cx - w * 0.46, base - h * 0.72), P(cx + w * 0.46, base - h * 0.64)], fill=fill)
    # gakuzuka, the short centre post
    d.rectangle([P(cx - pw * 0.4, base - h * 0.9), P(cx + pw * 0.4, base - h * 0.72)], fill=fill)
    # shimaki and kasagi, the top beams, sweeping up at the ends
    for top, thick, color, span in [(0.9, 0.06, fill, 0.56), (0.96, 0.06, (30, 24, 26, 255), 0.62)]:
        pts = []
        for i in range(31):
            t = i / 30 * 2 - 1
            pts.append(P(cx + t * w * span, base - h * top - h * 0.07 * abs(t) ** 2.5))
        for i in range(31):
            t = 1 - i / 30 * 2
            pts.append(P(cx + t * w * span * 0.97, base - h * (top - thick) - h * 0.05 * abs(t) ** 2.5))
        d.polygon(pts, fill=color)


# --- Sky: indigo above, peach and rose toward the horizon -------------------------------
img = lerp(col(30, 28, 70), col(120, 76, 120), smooth(v / 0.45))
img = lerp(img, col(246, 150, 120), smooth((v - 0.35) / 0.35))
img = lerp(img, col(255, 200, 150), smooth((v - 0.6) / 0.18) * 0.7)
clouds = fbm(W, H, 300 * S, 4, 3)
bands = smooth((clouds - 0.48) / 0.25) * smooth((v - 0.12) / 0.2) * (1 - smooth((v - 0.62) / 0.12))
img = lerp(img, col(255, 170, 160), bands * 0.35)
# A low sun behind the haze.
SX, SY, SR = 560, 470, 70
sun, sd = new()
sd.ellipse([P(SX - SR, SY - SR), P(SX + SR, SY + SR)], fill=(255, 236, 206, 255))
img = add_glow(img, glow(sun, 120, 0.5))
img = over(img, sun)
stars, std = new()
for _ in range(int(120 * S)):
    x, y = rng.random() * W, rng.random() * H * 0.22
    r = rng.choice([0.6, 0.8, 1.1]) * S
    std.ellipse((x - r, y - r, x + r, y + r), fill=(255, 245, 255, rng.randint(40, 150)))
img = add(img, stars)

# --- The mountain and the hills ---------------------------------------------------------
mtn, md = new()
peak_x, peak_y, base_y = 380, 300, 640
pts = []
for i in range(81):
    t = i / 80 * 2 - 1
    x = peak_x + t * 520
    y = peak_y + (base_y - peak_y) * (abs(t) ** 0.75)
    if abs(t) < 0.06:
        y = peak_y + 4
    pts.append(P(x, y))
md.polygon(pts + [P(peak_x + 520, 900), P(peak_x - 520, 900)], fill=(116, 92, 140, 255))
snow = []


def profile(x):
    return peak_y + (base_y - peak_y) * (abs((x - peak_x) / 520) ** 0.75)


def snowline(x):
    return peak_y + 92 + 12 * math.sin(x * 0.09) + 9 * math.sin(x * 0.23 + 1)


xs = [peak_x - 200 + i * 0.5 for i in range(801)]
inside = [x for x in xs if profile(x) <= snowline(x)]
for x in inside:
    snow.append(P(x, max(profile(x), peak_y + 4)))
for x in reversed(inside):
    snow.append(P(x, snowline(x)))
md.polygon(snow, fill=(246, 232, 236, 255))
img = over(img, mtn)
img = lerp(img, col(250, 176, 150), 0.28 * smooth((v - 0.45) / 0.3))


def hill(y_mid, amp, cell, seed, color):
    n = fbm(W, 1, cell * S, 3, seed)[0]
    top = (y_mid + (n - 0.5) * amp) * H / 900
    layer, d = new()
    d.polygon([(x, top[x]) for x in range(0, W, 4)] + [(W, H), (0, H)], fill=color)
    return layer, d, top


layer, _, _ = hill(600, 70, 500, 31, (124, 84, 118, 255))
img = over(img, layer)
img = lerp(img, col(246, 170, 150), 0.22 * smooth((v - 0.6) / 0.12))
layer, hd, top = hill(650, 40, 360, 41, (70, 50, 78, 255))
# pines along the near hill
for _ in range(26):
    x0 = rng.random() * 1440
    for _ in range(rng.randint(3, 7)):
        x = x0 + rng.uniform(-30, 30)
        gy = top[min(W - 1, max(0, int(x * S)))] / (H / 900)
        th = rng.uniform(12, 26)
        hd.polygon([P(x, gy - th), P(x + th * 0.32, gy + 2), P(x - th * 0.32, gy + 2)], fill=(52, 38, 62, 255))
# the castle hill on the right
hd.polygon([P(900, 700), P(980, 610), P(1240, 596), P(1360, 700)], fill=(70, 50, 78, 255))
img = over(img, layer)
castle, cd = new()
keep(cd, 1110, 606, 1.0)
# low walls and a small tower
cd.polygon([P(1010, 620), P(1210, 620), P(1196, 604), P(1024, 604)], fill=(84, 78, 86, 255))
keep(cd, 1270, 640, 0.42)
img = over(img, castle)
img = lerp(img, col(246, 170, 150), 0.08 * smooth((v - 0.62) / 0.1))

# --- Lake with the reflection -----------------------------------------------------------
shore = int(WATER * H / 900)
gate, gd = new()
torii(gd, 760, 760, 200, VERMILION + (255,))
src = img.copy()
mirror_h = H - shore
rows = np.clip(2 * shore - np.arange(shore, H), 0, H - 1)
ripple = (fbm(W, mirror_h, 40 * S, 3, 71) - 0.5) * 10 * S
cols_idx = np.clip(np.arange(W)[None, :] + ripple.astype(int), 0, W - 1)
refl = src[rows[:, None], cols_idx]
refl = (
    np.asarray(
        Image.fromarray((np.clip(refl, 0, 1) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(1.6 * S)),
        np.float32,
    )
    / 255
)
water = col(54, 40, 74)
fade = smooth(np.arange(mirror_h) / mirror_h)[:, None]
img[shore:] = lerp(refl * 0.8, water, 0.25 + 0.55 * fade)
# light streaks on the water
streaks = Image.new("RGBA", (W, H))
sk = ImageDraw.Draw(streaks)
for _ in range(int(160 * S)):
    y = rng.uniform(WATER + 6, 880)
    x = rng.uniform(0, 1440)
    ln = rng.uniform(10, 60) * (1 - (y - WATER) / 300)
    sk.line([P(x, y), P(x + ln, y)], fill=(255, 220, 200, rng.randint(20, 60)), width=max(1, int(S)))
img = add(img, streaks)
img[shore : shore + max(1, int(1.5 * S))] = lerp(img[shore : shore + max(1, int(1.5 * S))], col(40, 30, 50), 0.6)

# The torii stands in the water: draw it, then its own reflection.
g = to_np(gate)
gref = np.zeros_like(g)
base = int(760 * H / 900)
for y in range(base, H):
    sy = 2 * base - y
    if 0 <= sy < H:
        gref[y] = g[sy]
gref_img = Image.fromarray((gref * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(2 * S))
gr = to_np(gref_img)
img = img * (1 - gr[..., 3:4] * 0.5) + gr[..., :3] * gr[..., 3:4] * 0.5 * 0.7
img = over(img, gate)

# --- Cherry branch from the top-left, and falling petals -------------------------------
branch, bd = new()
flowers, fd = new()


def limb(x, y, ang, length, width, depth):
    if depth == 0 or length < 18:
        return
    x2, y2 = x + math.cos(ang) * length, y + math.sin(ang) * length
    bd.line([P(x, y), P(x2, y2)], fill=(52, 30, 34, 255), width=max(1, int(width * S)))
    bd.ellipse([P(x2 - width / 2, y2 - width / 2), P(x2 + width / 2, y2 + width / 2)], fill=(52, 30, 34, 255))
    for _ in range(int(length / 10)):
        t = rng.random()
        cx, cy = x + (x2 - x) * t, y + (y2 - y) * t
        for _ in range(rng.randint(2, 5)):
            r = rng.uniform(3.2, 5.2)
            ox, oy = rng.uniform(-16, 16), rng.uniform(-10, 16)
            c = rng.choice(BLOSSOM)
            a0 = rng.uniform(0, math.pi)
            for k in range(5):
                a = a0 + k * 2 * math.pi / 5
                px, py = cx + ox + math.cos(a) * r, cy + oy + math.sin(a) * r
                fd.ellipse([P(px - r * 0.75, py - r * 0.75), P(px + r * 0.75, py + r * 0.75)], fill=c + (240,))
            fd.ellipse([P(cx + ox - 1.3, cy + oy - 1.3), P(cx + ox + 1.3, cy + oy + 1.3)], fill=(214, 92, 128, 255))
    for da in (-0.4, 0.3):
        limb(x2, y2, ang + da + rng.uniform(-0.15, 0.15), length * rng.uniform(0.6, 0.75), width * 0.62, depth - 1)


limb(-20, 24, 0.1, 190, 15, 4)
limb(-20, 120, -0.12, 120, 10, 3)
img = over(img, branch)
img = add_glow(img, glow(flowers, 10, 0.25))
img = over(img, flowers)
petals, pd = new()
for _ in range(int(110 * S)):
    x, y = rng.uniform(0, 1440), rng.uniform(0, 860)
    r = rng.uniform(2.5, 5)
    a = rng.uniform(0, math.pi)
    pts = [
        P(
            x + math.cos(a + k * math.pi / 2) * r * (1 if k % 2 == 0 else 0.5),
            y + math.sin(a + k * math.pi / 2) * r * (1 if k % 2 == 0 else 0.5),
        )
        for k in range(4)
    ]
    pd.polygon(pts, fill=rng.choice(BLOSSOM) + (rng.randint(150, 230),))
img = over(img, petals)

# --- Finish ------------------------------------------------------------------------------
img = img * (1 - 0.4 * (1 - smooth(v / 0.08)))[..., None]
img = img * (1 - 0.3 * smooth((v - 0.9) / 0.1))[..., None]
vig = 1 - 0.3 * smooth((np.sqrt((u - 0.5) ** 2 * 1.2 + (v - 0.5) ** 2) - 0.35) / 0.45)
img = img * vig[..., None]
noise = np.random.default_rng(5).normal(0, 0.01, (H, W, 1)).astype(np.float32)
img = np.clip(img + noise, 0, 1)

Image.fromarray((img * 255).astype(np.uint8)).save(OUT, quality=90, optimize=True, progressive=True)
print("wrote", OUT, W, H)
