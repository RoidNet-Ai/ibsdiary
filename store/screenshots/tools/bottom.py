from PIL import Image


def analyse(p):
    im = Image.open(p).convert("RGB")
    w, h = im.size
    px = im.load()
    ys = []
    for y in range(0, h, 2):
        cols = [px[x, y] for x in range(80, w - 80, 16)]
        if sum(1 for c in cols if c[0] > 200 and c[1] > 200 and c[2] > 200) > len(cols) * 0.75:
            ys.append(y)
    top, bot = min(ys), max(ys)
    dark = []
    for y in range(top, bot + 1):
        cols = [px[x, y] for x in range(100, w - 100, 6)]
        dark.append(any(c[0] < 140 and c[1] < 140 and c[2] < 140 for c in cols))
    runs = []
    cur = None
    for i, d in enumerate(dark):
        y = top + i
        if not d:
            if cur and y - cur[1] <= 1:
                cur = (cur[0], y)
            else:
                if cur:
                    runs.append(cur)
                cur = (y, y)
        else:
            if cur:
                runs.append(cur)
                cur = None
    if cur:
        runs.append(cur)
    bands = [(a, b) for a, b in runs if b - a >= 10 and a > bot - 800]
    return top, bot, bands[-4:]


if __name__ == "__main__":
    import sys
    for f in sys.argv[1:]:
        print(f, analyse(f))
