#!/usr/bin/env python3
"""Draws the Scriptorium theme's wallpaper: a monk's writing desk by candlelight.

An open manuscript with an illuminated letter, a candle, an inkwell and quill, a shelf of
bound books and a pointed-arch window onto a moonlit night. Everything is made here from
code (no outside art).

    python3 tools/themes/scriptorium_wallpaper.py out.jpg [width]
"""

import math
import random
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

OUT = sys.argv[1] if len(sys.argv) > 1 else "scriptorium.jpg"
W = int(sys.argv[2]) if len(sys.argv) > 2 else 2880
H = W * 10 // 16
S = W / 1440.0
rng = random.Random(4)

yy, xx = np.mgrid[0:H, 0:W].astype(np.float32)
u, v = xx / W, yy / H

INK = (38, 26, 20)
RED = (176, 44, 30)
LAPIS = (34, 62, 150)
GOLD = (222, 176, 82)
GOLD_DARK = (150, 104, 40)
PARCH = (236, 218, 178)


def col(*c):
    return np.array(c, dtype=np.float32) / 255.0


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


def P(x, y):
    """A point given in 1440 by 900 units."""
    return (x * S, y * S)


def R(x0, y0, x1, y1):
    return (x0 * S, y0 * S, x1 * S, y1 * S)


def to_np(layer):
    return np.asarray(layer, dtype=np.float32) / 255.0


def over(img, layer):
    a = to_np(layer)
    return img * (1 - a[..., 3:4]) + a[..., :3] * a[..., 3:4]


def new():
    im = Image.new("RGBA", (W, H))
    return im, ImageDraw.Draw(im)


DESK = 600  # top of the desk, in 1440 by 900 units
CANDLE = (1010, 440)  # the flame

# --- Back wall: dressed stone ---------------------------------------------------------------
grain = fbm(W, H, 50 * S, 4, 2)
img = np.zeros((H, W, 3), np.float32) + col(92, 74, 60)
img *= (0.82 + 0.3 * grain)[..., None]
wall, wd = new()
row_h = 46
for r in range(int(DESK / row_h) + 1):
    y = r * row_h
    wd.line([P(0, y), P(1440, y)], fill=(40, 30, 24, 170), width=max(1, int(2 * S)))
    x = -rng.uniform(0, 90) if r % 2 else -rng.uniform(40, 130)
    while x < 1440:
        bw = rng.uniform(80, 150)
        wd.line([P(x, y), P(x, y + row_h)], fill=(40, 30, 24, 150), width=max(1, int(2 * S)))
        # Each block a little lighter or darker.
        shade = rng.randint(-14, 14)
        wd.rectangle(
            R(x + 1.5, y + 1.5, x + bw - 1.5, y + row_h - 1.5), fill=(128 + shade, 104 + shade, 86 + shade, 40)
        )
        wd.line([P(x + 2, y + 2), P(x + bw - 2, y + 2)], fill=(170, 140, 112, 50), width=max(1, int(1 * S)))
        x += bw
img = over(img, wall)

# --- The window: a pointed arch onto the night ------------------------------------------------
wx0, wx1, wy0, wy1 = 150, 470, 120, 540
cx = (wx0 + wx1) / 2
arch = Image.new("L", (W, H))
ad = ImageDraw.Draw(arch)


def pointed_arch(d, x0, x1, y_spring, y_bottom, fill):
    """Two circular arcs meeting in a point, over a rectangle."""
    span = x1 - x0
    rad = span * 0.92
    pts = []
    for i in range(41):
        t = i / 40
        a = math.acos(1 - span / (2 * rad)) * t
        pts.append((x0 + rad - rad * math.cos(a), y_spring - rad * math.sin(a)))
    apex = pts[-1]
    right = [(x1 - (px - x0), py) for px, py in reversed(pts)]
    poly = [(x0, y_bottom)] + pts + [apex] + right + [(x1, y_bottom)]
    d.polygon([(px * S, py * S) for px, py in poly], fill=fill)


pointed_arch(ad, wx0, wx1, wy0 + 150, wy1, 255)
glass = np.asarray(arch, np.float32) / 255
# The night through the glass: deep blue, a moon, stars.
night = np.zeros((H, W, 3), np.float32)
tn = smooth((v - wy0 * S / H) / ((wy1 - wy0) * S / H))
night += col(10, 16, 44) * (1 - tn)[..., None] + col(30, 40, 90) * tn[..., None]
mx, my, mr = 380 * S, 230 * S, 36 * S
d = np.sqrt((xx - mx) ** 2 + (yy - my) ** 2)
night += col(170, 190, 255) * (np.exp(-((d / (mr * 3)) ** 2)) * 0.35)[..., None]
night = np.where((d < mr)[..., None], col(236, 236, 214) * (0.9 + 0.1 * grain)[..., None], night)
stars, sd = new()
for _ in range(90):
    x, y = rng.uniform(wx0, wx1), rng.uniform(wy0, wy1 - 60)
    r = rng.choice([0.7, 1.0, 1.4])
    sd.ellipse(R(x - r, y - r, x + r, y + r), fill=(240, 236, 210, rng.randint(120, 230)))
night = over(night, stars)
# Far hills and a distant tower under the moon.
hills = H * 0.5 + 26 * S * np.sin(u * 9 + 1.2) + 14 * S * np.sin(u * 23)
night = np.where((yy > hills)[..., None], col(14, 18, 38), night)
img = img * (1 - glass[..., None]) + night * glass[..., None]

# Leaded panes, a mullion and the stone frame.
lead, ld = new()
step = 34
for k in range(-30, 30):
    x = wx0 + k * step
    ld.line([P(x, wy0), P(x + (wy1 - wy0) * 0.7, wy1)], fill=(22, 18, 20, 230), width=max(1, int(2 * S)))
    ld.line([P(x, wy0), P(x - (wy1 - wy0) * 0.7, wy1)], fill=(22, 18, 20, 230), width=max(1, int(2 * S)))
lead_np = to_np(lead)
lead_np[..., 3] *= glass
img = img * (1 - lead_np[..., 3:4]) + lead_np[..., :3] * lead_np[..., 3:4]
frame, fd = new()
fd.rectangle(R(cx - 7, wy0 + 40, cx + 7, wy1), fill=(104, 86, 70, 255))
fd.line([P(cx + 5, wy0 + 40), P(cx + 5, wy1)], fill=(60, 46, 38, 255), width=max(1, int(3 * S)))
ring = Image.new("L", (W, H))
pointed_arch(ImageDraw.Draw(ring), wx0 - 22, wx1 + 22, wy0 + 150, wy1 + 16, 255)
ring_np = (np.asarray(ring, np.float32) / 255) * (1 - glass)
stone = col(132, 110, 90) * (0.85 + 0.25 * grain)[..., None]
img = img * (1 - ring_np[..., None]) + stone * ring_np[..., None]
img = over(img, frame)
# The sill.
sill, sl = new()
sl.rectangle(R(wx0 - 34, wy1 + 12, wx1 + 34, wy1 + 30), fill=(140, 116, 94, 255))
sl.rectangle(R(wx0 - 34, wy1 + 26, wx1 + 34, wy1 + 30), fill=(70, 54, 44, 255))
img = over(img, sill)
# Moonlight falling into the room.
beam = np.clip(1 - np.abs((xx - (cx * S + (yy - wy1 * S) * 0.5)) / (180 * S)), 0, 1)
beam *= smooth((yy - wy1 * S) / (40 * S)) * (1 - smooth((yy - DESK * S) / (60 * S)))
img += col(90, 110, 170) * (beam * 0.12)[..., None]

# --- Bookshelf on the right ------------------------------------------------------------------
shelf, sh = new()
bx0, bx1 = 1150, 1440
sh.rectangle(R(bx0, 40, bx1, DESK), fill=(46, 30, 20, 255))
spines = [(120, 36, 30), (44, 70, 48), (40, 52, 96), (110, 70, 36), (82, 30, 44), (60, 46, 32), (140, 100, 52)]
for y_board in [40, 190, 340, 490]:
    sh.rectangle(R(bx0, y_board + 136, bx1, y_board + 150), fill=(74, 50, 32, 255))
    sh.line([P(bx0, y_board + 136), P(bx1, y_board + 136)], fill=(118, 84, 54, 255), width=max(1, int(2 * S)))
    x = bx0 + 12
    while x < bx1 - 10:
        bw = rng.uniform(14, 30)
        bh = rng.uniform(88, 130)
        c = rng.choice(spines)
        lean = 0
        top = y_board + 136 - bh
        if rng.random() < 0.08:
            x += rng.uniform(6, 20)
            continue
        sh.rectangle(R(x, top, x + bw, y_board + 136), fill=c + (255,))
        sh.line([P(x + bw - 1, top), P(x + bw - 1, y_board + 136)], fill=(20, 12, 8, 200), width=max(1, int(2 * S)))
        for by in [top + 14, y_board + 136 - 18]:
            sh.rectangle(R(x + 1, by, x + bw - 2, by + 3), fill=GOLD_DARK + (230,))
        if rng.random() < 0.5:
            sh.rectangle(R(x + bw * 0.3, top + bh * 0.4, x + bw * 0.7, top + bh * 0.4 + 12), fill=GOLD + (180,))
        x += bw + 1 + lean
sh.rectangle(R(bx0 - 10, 30, bx0 + 4, DESK), fill=(70, 46, 30, 255))
img = over(img, shelf)

# --- Desk -------------------------------------------------------------------------------------
desk_grain = fbm(W, H, 120 * S, 4, 8)
streak = np.sin((xx / S) * 0.05 + desk_grain * 9) * 0.5 + 0.5
wood = col(78, 46, 26) * (0.7 + 0.25 * streak + 0.15 * desk_grain)[..., None]
desk_mask = (yy > DESK * S).astype(np.float32)
img = img * (1 - desk_mask[..., None]) + wood * desk_mask[..., None]
edge, ed = new()
ed.rectangle(R(0, DESK - 4, 1440, DESK + 4), fill=(120, 80, 46, 255))
ed.rectangle(R(0, DESK + 4, 1440, DESK + 8), fill=(40, 22, 12, 200))
img = over(img, edge)

# --- Open manuscript ------------------------------------------------------------------------
# Drawn flat first, then laid down on the desk in perspective.
BW, BH = int(520 * S), int(330 * S)
flat = Image.new("RGBA", (BW, BH))
bd = ImageDraw.Draw(flat)


def F(x, y):
    """A point on the flat book, in 520 by 330 units."""
    return (x * S, y * S)


spine = 260
bd.rounded_rectangle((0, 8 * S, BW - 1, BH - 1), radius=8 * S, fill=(92, 30, 22, 255))  # the cover
for side in (-1, 1):
    pts = []
    for i in range(31):
        t = i / 30
        x = spine + side * 246 * t
        pts.append((x, 22 - 14 * (1 - t) ** 2))
    bottom = [(spine + side * 246 * t, 318 - 6 * (1 - t) ** 2) for t in [i / 30 for i in range(30, -1, -1)]]
    bd.polygon([F(x, y) for x, y in pts + bottom], fill=PARCH + (255,))
# A few page edges under each side.
for k in range(1, 4):
    bd.line([F(14 - k * 2, 24 + k), F(14 - k * 2, 316 + k)], fill=(200, 180, 140, 255), width=max(1, int(S)))
    bd.line([F(506 + k * 2, 24 + k), F(506 + k * 2, 316 + k)], fill=(200, 180, 140, 255), width=max(1, int(S)))


def script_line(x0, x1, y, color, h=7.0):
    """A line of made-up script: short strokes with ascenders, no real words."""
    x = x0
    while x < x1:
        for _ in range(rng.randint(2, 7)):
            if x > x1:
                break
            tall = h * (1.8 if rng.random() < 0.15 else 1)
            bd.line([F(x, y), F(x + 1.4, y - tall)], fill=color + (235,), width=max(1, int(1.6 * S)))
            if rng.random() < 0.5:
                bd.arc(
                    (x * S, (y - h) * S, (x + 4.5) * S, y * S),
                    180,
                    360,
                    fill=color + (235,),
                    width=max(1, int(1.3 * S)),
                )
            x += rng.uniform(3.4, 5)
        x += rng.uniform(6, 9)


for side in (-1, 1):
    left = 34 if side < 0 else spine + 24
    right = spine - 24 if side < 0 else 486
    y, line_no = 56, 0
    while y < 300:
        start = left + (76 if side < 0 and line_no < 5 else 0)
        red = (side < 0 and line_no in (0, 10)) or (side > 0 and line_no == 5)
        script_line(start, right, y, RED if red else INK)
        y += 17
        line_no += 1

# The illuminated letter: gold frame, lapis field and a pale capital, with a vine below.
lx, ly, ls = 32, 38, 68
bd.rectangle((lx * S, ly * S, (lx + ls) * S, (ly + ls) * S), fill=GOLD + (255,))
bd.rectangle(((lx + 4) * S, (ly + 4) * S, (lx + ls - 4) * S, (ly + ls - 4) * S), fill=LAPIS + (255,))
for k in range(7):
    for j in range(7):
        if (k + j) % 2 == 0:
            bd.ellipse(
                ((lx + 9 + k * 8.2) * S, (ly + 9 + j * 8.2) * S, (lx + 11 + k * 8.2) * S, (ly + 11 + j * 8.2) * S),
                fill=(90, 120, 210, 200),
            )
c0, c1 = lx + ls / 2, ly + ls / 2
box = ((c0 - 21) * S, (c1 - 22) * S, (c0 + 21) * S, (c1 + 22) * S)
bd.arc(box, 40, 320, fill=(250, 236, 200, 255), width=max(2, int(8 * S)))
bd.arc(box, 40, 320, fill=RED + (255,), width=max(1, int(1.6 * S)))
bd.line([F(c0 + 16, c1 - 3), F(c0 + 3, c1 - 3)], fill=(250, 236, 200, 255), width=max(2, int(5 * S)))
for k in range(16):
    y = ly + ls + 6 + k * 12
    if y > 300:
        break
    vx = lx + 8
    bd.arc(
        ((vx - 8) * S, y * S, (vx + 8) * S, (y + 13) * S),
        270 if k % 2 else 90,
        90 if k % 2 else 270,
        fill=(70, 110, 60, 255),
        width=max(1, int(2 * S)),
    )
    off = 9 if k % 2 else -9
    bd.ellipse(
        ((vx + off - 3) * S, (y + 3) * S, (vx + off + 3) * S, (y + 9) * S), fill=(RED if k % 3 == 0 else GOLD) + (255,)
    )

# Shade toward the gutter.
fa = np.asarray(flat, np.float32) / 255
fx_ = np.arange(BW)[None, :] / S
gut = np.exp(-(((fx_ - spine) / 34) ** 2)) * 0.45
fa[..., :3] *= (1 - gut)[..., None]
flat = Image.fromarray((np.clip(fa, 0, 1) * 255).astype(np.uint8), "RGBA")

# Where the book's corners land on the desk: the far edge narrower than the near one.
quad = [P(520, 648), P(900, 648), P(960, 800), P(460, 800)]


def perspective_coeffs(dst, src):
    """Coefficients for PIL's perspective transform, mapping dst points back to src points."""
    m = []
    for (x, y), (X, Y) in zip(dst, src):
        m.append([x, y, 1, 0, 0, 0, -X * x, -X * y])
        m.append([0, 0, 0, x, y, 1, -Y * x, -Y * y])
    a = np.array(m, dtype=np.float64)
    b = np.array([c for pt in src for c in pt], dtype=np.float64)
    return np.linalg.solve(a, b).tolist()


coeffs = perspective_coeffs(quad, [(0, 0), (BW, 0), (BW, BH), (0, BH)])
laid = flat.transform((W, H), Image.Transform.PERSPECTIVE, coeffs, Image.Resampling.BICUBIC)
shadow = Image.new("RGBA", (W, H))
ImageDraw.Draw(shadow).polygon([(x + 10 * S, y + 8 * S) for x, y in quad], fill=(10, 5, 2, 150))
img = over(img, shadow.filter(ImageFilter.GaussianBlur(8 * S)))
img = over(img, laid)

# --- Inkwell and quill ---------------------------------------------------------------------------
iw, iwd = new()
ix, iy = 330, 690
iwd.ellipse(R(ix - 34, iy + 26, ix + 34, iy + 44), fill=(16, 10, 8, 140))
iwd.rounded_rectangle(R(ix - 26, iy - 18, ix + 26, iy + 36), radius=12 * S, fill=(30, 34, 40, 255))
iwd.rectangle(R(ix - 12, iy - 30, ix + 12, iy - 14), fill=(26, 30, 36, 255))
iwd.ellipse(R(ix - 14, iy - 36, ix + 14, iy - 26), fill=(12, 10, 10, 255))
iwd.line([P(ix - 18, iy - 10), P(ix - 18, iy + 28)], fill=(120, 130, 150, 160), width=max(1, int(3 * S)))
# The quill: a long cream feather leaning out of the well, its vane drawn as one shape.
qx0, qy0, qx1, qy1 = ix - 2, iy - 32, ix + 120, iy - 270
dx, dy = qx1 - qx0, qy1 - qy0
ln = math.hypot(dx, dy)
nx, ny = -dy / ln, dx / ln
left, right = [], []
for k in range(41):
    t = k / 40
    px, py = qx0 + dx * t, qy0 + dy * t
    wv = 0 if t < 0.22 else 22 * math.sin(math.pi * min(1, (t - 0.22) / 0.8)) ** 0.7
    left.append(P(px + nx * wv * 0.8, py + ny * wv * 0.8))
    right.append(P(px - nx * wv * 1.1, py - ny * wv * 1.1))
iwd.polygon(left + right[::-1], fill=(232, 222, 200, 235))
for k in range(8, 40, 2):
    t = k / 40
    px, py = qx0 + dx * t, qy0 + dy * t
    iwd.line([P(px, py), right[k]], fill=(190, 176, 150, 200), width=max(1, int(1 * S)))
iwd.line([P(qx0, qy0), P(qx1, qy1)], fill=(250, 244, 230, 255), width=max(1, int(2 * S)))
img = over(img, iw)

# --- A stack of closed books ----------------------------------------------------------------------
stack, std = new()
for k, (c, w_, h_) in enumerate([((70, 40, 28), 230, 30), ((46, 60, 92), 210, 26), ((110, 36, 30), 190, 24)]):
    y_ = 790 - k * 28
    x_ = 1150 + k * 12 - w_ / 2 + 110
    std.rounded_rectangle(R(x_, y_ - h_, x_ + w_, y_), radius=4 * S, fill=c + (255,))
    std.rectangle(R(x_ + w_ - 14, y_ - h_ + 4, x_ + w_ - 4, y_ - 4), fill=(230, 214, 176, 255))  # page block
    for gx in (x_ + 24, x_ + 34):
        std.line([P(gx, y_ - h_ + 2), P(gx, y_ - 2)], fill=GOLD_DARK + (255,), width=max(1, int(2 * S)))
std.ellipse(R(1130, 780, 1400, 806), fill=(10, 5, 2, 90))
img = over(img, stack)

# --- Candle ------------------------------------------------------------------------------------------
cd_l, cdd = new()
fx, fy = CANDLE
cdd.ellipse(R(fx - 54, fy + 196, fx + 54, fy + 214), fill=(14, 8, 4, 150))
cdd.ellipse(R(fx - 48, fy + 176, fx + 48, fy + 204), fill=(176, 128, 56, 255))  # brass dish
cdd.ellipse(R(fx - 48, fy + 172, fx + 48, fy + 196), fill=(214, 166, 82, 255))
cdd.rectangle(R(fx - 20, fy + 30, fx + 20, fy + 186), fill=(176, 148, 104, 255))  # wax
cdd.ellipse(R(fx - 20, fy + 22, fx + 20, fy + 38), fill=(196, 166, 118, 255))
cdd.polygon([P(fx - 20, fy + 34), P(fx - 26, fy + 70), P(fx - 19, fy + 60)], fill=(186, 156, 110, 255))  # a drip
cdd.line([P(fx, fy + 28), P(fx, fy + 14)], fill=(30, 20, 14, 255), width=max(1, int(2 * S)))
img = over(img, cd_l)
# Shade the wax on its right.
wax = (np.abs(xx - fx * S) < 20 * S) & (yy > (fy + 30) * S) & (yy < (fy + 186) * S)
img = np.where(wax[..., None], img * (1 - 0.35 * smooth((xx - fx * S) / (20 * S)))[..., None], img)

# The flame, then its light over the whole room.
fl, fld = new()
fld.polygon(
    [P(fx, fy - 30), P(fx + 9, fy - 6), P(fx + 7, fy + 8), P(fx, fy + 14), P(fx - 7, fy + 8), P(fx - 9, fy - 6)],
    fill=(255, 196, 90, 255),
)
fld.polygon([P(fx, fy - 16), P(fx + 4, fy), P(fx, fy + 10), P(fx - 4, fy)], fill=(255, 246, 210, 255))
img = over(img, fl)
dist = np.sqrt((xx - fx * S) ** 2 + ((yy - fy * S) * 1.1) ** 2) / S
light = 1 / (1 + (dist / 260) ** 2)
img = img * (0.32 + 0.95 * light)[..., None] + col(255, 150, 60) * (light**3 * 0.25)[..., None]
img += col(255, 190, 110) * (np.exp(-((dist / 40) ** 2)) * 0.6)[..., None]
img += col(255, 140, 60) * (np.exp(-((dist / 120) ** 2)) * 0.18)[..., None]

# --- Finish --------------------------------------------------------------------------------------
vig = 1 - 0.55 * smooth((np.sqrt((u - 0.55) ** 2 * 1.1 + (v - 0.55) ** 2) - 0.3) / 0.55)
img *= vig[..., None]
img *= (1 - 0.4 * (1 - smooth(v / 0.07)))[..., None]
img *= (1 - 0.3 * smooth((v - 0.9) / 0.1))[..., None]
img += np.random.default_rng(3).normal(0, 0.01, (H, W, 1)).astype(np.float32)
img = np.clip(img, 0, 1)
Image.fromarray((img * 255).astype(np.uint8)).filter(ImageFilter.SMOOTH).save(
    OUT, quality=90, optimize=True, progressive=True
)
print("wrote", OUT, W, H)
