#!/usr/bin/env python3
"""Draws the Fantasy theme's wallpaper: a castle on a crag under a big moon at dusk.

Everything is made here from code (no outside art): layered noise for sky, clouds,
mountains and mist, and drawn shapes for the castle, waterfall and pines.

    python3 tools/themes/fantasy_wallpaper.py out.jpg [width]
"""

import math
import random
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

OUT = sys.argv[1] if len(sys.argv) > 1 else "fantasy.jpg"
W = int(sys.argv[2]) if len(sys.argv) > 2 else 2880
H = W * 10 // 16
S = W / 1440.0  # sizes below are written for 1440 by 900
rng = random.Random(11)
nrng = np.random.default_rng(11)

yy, xx = np.mgrid[0:H, 0:W].astype(np.float32)
u, v = xx / W, yy / H  # 0..1 across and down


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
    """Smooth value noise, cell = size of one lattice square in pixels."""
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


def fbm1d(n, cell, octaves, seed, gain=0.5):
    return fbm(n, 1, cell, octaves, seed, gain)[0]


img = np.zeros((H, W, 3), np.float32)

# --- Sky ----------------------------------------------------------------------------------
top, upper, mid, low, glow = col(8, 10, 30), col(22, 26, 70), col(48, 58, 118), col(112, 98, 150), col(246, 178, 120)
t = v / 0.62
sky = np.where(
    (t < 0.45)[..., None],
    lerp(top, upper, t / 0.45),
    np.where((t < 0.8)[..., None], lerp(upper, mid, (t - 0.45) / 0.35), lerp(mid, low, (t - 0.8) / 0.2)),
)
# warm glow low on the left, where the sun went down
gx, gy = 0.22, 0.6
d = np.sqrt(((u - gx) * 1.0) ** 2 + ((v - gy) * 2.2) ** 2)
sky = lerp(sky, glow, np.exp(-((d / 0.28) ** 2)) * 0.85)
img[:] = sky

# stars, fading out toward the horizon and the moon
MX, MY, MR = 0.76 * W, 0.2 * H, 70 * S
star_fade = np.clip(1 - v / 0.5, 0, 1)
for _ in range(int(1400 * S * S)):
    x, y = rng.random() * W, rng.random() ** 1.6 * H * 0.55
    if math.hypot(x - MX, y - MY) < MR * 3.2:
        continue
    b = rng.random() ** 3 * star_fade[int(y), int(x)]
    r = (0.6 + rng.random() * (1.4 if b > 0.5 else 0.6)) * S
    x0, y0, x1, y1 = int(x - 3 * r), int(y - 3 * r), int(x + 3 * r) + 1, int(y + 3 * r) + 1
    if x0 < 0 or y0 < 0 or x1 >= W or y1 >= H:
        continue
    dd = np.hypot(xx[y0:y1, x0:x1] - x, yy[y0:y1, x0:x1] - y)
    a = np.exp(-((dd / r) ** 2)) * b
    tint = col(255, 244, 220) if rng.random() < 0.5 else col(200, 214, 255)
    img[y0:y1, x0:x1] = lerp(img[y0:y1, x0:x1], tint, a)

# moon: halo, disc with soft mare shading
dm = np.hypot(xx - MX, yy - MY)
img = lerp(img, col(170, 190, 240), np.exp(-((dm / (MR * 4.0)) ** 2)) * 0.35)
img = lerp(img, col(230, 236, 255), np.exp(-((dm / (MR * 1.6)) ** 2)) * 0.35)
mare = fbm(W, H, 40 * S, 3, 5)
disc = np.clip((MR - dm) / (1.5 * S), 0, 1)
moon_col = lerp(col(255, 250, 232), col(206, 210, 226), smooth((mare - 0.45) * 3) * 0.7)
img = lerp(img, moon_col, disc)

# clouds: soft streaks lit by the moon on top and by the glow underneath
cn = fbm(W, H, 260 * S, 5, 21)
stretch = fbm(W, H, 90 * S, 3, 33)
band = np.exp(-(((v - 0.36) / 0.09) ** 2)) + 0.7 * np.exp(-(((v - 0.16) / 0.05) ** 2))
cloud = smooth((cn * 0.75 + stretch * 0.25 - 0.52) * 5) * band
lit = lerp(col(60, 66, 120), col(190, 186, 226), np.exp(-((dm / (MR * 6)) ** 2)))
lit = lerp(lit, col(236, 150, 130), np.exp(-((d / 0.35) ** 2)) * 0.8)
img = lerp(img, lit, cloud * 0.75)


# --- Ridges: mountain layers fading into the haze --------------------------------------
def ridge_mask(base, amp, cell, seed, sharp=True):
    n = fbm1d(W, cell * S, 6, seed)
    if sharp:  # ridged noise gives peaks, not hills
        n2 = 1 - np.abs(fbm1d(W, cell * 0.6 * S, 4, seed + 5) * 2 - 1)
        n = n * 0.55 + n2 * 0.45
    heights = (base - amp * (n - 0.3)) * H
    return yy >= heights[None, :], heights


haze = col(96, 96, 156)
layers = [
    (0.66, 0.34, 420, 3, 0.62, col(60, 62, 120)),
    (0.70, 0.30, 300, 7, 0.42, col(40, 42, 92)),
    (0.76, 0.26, 220, 13, 0.22, col(26, 26, 64)),
]
for base, amp, cell, seed, hz, c in layers:
    m, hts = ridge_mask(base, amp, cell, seed)
    # moonlit faces: the side of each slope facing the moon (to the right) is lighter
    slope = np.convolve(np.gradient(hts), np.ones(int(24 * S)) / int(24 * S), mode="same")[None, :]
    face = np.clip(slope * 0.06 / S, -1, 1)
    shade = lerp(c, c * 1.0 + col(40, 44, 70), np.clip(face, 0, 1))
    # snow near the tops of the far range
    depth = (yy - hts[None, :]) / H
    if seed == 3:
        snow = smooth((0.028 - depth) * 60) * (hts[None, :] < base * H - 0.12 * H)
        shade = lerp(shade, col(176, 182, 226), snow * 0.8)
    shade = lerp(shade, haze, hz * (1 - np.clip(depth * 6, 0, 1)) + hz * 0.4)
    img = np.where(m[..., None], shade, img)

# mist pooled in the valley
mist_n = fbm(W, H, 200 * S, 4, 44)
mist = smooth((mist_n - 0.35) * 2.2) * np.exp(-(((v - 0.8) / 0.07) ** 2))
img = lerp(img, col(150, 150, 200), mist * 0.55)

# --- Castle on a crag --------------------------------------------------------------------
SS = 2  # supersample the drawn shapes
cw, ch = W * SS, H * SS
k = S * SS
CX = 0.63 * W * SS  # castle's center line
BASE = 0.6 * H * SS  # where the castle sits on the rock


def layer():
    return Image.new("L", (cw, ch), 0)


rock, body, roof, win, lightside = layer(), layer(), layer(), layer(), layer()
dr, db, dro, dw, dl = (ImageDraw.Draw(i) for i in (rock, body, roof, win, lightside))

# the crag: a tall jagged rock under the castle, widening to the valley floor
pts = [(CX - 160 * k, BASE + 6 * k)]
for i in range(1, 12):
    jag = (rng.random() - 0.5) * 26 * k
    pts.append((CX - 160 * k - i**1.35 * 9 * k + jag, BASE + i * 26 * k))
pts += [(CX - 360 * k, ch), (CX + 330 * k, ch)]
for i in range(11, 0, -1):
    jag = (rng.random() - 0.5) * 26 * k
    pts.append((CX + 150 * k + i**1.35 * 10 * k + jag, BASE + i * 26 * k))
pts.append((CX + 150 * k, BASE + 6 * k))
dr.polygon(pts, fill=255)
# the cliff on the far side of the bridge
lp = [(CX - 520 * k, BASE + 30 * k), (CX - 470 * k, BASE + 36 * k)]
for i in range(1, 9):
    lp.append((CX - 470 * k + i * 6 * k + (rng.random() - 0.5) * 20 * k, BASE + 36 * k + i * 32 * k))
lp += [(CX - 400 * k, ch), (CX - 700 * k, ch), (CX - 640 * k, BASE + 120 * k)]
dr.polygon(lp, fill=255)
# a stone bridge across, on round arches
bx0, bx1 = CX - 480 * k, CX - 150 * k
dr.rectangle([bx0, BASE + 40 * k, bx1, BASE + 240 * k], fill=255)
span = (bx1 - bx0) / 4
for i in range(4):
    ax0, ax1 = bx0 + i * span + 12 * k, bx0 + (i + 1) * span - 12 * k
    dr.ellipse([ax0, BASE + 66 * k, ax1, BASE + 66 * k + (ax1 - ax0)], fill=0)
    dr.rectangle([ax0, BASE + 66 * k + (ax1 - ax0) / 2, ax1, BASE + 240 * k], fill=0)
# little merlons along the bridge's parapet
for x in np.arange(bx0, bx1, 14 * k):
    dr.rectangle([x, BASE + 32 * k, x + 7 * k, BASE + 40 * k], fill=255)


def tower(x, w, h, cone=True, cone_h=None, spire=False, crenel=True, windows=3):
    """A round tower: a body, a roof cone or battlements, lit windows."""
    top = BASE - h * k
    db.rectangle([x - w / 2 * k, top, x + w / 2 * k, BASE + 10 * k], fill=255)
    # the moonlit right edge
    dl.rectangle([x + w * 0.18 * k, top, x + w / 2 * k, BASE + 10 * k], fill=255)
    if cone:
        chh = (cone_h or w * 1.7) * k
        dro.polygon([(x - w * 0.62 * k, top + 2 * k), (x + w * 0.62 * k, top + 2 * k), (x, top - chh)], fill=255)
        if spire:
            dro.rectangle([x - 1.2 * k, top - chh - 26 * k, x + 1.2 * k, top - chh], fill=255)
            # a pennant
            dro.polygon(
                [
                    (x + 1.2 * k, top - chh - 26 * k),
                    (x + 22 * k, top - chh - 21 * k),
                    (x + 1.2 * k, top - chh - 16 * k),
                ],
                fill=255,
            )
        # eaves
        db.rectangle([x - w * 0.62 * k, top - 2 * k, x + w * 0.62 * k, top + 4 * k], fill=255)
    elif crenel:
        n = max(3, int(w / 7))
        for i in range(n):
            if i % 2 == 0:
                cx0 = x - w / 2 * k + i * (w * k / n)
                db.rectangle([cx0, top - 7 * k, cx0 + w * k / n, top], fill=255)
    for i in range(windows):
        wy = top + (24 + i * (h - 40) / max(1, windows)) * k
        if wy > BASE - 8 * k:
            break
        ww = max(2.5, w * 0.12) * k
        dw.rectangle([x - ww / 2, wy, x + ww / 2, wy + ww * 2.2], fill=255)
        dw.ellipse([x - ww / 2, wy - ww / 2, x + ww / 2, wy + ww / 2], fill=255)


# curtain walls between towers
db.rectangle([CX - 140 * k, BASE - 70 * k, CX + 130 * k, BASE + 10 * k], fill=255)
for i in range(0, 270, 12):
    db.rectangle([CX - 140 * k + i * k, BASE - 78 * k, CX - 134 * k + i * k, BASE - 70 * k], fill=255)
# the great hall with a steep roof
db.rectangle([CX - 70 * k, BASE - 130 * k, CX + 40 * k, BASE], fill=255)
dro.polygon([(CX - 78 * k, BASE - 128 * k), (CX + 48 * k, BASE - 128 * k), (CX - 15 * k, BASE - 190 * k)], fill=255)
for i in range(5):
    wx = CX - 60 * k + i * 21 * k
    dw.rectangle([wx, BASE - 104 * k, wx + 6 * k, BASE - 84 * k], fill=255)
    dw.ellipse([wx, BASE - 107 * k, wx + 6 * k, BASE - 101 * k], fill=255)
dl.rectangle([CX + 10 * k, BASE - 130 * k, CX + 40 * k, BASE], fill=255)

tower(CX - 140 * 1.0 * k, 34, 150, windows=3)
tower(CX + 128 * k, 30, 130, windows=3)
tower(CX - 95 * k, 24, 205, windows=4)
tower(CX + 70 * k, 26, 180, windows=4)
tower(CX - 10 * k, 30, 290, cone_h=96, spire=True, windows=6)  # the keep
tower(CX + 30 * k, 16, 240, cone_h=50, windows=4)
tower(CX - 170 * k, 22, 92, cone=False, windows=1)
# a gatehouse at the bridge end
db.rectangle([CX - 178 * k, BASE - 20 * k, CX - 140 * k, BASE + 70 * k], fill=255)
dw.ellipse([CX - 168 * k, BASE + 30 * k, CX - 150 * k, BASE + 48 * k], fill=255)
dw.rectangle([CX - 168 * k, BASE + 39 * k, CX - 150 * k, BASE + 62 * k], fill=255)


def down(im, blur=0):
    im = im.resize((W, H), Image.LANCZOS)
    if blur:
        im = im.filter(ImageFilter.GaussianBlur(blur))
    return np.asarray(im, np.float32) / 255.0


m_rock, m_body, m_roof, m_win, m_lit = map(down, (rock, body, roof, win, lightside))
glow_win = down(win, 9 * S)

rock_tex = fbm(W, H, 30 * S, 4, 70)
strata = 0.5 + 0.5 * np.sin(yy / (6 * S) + fbm(W, H, 60 * S, 3, 71) * 4)
rock_col = lerp(col(20, 21, 48), col(32, 32, 68), smooth(rock_tex * 0.35 + strata * 0.65))
# moonlight catches the crag's right edge
edge = down(rock.filter(ImageFilter.MinFilter(int(9 * SS * S) | 1)))
rim = np.clip(m_rock - edge, 0, 1) * (xx > CX / SS) * np.clip(1.2 - (yy - BASE / SS) / (0.25 * H), 0, 1)
rock_col = lerp(rock_col, col(120, 126, 186), rim * 0.9)
img = lerp(img, rock_col, m_rock)
body_tex = fbm(W, H, 10 * S, 3, 80)[..., None] * 0.08
stone = lerp(col(28, 28, 62), col(86, 90, 150), m_lit) + body_tex - 0.04
stone = lerp(stone, col(40, 40, 80), np.clip((yy - (BASE / SS - 40 * S)) / (90 * S), 0, 1) * 0.5)
img = lerp(img, stone, m_body)
roof_col = lerp(col(24, 22, 56), col(62, 54, 108), np.clip((xx - CX / SS) / (60 * S) + 0.4, 0, 1))
img = lerp(img, roof_col, m_roof)
img = lerp(img, col(255, 190, 100), glow_win * 0.55)
img = lerp(img, col(255, 222, 150), m_win)

# a waterfall from the crag's left side into the mist
fx = CX / SS - 132 * S
streak = 0.5 + 0.5 * np.sin((xx - fx) / (1.6 * S) + fbm(W, H, 60 * S, 2, 90) * 6)
fall = smooth((8 * S - np.abs(xx - fx - (yy - 0.66 * H) * 0.04)) / (3 * S)) * (yy > 0.665 * H) * (yy < 0.9 * H)
img = lerp(img, col(200, 210, 246), fall * (0.55 + 0.35 * streak))
spray = np.exp(-(((xx - fx - 12 * S) / (60 * S)) ** 2 + ((yy - 0.87 * H) / (24 * S)) ** 2))
img = lerp(img, col(190, 196, 236), spray * 0.6)

# a second, lower veil of mist across the castle's feet
mist2 = smooth((fbm(W, H, 140 * S, 4, 55) - 0.42) * 2.5) * np.exp(-(((v - 0.86) / 0.05) ** 2))
img = lerp(img, col(132, 132, 186), mist2 * 0.6)

# --- Foreground: a dark ridge with pines, where the dock sits ----------------------------
fg_n = fbm1d(W, 300 * S, 5, 99)
fg_h = (0.9 - 0.08 * (fg_n - 0.5) - 0.07 * np.exp(-(((np.arange(W) / W - 0.08) / 0.12) ** 2))) * H
fg = layer()
dfg = ImageDraw.Draw(fg)
dfg.polygon([(0, ch)] + [(x * SS, fg_h[x] * SS) for x in range(0, W, 4)] + [(cw, ch)], fill=255)
for _ in range(int(70 * S)):
    x = rng.random()
    # thicker at the two sides, open in the middle so the castle stays clear
    if 0.3 < x < 0.85 and rng.random() < 0.8:
        continue
    px = x * W
    base = fg_h[min(W - 1, int(px))] + 6 * S
    h = (40 + rng.random() * 90) * S * (1.4 if x < 0.15 or x > 0.92 else 1)
    wdt = h * 0.32
    tiers = 6
    for i in range(tiers):
        ty = base - h * (i / tiers) * 0.9
        tw = wdt * (1 - i / tiers)
        dfg.polygon([((px - tw) * SS, ty * SS), ((px + tw) * SS, ty * SS), (px * SS, (ty - h * 0.28) * SS)], fill=255)
    dfg.rectangle([(px - 2 * S) * SS, (base - 10 * S) * SS, (px + 2 * S) * SS, base * SS], fill=255)
m_fg = down(fg)
img = lerp(img, col(9, 10, 26), m_fg)

# a soft vignette, and a whisper of grain so gradients don't band
dv = np.hypot((u - 0.5) * 1.2, (v - 0.48))
img *= (1 - 0.35 * smooth((dv - 0.35) / 0.5))[..., None]
img += (nrng.random((H, W, 1)).astype(np.float32) - 0.5) / 255.0 * 2

out = Image.fromarray((np.clip(img, 0, 1) * 255).astype(np.uint8))
out.save(OUT, quality=90, optimize=True) if OUT.endswith(".jpg") else out.save(OUT, optimize=True)
print(OUT, W, H)
