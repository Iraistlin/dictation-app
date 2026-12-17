#!/usr/bin/env python3
"""Draws the Christmas theme's wallpaper: a snowy village on Christmas Eve.

Everything is made here from code (no outside art): a moonlit winter sky, misty hills of
firs, two cabins with warm windows and strings of lights, a big decorated tree with a
star and presents, and falling snow.

    python3 tools/themes/christmas_wallpaper.py out.jpg [width]
"""

import math
import random
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

OUT = sys.argv[1] if len(sys.argv) > 1 else "christmas.jpg"
W = int(sys.argv[2]) if len(sys.argv) > 2 else 2880
H = W * 10 // 16
S = W / 1440.0  # sizes below are written for 1440 by 900
rng = random.Random(12)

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


GREEN_DARK = (16, 52, 40)
RED = (214, 40, 46)
GOLD = (255, 208, 110)
WARM = (255, 178, 92)
LIGHTS = [(255, 70, 70), (255, 206, 90), (90, 200, 255), (120, 255, 140), (255, 120, 220)]


def P(x, y):
    return (x * S, y * H / 900)


def fir(d, cx, base, h, w, fill, snow):
    """A fir tree: stacked tiers that get wider toward the ground, with snow on each tier."""
    tiers = 5
    for i in range(tiers):
        t0 = i / tiers
        top = base - h + h * t0 * 0.82
        bot = base - h + h * (t0 + 1 / tiers) * 0.95 + h * 0.05
        half = w * (0.25 + 0.75 * (i + 1) / tiers) / 2
        d.polygon([P(cx, top), P(cx + half, bot), P(cx - half, bot)], fill=fill)
        if snow:
            sh = (bot - top) * 0.28
            d.polygon(
                [
                    P(cx, top),
                    P(cx + half * 0.42, top + sh),
                    P(cx + half * 0.1, top + sh * 0.8),
                    P(cx - half * 0.2, top + sh * 1.05),
                    P(cx - half * 0.45, top + sh),
                ],
                fill=snow,
            )
    d.rectangle([P(cx - w * 0.04, base - h * 0.05), P(cx + w * 0.04, base)], fill=(40, 26, 20, 255))


# --- Sky: deep winter blue, a little warmer near the horizon ----------------------------
img = lerp(col(10, 18, 44), col(34, 52, 96), smooth(v / 0.62))
img = lerp(img, col(70, 66, 108), smooth((v - 0.45) / 0.25) * 0.5)
clouds = fbm(W, H, 260 * S, 4, 3)
img = img + (col(150, 160, 210) * 0.10) * (smooth((clouds - 0.5) / 0.3) * (1 - smooth(v / 0.6)))[..., None]

# Stars and a soft moon.
stars = Image.new("RGBA", (W, H))
sd = ImageDraw.Draw(stars)
for _ in range(int(240 * S)):
    x, y = rng.random() * W, rng.random() * H * 0.5
    r = rng.choice([0.6, 0.8, 1.0, 1.4]) * S
    sd.ellipse((x - r, y - r, x + r, y + r), fill=(240, 244, 255, rng.randint(80, 220)))
img = add(img, stars)
moon = Image.new("RGBA", (W, H))
md = ImageDraw.Draw(moon)
mx, my, mr = 1120 * S, 150 * S, 46 * S
md.ellipse((mx - mr, my - mr, mx + mr, my + mr), fill=(250, 246, 226, 255))
img = add_glow(img, glow(moon, 70, 0.55))
img = over(img, moon)
crater = fbm(W, H, 18 * S, 3, 41)
inside = ((xx - mx) ** 2 + (yy - my) ** 2) < mr * mr
img[inside] = img[inside] * (0.9 + 0.1 * crater[inside][:, None])


# --- Far snowy hills with misty forest --------------------------------------------------
def hill(y_mid, amp, cell, seed, color, trees_color=None, tree_h=0.0, count=0):
    n = fbm(W, 1, cell * S, 3, seed)[0]
    top = (y_mid + (n - 0.5) * amp) * H / 900
    layer = Image.new("RGBA", (W, H))
    d = ImageDraw.Draw(layer)
    pts = [(x, top[x]) for x in range(0, W, 4)] + [(W, H), (0, H)]
    d.polygon(pts, fill=color)
    if trees_color:
        for _ in range(count):
            x = rng.random() * 1440
            gy = top[min(W - 1, int(x * S))] / (H / 900)
            th = tree_h * rng.uniform(0.7, 1.3)
            fir(d, x, gy + 3, th, th * 0.55, trees_color, None)
    return layer


img = over(img, hill(560, 80, 520, 11, (96, 110, 156, 255), (60, 74, 120, 255), 34, 90))
img = lerp(img, col(110, 120, 168), 0.18 * smooth((v - 0.5) / 0.2))  # mist
img = over(img, hill(640, 90, 420, 21, (150, 166, 206, 255), (36, 62, 70, 255), 60, 70))
img = lerp(img, col(150, 160, 200), 0.10 * smooth((v - 0.62) / 0.15))

# --- The village: a cabin on the left with warm windows ---------------------------------
front = Image.new("RGBA", (W, H))
fd = ImageDraw.Draw(front)
warm = Image.new("RGBA", (W, H))
wd = ImageDraw.Draw(warm)
lights = Image.new("RGBA", (W, H))
ld = ImageDraw.Draw(lights)


def cabin(x, y, w, h):
    wall = (92, 56, 40, 255)
    fd.rectangle([P(x, y - h), P(x + w, y)], fill=wall)
    for i in range(int(h / 9)):
        yy0 = y - h + i * 9
        fd.line([P(x, yy0), P(x + w, yy0)], fill=(70, 40, 30, 255), width=max(1, int(1.2 * S)))
    roof_h = h * 0.75
    fd.polygon([P(x - w * 0.12, y - h), P(x + w / 2, y - h - roof_h), P(x + w * 1.12, y - h)], fill=(60, 34, 30, 255))
    fd.polygon(
        [
            P(x - w * 0.14, y - h + 2),
            P(x + w / 2, y - h - roof_h - 3),
            P(x + w * 1.14, y - h + 2),
            P(x + w * 1.0, y - h - 4),
            P(x + w / 2, y - h - roof_h + 8),
            P(x, y - h - 4),
        ],
        fill=(236, 242, 255, 255),
    )
    # chimney with snow
    fd.rectangle(
        [P(x + w * 0.7, y - h - roof_h * 0.85), P(x + w * 0.82, y - h - roof_h * 0.35)], fill=(80, 50, 44, 255)
    )
    fd.rectangle(
        [P(x + w * 0.69, y - h - roof_h * 0.88), P(x + w * 0.83, y - h - roof_h * 0.8)], fill=(236, 242, 255, 255)
    )
    # windows
    for wx in (0.16, 0.62):
        x0, y0 = x + w * wx, y - h * 0.68
        ww, wh = w * 0.22, h * 0.36
        wd.rectangle([P(x0, y0), P(x0 + ww, y0 + wh)], fill=(255, 196, 110, 255))
        fd.rectangle([P(x0, y0), P(x0 + ww, y0 + wh)], fill=(255, 190, 100, 255))
        fd.line([P(x0 + ww / 2, y0), P(x0 + ww / 2, y0 + wh)], fill=(70, 40, 30, 255), width=max(1, int(1.5 * S)))
        fd.line([P(x0, y0 + wh / 2), P(x0 + ww, y0 + wh / 2)], fill=(70, 40, 30, 255), width=max(1, int(1.5 * S)))
        fd.rectangle([P(x0 - 2, y0 + wh), P(x0 + ww + 2, y0 + wh + 3)], fill=(236, 242, 255, 255))
    # string of lights under the eaves
    for i in range(14):
        t = i / 13
        lx = x - w * 0.08 + w * 1.16 * t
        ly = y - h + 3 + 4 * math.sin(t * math.pi * 3) ** 2
        c = LIGHTS[i % len(LIGHTS)]
        ld.ellipse([P(lx - 2.2, ly - 2.2), P(lx + 2.2, ly + 2.2)], fill=c + (255,))


cabin(170, 700, 150, 70)
cabin(372, 690, 92, 46)

# --- Foreground snow bank ---------------------------------------------------------------
n = fbm(W, 1, 380 * S, 3, 33)[0]
top = (712 + (n - 0.5) * 40) * H / 900
pts = [(x, top[x]) for x in range(0, W, 4)] + [(W, H), (0, H)]
fd.polygon(pts, fill=(214, 224, 246, 255))

# Small firs dotted along the bank, with snow.
for x, hh in [(40, 120), (520, 96), (610, 70), (880, 84), (960, 110), (1380, 130), (1330, 90)]:
    gy = top[min(W - 1, int(x * S))] / (H / 900)
    fir(fd, x, gy + 6, hh, hh * 0.55, (20, 58, 46, 255), (230, 238, 255, 255))

# --- The big tree on the right, with lights, baubles and a star -------------------------
TX, TB, TH, TW = 1150, 760, 390, 250
fir(fd, TX, TB, TH, TW, (18, 70, 50, 255), (226, 236, 252, 255))
for i in range(120):
    t = rng.random() ** 0.8
    yb = TB - TH + TH * (0.12 + 0.82 * t)
    half = TW * (0.1 + 0.9 * t) / 2 * 0.85
    xb = TX + rng.uniform(-half, half)
    c = LIGHTS[i % len(LIGHTS)]
    r = 2.2 if i % 3 else 3.2
    ld.ellipse([P(xb - r, yb - r), P(xb + r, yb + r)], fill=c + (255,))
for i in range(22):
    t = 0.2 + 0.75 * rng.random()
    yb = TB - TH + TH * (0.12 + 0.82 * t)
    half = TW * (0.1 + 0.9 * t) / 2 * 0.7
    xb = TX + rng.uniform(-half, half)
    c = [RED, GOLD, (220, 220, 240)][i % 3]
    fd.ellipse([P(xb - 6, yb - 6), P(xb + 6, yb + 6)], fill=c + (255,))
    fd.ellipse([P(xb - 3.5, yb - 4), P(xb - 0.5, yb - 1)], fill=(255, 255, 255, 170))


def star(d, cx, cy, r, fill):
    pts = []
    for k in range(10):
        a = -math.pi / 2 + k * math.pi / 5
        rr = r if k % 2 == 0 else r * 0.42
        pts.append(P(cx + rr * math.cos(a), cy + rr * math.sin(a)))
    d.polygon(pts, fill=fill)


star(ld, TX, TB - TH - 8, 22, GOLD + (255,))
# presents under the tree
for bx, bw, bh, c, rib in [
    (1060, 46, 34, RED, GOLD),
    (1108, 36, 26, (40, 110, 200), (240, 240, 250)),
    (1200, 52, 30, GOLD, RED),
    (1248, 34, 40, (40, 150, 90), RED),
]:
    fd.rectangle([P(bx, TB - bh), P(bx + bw, TB)], fill=c + (255,))
    fd.rectangle([P(bx + bw / 2 - 3, TB - bh), P(bx + bw / 2 + 3, TB)], fill=rib + (255,))
    fd.rectangle([P(bx, TB - bh * 0.55 - 3), P(bx + bw, TB - bh * 0.55 + 3)], fill=rib + (255,))

# Shade the snow bank a little toward the bottom so the dock sits on calm color.
img = over(img, front)
img = add_glow(img, glow(warm, 40, 0.9))
img = add_glow(img, glow(lights, 9, 1.4))
img = add_glow(img, glow(lights, 30, 0.6))
img = over(img, lights)
# Warm light from the windows and the tree on the snow.
for cx, cy, rad, gain in [(245, 700, 260, 0.22), (418, 690, 160, 0.14), (TX, TB - 120, 330, 0.18)]:
    d2 = ((xx - cx * S) ** 2 + (yy - cy * H / 900) ** 2) / (rad * S) ** 2
    img = img + col(*WARM) * (gain * np.exp(-d2 * 2.2))[..., None]
snow_shade = fbm(W, H, 120 * S, 3, 51)
low = smooth((v - 0.8) / 0.2)
img = img * (1 - 0.12 * low * snow_shade)[..., None]
drift = smooth((fbm(W, H, 200 * S, 3, 61) - 0.45) / 0.25) * smooth((v - 0.76) / 0.06)
img = lerp(img, col(150, 166, 214), 0.22 * drift)
smoke = Image.new("RGBA", (W, H))
kd0 = ImageDraw.Draw(smoke)
for cx0, cy0 in [(170 + 150 * 0.76, 700 - 70 - 52 * 0.88), (372 + 92 * 0.76, 690 - 46 - 34 * 0.88)]:
    for k in range(14):
        t = k / 13
        r = 6 + 22 * t
        sx = cx0 + 40 * t + 10 * math.sin(t * 5)
        sy = cy0 - 150 * t
        kd0.ellipse([P(sx - r, sy - r), P(sx + r, sy + r)], fill=(200, 206, 226, int(70 * (1 - t))))
img = over(img, smoke.filter(ImageFilter.GaussianBlur(8 * S)))

# --- Falling snow -----------------------------------------------------------------------
for size, count, blur in [(1.1, 520, 0), (2.0, 180, 1.2), (3.6, 36, 3)]:
    flakes = Image.new("RGBA", (W, H))
    kd = ImageDraw.Draw(flakes)
    for _ in range(int(count * S)):
        x, y = rng.random() * W, rng.random() * H
        r = size * S * rng.uniform(0.6, 1.2)
        kd.ellipse((x - r, y - r, x + r, y + r), fill=(250, 252, 255, rng.randint(120, 230)))
    if blur:
        flakes = flakes.filter(ImageFilter.GaussianBlur(blur * S))
    img = over(img, flakes)

# --- Finish ------------------------------------------------------------------------------
img = img * (1 - 0.4 * (1 - smooth(v / 0.08)))[..., None]
img = img * (1 - 0.25 * smooth((v - 0.9) / 0.1))[..., None]
vig = 1 - 0.28 * smooth((np.sqrt((u - 0.5) ** 2 * 1.2 + (v - 0.5) ** 2) - 0.35) / 0.45)
img = img * vig[..., None]
noise = np.random.default_rng(5).normal(0, 0.01, (H, W, 1)).astype(np.float32)
img = np.clip(img + noise, 0, 1)

Image.fromarray((img * 255).astype(np.uint8)).save(OUT, quality=90, optimize=True, progressive=True)
print("wrote", OUT, W, H)
