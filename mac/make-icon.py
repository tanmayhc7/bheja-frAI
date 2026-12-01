# Makes icon.icns (and icon.png) for the Mac app. Needs Pillow.
import sys
from PIL import Image, ImageDraw, ImageFont
out = sys.argv[1] if len(sys.argv) > 1 else '.'
S = 1024
img = Image.new('RGBA', (S, S), (0, 0, 0, 0))
d = ImageDraw.Draw(img)
pad = 70
d.rounded_rectangle([pad, pad, S - pad, S - pad], radius=210, fill=(11, 122, 138, 255))
# soft inner panel
d.rounded_rectangle([pad + 46, pad + 46, S - pad - 46, S - pad - 46], radius=170, outline=(201, 232, 230, 255), width=14)
font = None
for f in ['/usr/share/fonts/truetype/dejavu/DejaVuSerif-Bold.ttf', '/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf']:
    try:
        font = ImageFont.truetype(f, 430); break
    except Exception:
        pass
if font is None:
    font = ImageFont.load_default()
txt = 'AI'
bb = d.textbbox((0, 0), txt, font=font)
w, h = bb[2] - bb[0], bb[3] - bb[1]
d.text(((S - w) / 2 - bb[0], (S - h) / 2 - bb[1] - 20), txt, font=font, fill=(255, 255, 255, 255))
img.save(out + '/icon.png')
img.save(out + '/icon.icns', sizes=[(16, 16), (32, 32), (64, 64), (128, 128), (256, 256), (512, 512), (1024, 1024)])
print('icon ok')
