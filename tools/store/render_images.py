#!/usr/bin/env python3
"""Render the full store image set from real captures in store/captures.

Apple iPhone 1320x2868 x10/locale, iPad 2064x2752 x10/locale,
header 3840x1646 + search 3840x2560 per locale, Play 1080x1920 x8/locale
(+09/10 prepared), feature 1024x500/locale. Headlines centered, Almarai
for Arabic, no price/free/discount wording, Latin digits only.
"""
import os
from PIL import Image, ImageDraw, ImageFont, ImageFilter

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..")
CAP = os.path.join(ROOT, "store", "captures")
OUT = os.path.join(ROOT, "store", "screenshots")
TEAL = (7, 74, 66)
TEAL2 = (13, 110, 96)
CREAM = (250, 242, 226)
CORAL = (232, 99, 74)

SCREENS = [
    ("home", "Find the food that sets your gut off", "اعرف أي طعام يتعب قولونك"),
    ("wizard", "One question per page, a minute a day", "سؤال واحد في كل صفحة، دقيقة في اليوم"),
    ("patterns", "Your last 14 days, and the foods on harder days", "آخر 14 يوماً، وأي طعام تكرر في أيامك الصعبة"),
    ("trends", "Two weeks at a glance", "أسبوعان أمامك في نظرة واحدة"),
    ("foods", "89 foods with portions, in simple words", "89 صنفاً مع الكميات، بكلمات بسيطة"),
    ("program", "Two weeks first, then one food at a time", "سجّل أسبوعين أولاً، ثم جرّب طعاماً واحداً كل مرة"),
    ("guide", "Simple answers, no long forbidden list", "إجابات بسيطة، بلا قائمة ممنوعات طويلة"),
    ("report", "A two-week summary for your appointment", "ملخص أسبوعين تأخذه معك إلى موعدك"),
    ("log", "Your days, logged in one place", "أيامك مسجلة في مكان واحد"),
    ("section", "Read what the guidance actually says", "اقرأ ما تقوله الإرشادات فعلاً"),
]

def font(size, arabic):
    name = "Almarai-ExtraBold.ttf" if arabic else "Noto" + "Sans-Bold.ttf"  # repo asset font
    folder = "almarai" if arabic else "noto"
    return ImageFont.truetype(os.path.join(ROOT, "assets/fonts", folder, name), size)

def gradient(w, h):
    img = Image.new("RGB", (w, h), TEAL)
    d = ImageDraw.Draw(img)
    for y in range(h):
        t = y / max(h - 1, 1)
        d.line([(0, y), (w, y)], fill=tuple(int(TEAL[i] + (TEAL2[i] - TEAL[i]) * t) for i in range(3)))
    # soft circles
    ov = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    od = ImageDraw.Draw(ov)
    od.ellipse([-w*0.25, -h*0.08, w*0.35, h*0.18], fill=(255, 255, 255, 26))
    od.ellipse([w*0.72, h*0.55, w*1.25, h*0.85], fill=(232, 99, 74, 40))
    return Image.alpha_composite(img.convert("RGBA"), ov.filter(ImageFilter.GaussianBlur(60))).convert("RGB")

def wrap(draw, text, fnt, max_w, arabic):
    words, lines, cur = text.split(), [], ""
    for word in words:
        trial = (cur + " " + word).strip()
        if draw.textlength(trial, font=fnt, direction="rtl" if arabic else "ltr") <= max_w or not cur:
            cur = trial
        else:
            lines.append(cur); cur = word
    if cur: lines.append(cur)
    return lines

def headline(img, text, arabic, top, size):
    d = ImageDraw.Draw(img)
    fnt = font(size, arabic)
    while size > 30:
        lines = wrap(d, text, fnt, img.width * 0.86, arabic)
        if len(lines) <= 3: break
        size -= 6; fnt = font(size, arabic)
    y = top
    for line in lines:
        d.text((img.width / 2, y), line, font=fnt, fill=(255, 255, 255),
               anchor="ma", direction="rtl" if arabic else "ltr",
               language="ar" if arabic else "en")
        y += int(size * 1.32)
    return y

def framed(canvas, capture, box, radius=64, border=14):
    x, y, w, h = box
    shot = Image.open(capture).convert("RGB")
    scale = max(w / shot.width, h / shot.height)
    shot = shot.resize((int(shot.width * scale), int(shot.height * scale)), Image.LANCZOS)
    shot = shot.crop((0, 0, w, h))
    mask = Image.new("L", (w, h), 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, w, h], radius=radius, fill=255)
    frame = Image.new("RGB", (w + border * 2, h + border * 2), (18, 24, 22))
    fmask = Image.new("L", frame.size, 0)
    ImageDraw.Draw(fmask).rounded_rectangle([0, 0, frame.width, frame.height], radius=radius + border, fill=255)
    canvas.paste(frame, (x - border, y - border), fmask)
    canvas.paste(shot, (x, y), mask)

def save(img, path):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    img.save(path, optimize=True)
    print(path.replace(ROOT + "/", ""), img.size)

def phone_shot(capture, text, arabic, size, width_frac=0.80):
    w, h = size
    img = gradient(w, h)
    end = headline(img, text, arabic, int(h * 0.045), int(w * 0.082))
    pw = int(w * width_frac); ph = h - end - int(h * 0.035)
    framed(img, capture, ((w - pw) // 2, end + int(h * 0.025), pw, ph),
           radius=int(w * 0.055), border=max(8, int(w * 0.012)))
    return img

def main():
    for lang, arabic in (("en", False), ("ar", True)):
        suf = "_ar" if arabic else ""
        for i, (name, en, ar) in enumerate(SCREENS, 1):
            text = ar if arabic else en
            save(phone_shot(f"{CAP}/{name}{suf}.png", text, arabic, (1320, 2868)),
                 f"{OUT}/app-store/{lang}/{i:02d}.png")
            save(phone_shot(f"{CAP}/{name}{suf}.png", text, arabic, (2064, 2752)),
                 f"{OUT}/ipad/{lang}/{i:02d}.png")
            # Play frames come from the capture shot on a Play surface, not from
            # the Apple one. The wizard page pins its Next button in a fixed row
            # outside the scroll view, and the Apple capture cover-fitted into a
            # 9:16 card cropped that row off: frame 02 shipped with the button
            # missing and 30% of the card blank cream under the slider labels,
            # while the App Store frame of the same screen had it. The harness
            # already writes <screen>_play.png at 1080x1920 for every screen, so
            # the Play set is cut from that instead.
            play_cap = f"{CAP}/{name}{suf}_play.png"
            if not os.path.exists(play_cap):
                play_cap = f"{CAP}/{name}{suf}.png"
            save(phone_shot(play_cap, text, arabic, (1080, 1920)),
                 f"{OUT}/google-play/{lang}/{i:02d}.png")
        # header 3840x1646: headline left/right + two phones
        img = gradient(3840, 1646)
        title = "سجل القولون العصبي والطعام" if arabic else "IBS Food & Symptom Diary"
        sub = "اعرف أي طعام يتعب قولونك" if arabic else "Find the food that sets your gut off"
        d = ImageDraw.Draw(img)
        tx = 3840 * 0.74 if arabic else 3840 * 0.26
        y = 380
        for line in wrap(d, title, font(170, arabic), 1750, arabic):
            d.text((tx, y), line, font=font(170, arabic), fill=(255,255,255), anchor="ma",
                   direction="rtl" if arabic else "ltr", language="ar" if arabic else "en")
            y += 225
        for line in wrap(d, sub, font(115, arabic), 1750, arabic):
            d.text((tx, y + 30), line, font=font(115, arabic), fill=CREAM, anchor="ma",
                   direction="rtl" if arabic else "ltr", language="ar" if arabic else "en")
            y += 155
        for j, name in enumerate(("home", "patterns")):
            x = int(3840 * (0.60 + j * 0.17)) if not arabic else int(3840 * (0.06 + j * 0.17))
            framed(img, f"{CAP}/{name}{suf}.png", (x, 300, 560, 1216), radius=56, border=12)
        save(img, f"{OUT}/header/{lang}/header.png")
        # search 3840x2560
        img = gradient(3840, 2560)
        headline(img, sub, arabic, 220, 230)
        for j, name in enumerate(("home", "patterns", "foods")):
            framed(img, f"{CAP}/{name}{suf}.png", (int(3840*(0.10+j*0.30)), 820, 760, 1650), radius=64, border=14)
        save(img, f"{OUT}/search-ads/{lang}/search.png")
        # feature 1024x500
        img = gradient(1024, 500)
        d = ImageDraw.Draw(img)
        tx = 1024 * 0.36 if arabic else 1024 * 0.62
        lines = wrap(d, sub, font(52, arabic), 560, arabic)
        y = 150
        for line in lines:
            d.text((tx, y), line, font=font(52, arabic), fill=(255,255,255), anchor="ma",
                   direction="rtl" if arabic else "ltr", language="ar" if arabic else "en")
            y += 72
        icon = Image.open(os.path.join(ROOT, "store/icon-512.png")).convert("RGB").resize((220, 220), Image.LANCZOS)
        mask = Image.new("L", (220, 220), 0)
        ImageDraw.Draw(mask).rounded_rectangle([0,0,220,220], radius=48, fill=255)
        img.paste(icon, (1024-270 if arabic else 50, 140), mask)
        save(img, f"{OUT}/graphics/{lang}/feature.png")

if __name__ == "__main__":
    main()
