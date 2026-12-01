"""Build the macOS icon from the shared brand artwork. Requires Pillow."""

from pathlib import Path
import sys

from PIL import Image


def main(output: Path) -> None:
    artwork = Path(__file__).with_name("brand-icon.png")
    with Image.open(artwork) as source:
        icon = source.convert("RGBA")
    icon.save(output / "icon.png")
    icon.save(
        output / "icon.icns",
        sizes=[(16, 16), (32, 32), (64, 64), (128, 128), (256, 256), (512, 512), (1024, 1024)],
    )


if __name__ == "__main__":
    main(Path(sys.argv[1]) if len(sys.argv) > 1 else Path.cwd())
