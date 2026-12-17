#!/usr/bin/env python3
"""Draws the Cyberpunk theme's wallpaper: a neon city at night in the rain.

Everything is made here from code (no outside art): layered towers with lit windows,
glowing signs, magenta and cyan haze, light trails on a skyway, and a wet street that
mirrors it all.

    python3 tools/themes/cyberpunk_wallpaper.py out.jpg [width]
"""

import random
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

OUT = sys.argv[1] if len(sys.argv) > 1 else "cyberpunk.jpg"
W = int(sys.argv[2]) if len(sys.argv) > 2 else 2880
H = W * 10 // 16
S = W / 1440.0  # sizes below are written for 1440 by 900
rng = random.Random(7)

yy, xx = np.mgrid[0:H, 0:W].astype(np.float32)
u, v = xx / W, yy / H

CYAN = (40, 236, 255)
MAGENTA = (255, 46, 170)
VIOLET = (150, 80, 255)
AMBER = (255, 176, 64)
LIME = (150, 255, 120)
NEONS = [CYAN, MAGENTA, VIOLET, AMBER, CYAN, MAGENTA]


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


HORIZON = 0.8  # where the street starts
street_y = int(H * HORIZON)

# --- Sky --------------------------------------------------------------------------------
top, upper, haze, low = col(5, 3, 16), col(20, 8, 44), col(78, 18, 92), col(150, 36, 120)
t = v / HORIZON
img = np.where(
    (t < 0.5)[..., None],
    lerp(top, upper, smooth(t / 0.5)),
    np.where((t < 0.85)[..., None], lerp(upper, haze, smooth((t - 0.5) / 0.35)), lerp(haze, low, (t - 0.85) / 0.15)),
)
# Low clouds lit from below by the city.
clouds = fbm(W, H, 260 * S, 5, 3)
cloud_mask = smooth((clouds - 0.48) / 0.3) * smooth((v - 0.05) / 0.4) * (1 - smooth((v - 0.62) / 0.2))
img = lerp(img, col(120, 34, 128), cloud_mask * 0.5)
img = img + col(70, 14, 90) * (cloud_mask * smooth(v / 0.6))[..., None] * 0.6
# The city's own light on the low sky.
img = img + col(150, 30, 120) * (np.exp(-(((v - HORIZON) / 0.22) ** 2)) * 0.45)[..., None]

# A pale moon behind the haze.
mx, my, mr = 0.2 * W, 0.17 * H, 46 * S
d = np.sqrt((xx - mx) ** 2 + (yy - my) ** 2)
img = img + col(255, 150, 220) * (np.exp(-((d / (mr * 3.2)) ** 2)) * 0.22)[..., None]
moon = np.clip((mr - d) / (1.5 * S), 0, 1) * (0.55 + 0.25 * fbm(W, H, 30 * S, 3, 9))
img = lerp(img, col(255, 210, 236), moon * 0.85)

# Faint stars, only high up.
star = Image.new("RGBA", (W, H))
sd = ImageDraw.Draw(star)
for _ in range(int(260 * S)):
    x, y = rng.random() * W, rng.random() * H * 0.4
    r = rng.choice([0.6, 0.8, 1.0, 1.3]) * S
    sd.ellipse((x - r, y - r, x + r, y + r), fill=(230, 220, 255, rng.randint(40, 140)))
img = over(img, star)


# --- Towers -----------------------------------------------------------------------------
def towers(depth):
    """One row of towers. depth 0 is farthest. Returns its layer and its glow layer."""
    layer = Image.new("RGBA", (W, H))
    lights = Image.new("RGBA", (W, H))
    dr, lr = ImageDraw.Draw(layer), ImageDraw.Draw(lights)
    far = 1 - depth / 3
    body = tuple(int(c) for c in (np.array([42, 14, 66]) * far + np.array([8, 6, 20]) * (1 - far)))
    edge = tuple(int(c) for c in (np.array([110, 40, 140]) * far + np.array([40, 60, 110]) * (1 - far)))
    base = street_y + int(4 * S)
    x = -rng.random() * 40 * S
    while x < W:
        w = (rng.uniform(34, 70) + depth * 14) * S
        tall = (rng.uniform(150, 360) - depth * 25) * S * (1.3 if rng.random() < 0.2 else 1)
        if depth == 0:
            tall *= 1.3
        if depth == 3:
            tall = rng.uniform(70, 260) * S
        top_y = base - tall
        dr.rectangle((x, top_y, x + w, base), fill=body + (255,))
        # Setbacks and a crown.
        if rng.random() < 0.5:
            sw = w * rng.uniform(0.45, 0.7)
            sh = rng.uniform(20, 60) * S
            sx = x + (w - sw) / 2
            dr.rectangle((sx, top_y - sh, sx + sw, top_y), fill=body + (255,))
            top_y -= sh
            w_top = (sx, sx + sw)
        else:
            w_top = (x, x + w)
        if rng.random() < 0.55:
            ax = rng.uniform(*w_top)
            ah = rng.uniform(18, 70) * S
            dr.line((ax, top_y, ax, top_y - ah), fill=body + (255,), width=max(1, int(2 * S)))
            r = 1.8 * S
            lr.ellipse((ax - r, top_y - ah - r, ax + r, top_y - ah + r), fill=(255, 60, 80, 255))
        # A rim of reflected neon on one side.
        dr.line((x + w - 1, top_y + 4, x + w - 1, base), fill=edge + (160,), width=max(1, int(1.2 * S)))
        # Windows.
        cw, ch = (2.4 + depth * 0.7) * S, (1.8 + depth * 0.5) * S
        gap = (2.4 + depth * 0.4) * S
        lit_share = rng.uniform(0.18, 0.5)
        palette = [(255, 200, 120), (120, 230, 255), (255, 120, 210), (200, 190, 255)]
        tone = rng.choice(palette)
        yv = top_y + 10 * S
        while yv < base - ch:
            xv = x + 5 * S
            row_on = rng.random() < 0.85
            while xv < x + w - cw - 4 * S:
                if row_on and rng.random() < lit_share:
                    a = int(rng.uniform(90, 230) * (0.35 + 0.65 * depth / 3))
                    c = tone if rng.random() < 0.8 else rng.choice(palette)
                    lr.rectangle((xv, yv, xv + cw, yv + ch), fill=c + (a,))
                xv += cw + gap
            yv += ch + gap
        # Some towers carry a vertical neon strip down a corner.
        if rng.random() < 0.25 + depth * 0.1:
            c = rng.choice(NEONS)
            sx = x + rng.choice([3 * S, w - 4 * S])
            end = max(top_y + 20 * S, base - rng.uniform(40, 140) * S)
            lr.rectangle((sx, top_y + 8 * S, sx + 1.6 * S, end), fill=c + (230,))
        x += w + rng.uniform(-6, 18) * S
    return layer, lights


def sign(d_layer, d_glow, x, y, w, h, c, vertical):
    """A neon sign: a dark plate, a bright outline and rows of made-up glyphs."""
    d_layer.rectangle((x, y, x + w, y + h), fill=(10, 6, 22, 255))
    lw = max(2, int(2.2 * S))
    d_glow.rectangle((x, y, x + w, y + h), outline=c + (255,), width=lw)
    pad = 6 * S
    if vertical:
        gy = y + pad
        while gy < y + h - pad * 2:
            gs = w - pad * 2
            glyph(d_glow, x + pad, gy, gs, c)
            gy += gs + pad
    else:
        gx = x + pad
        while gx < x + w - pad * 2:
            gs = h - pad * 2
            glyph(d_glow, gx, y + pad, gs, c)
            gx += gs + pad * 0.8


def glyph(d, x, y, s, c):
    """A made-up character from a few strokes, so no real words appear on the signs."""
    lw = max(2, int(s * 0.13))
    pts = [
        (x + s * a, y + s * b)
        for a, b in [
            (0.1, 0.1),
            (0.5, 0.1),
            (0.9, 0.1),
            (0.1, 0.5),
            (0.5, 0.5),
            (0.9, 0.5),
            (0.1, 0.9),
            (0.5, 0.9),
            (0.9, 0.9),
        ]
    ]
    for _ in range(rng.randint(3, 4)):
        a, b = rng.sample(range(9), 2)
        d.line((pts[a], pts[b]), fill=c + (255,), width=lw)


rows = []
for depth in range(4):
    rows.append(towers(depth))

# A giant tower in the back, right of center, its crown lost in cloud.
mega = Image.new("RGBA", (W, H))
mega_l = Image.new("RGBA", (W, H))
md, ml = ImageDraw.Draw(mega), ImageDraw.Draw(mega_l)
cx, mw = 0.64 * W, 120 * S
md.polygon(
    [
        (cx - mw / 2, street_y),
        (cx - mw * 0.32, 0.08 * H),
        (cx - mw * 0.12, 0.02 * H),
        (cx + mw * 0.12, 0.02 * H),
        (cx + mw * 0.32, 0.08 * H),
        (cx + mw / 2, street_y),
    ],
    fill=(34, 12, 58, 255),
)
for i, f in enumerate([-0.22, 0, 0.22]):
    c = CYAN if i != 1 else MAGENTA
    ml.line((cx + f * mw, 0.1 * H, cx + f * mw * 1.6, street_y), fill=c + (150,), width=max(1, int(1.5 * S)))
for k in range(18):
    yk = 0.12 * H + k * 0.036 * H
    hw = mw * (0.3 + 0.2 * (yk / street_y))
    ml.line((cx - hw, yk, cx + hw, yk), fill=(255, 120, 220, 70), width=max(1, int(1 * S)))

img = over(img, mega)
img = add(img, mega_l, 0.9)
img = add_glow(img, glow(mega_l, 14, 0.8))

# Haze between rows, thicker in the back.
fog = fbm(W, H, 180 * S, 4, 21)
for depth, (layer, lights) in enumerate(rows):
    img = over(img, layer)
    img = add(img, lights, 1.0)
    for r, gn in [(2.5, 0.7), (9 + depth * 3, 0.6)]:
        img = add_glow(img, glow(lights, r, gn))
    # Mist pooling at the towers' feet, lit by the street.
    mist = np.exp(-(((v - (HORIZON - 0.015 * (3 - depth))) / 0.05) ** 2)) * (0.5 + 0.9 * fog)
    img = img + (col(255, 60, 170) if depth % 2 == 0 else col(60, 140, 255)) * (mist * 0.08)[..., None]
    # Fog in front of all but the nearest row.
    if depth < 3:
        band = smooth((v - 0.15) / 0.5) * (1 - smooth((v - HORIZON) / 0.02))
        tint = col(110, 28, 120) if depth % 2 == 0 else col(46, 40, 120)
        img = lerp(img, tint, band * (0.4 - depth * 0.11) * (0.6 + 0.7 * fog))

# Signs on the near towers.
signs = Image.new("RGBA", (W, H))
signs_g = Image.new("RGBA", (W, H))
sd, sg = ImageDraw.Draw(signs), ImageDraw.Draw(signs_g)
placed = []
for _ in range(60):
    if len(placed) >= 12:
        break
    c = rng.choice(NEONS)
    if rng.random() < 0.6:
        w = rng.uniform(26, 40) * S
        h = rng.uniform(110, 230) * S
    else:
        w = rng.uniform(110, 200) * S
        h = rng.uniform(30, 44) * S
    x = rng.uniform(0.02, 0.96) * W - w / 2
    y = rng.uniform(0.38, 0.72) * H
    if y + h > street_y - 10 * S:
        y = street_y - 10 * S - h
    box = (x - 14 * S, y - 14 * S, x + w + 14 * S, y + h + 14 * S)
    if any(box[0] < q[2] and q[0] < box[2] and box[1] < q[3] and q[1] < box[3] for q in placed):
        continue
    placed.append(box)
    sign(sd, sg, x, y, w, h, c, h > w)
img = over(img, signs)
img = add(img, signs_g, 1.0)
for r, gn in [(2, 1.0), (8, 1.0), (24, 0.8), (60, 0.5)]:
    img = add_glow(img, glow(signs_g, r, gn))

# --- Skyway with light trails ----------------------------------------------------------------
sky_layer = Image.new("RGBA", (W, H))
trails = Image.new("RGBA", (W, H))
kd, td = ImageDraw.Draw(sky_layer), ImageDraw.Draw(trails)
y0 = 0.66 * H
kd.rectangle((0, y0, W, y0 + 10 * S), fill=(12, 6, 26, 255))
for px in np.arange(60 * S, W, 260 * S):
    kd.rectangle((px, y0 + 10 * S, px + 14 * S, street_y), fill=(10, 5, 22, 255))
kd.rectangle((0, y0 - 3 * S, W, y0), fill=(30, 14, 50, 255))
for lane, c in [(2.5, (255, 60, 90)), (6.5, (255, 236, 210))]:
    for _ in range(14):
        a = rng.uniform(-200, W)
        ln = rng.uniform(160, 520) * S
        td.line((a, y0 + lane * S, a + ln, y0 + lane * S), fill=c + (235,), width=max(2, int(2 * S)))
td.line((0, y0 - 3 * S, W, y0 - 3 * S), fill=CYAN + (150,), width=max(1, int(1 * S)))
img = over(img, sky_layer)
img = add(img, trails, 1.0)
for r, gn in [(3, 1.0), (14, 0.7)]:
    img = add_glow(img, glow(trails, r, gn))

# --- Wet street: a mirror of the city, darker and smeared by ripples ----------------------
mirror_h = H - street_y
src = img[street_y - mirror_h : street_y][::-1].copy()
ripple = fbm(W, mirror_h, 40 * S, 3, 33)
shift = ((ripple - 0.5) * 18 * S).astype(int)
rows_idx = np.arange(mirror_h)[:, None]
cols_idx = np.clip(np.arange(W)[None, :] + shift, 0, W - 1)
refl = src[rows_idx, cols_idx]
refl_img = Image.fromarray((np.clip(refl, 0, 1) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(radius=2 * S))
refl = np.asarray(refl_img, np.float32) / 255
ground = col(6, 4, 14)
fade = smooth(np.arange(mirror_h) / mirror_h)[:, None]
street = lerp(refl * 0.55, ground, 0.25 + 0.7 * fade)
img[street_y:] = street
# A thin bright kerb line where the street meets the city.
img[street_y : street_y + max(1, int(1.2 * S))] += col(120, 60, 160) * 0.6

# --- Rain --------------------------------------------------------------------------------
rain = Image.new("RGBA", (W, H))
rd = ImageDraw.Draw(rain)
for _ in range(int(1400 * S)):
    x, y = rng.random() * W, rng.random() * H
    ln = rng.uniform(10, 26) * S
    rd.line((x, y, x - ln * 0.18, y + ln), fill=(200, 210, 255, rng.randint(14, 40)), width=1)
img = add(img, rain, 1.0)

# --- Finish: darken the top for the menu bar and the very bottom for the dock -----------
img = img * (1 - 0.45 * (1 - smooth(v / 0.08)))[..., None]
img = img * (1 - 0.35 * smooth((v - 0.9) / 0.1))[..., None]
vig = 1 - 0.32 * smooth((np.sqrt((u - 0.5) ** 2 * 1.2 + (v - 0.5) ** 2) - 0.35) / 0.45)
img = img * vig[..., None]
noise = np.random.default_rng(5).normal(0, 0.012, (H, W, 1)).astype(np.float32)
img = np.clip(img + noise, 0, 1)

Image.fromarray((img * 255).astype(np.uint8)).save(OUT, quality=90, optimize=True, progressive=True)
print("wrote", OUT, W, H)
