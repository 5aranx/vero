#!/usr/bin/env python3
# Build launcher SVGs. --clock and --settings build only the named icon.
import importlib.util
import os
import sys

sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))


def load(name, file):
    spec = importlib.util.spec_from_file_location(name, os.path.join(HERE, file))
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def brand_icon(name):
    tile = (
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 256 256" width="256" height="256">'
        '<defs>'
        '<radialGradient id="glow" cx="128" cy="136" r="120" gradientUnits="userSpaceOnUse">'
        '<stop offset="0" stop-color="#2DD4E6" stop-opacity=".22"/>'
        '<stop offset="1" stop-color="#2DD4E6" stop-opacity="0"/>'
        '</radialGradient>'
        '<linearGradient id="v" x1="0" y1="56" x2="0" y2="200" gradientUnits="userSpaceOnUse">'
        '<stop offset="0" stop-color="#7EF0FA"/>'
        '<stop offset="1" stop-color="#14B8CC"/>'
        '</linearGradient>'
        '</defs>'
        '<rect width="256" height="256" rx="64" fill="#11141B"/>'
        '<rect width="256" height="256" rx="64" fill="url(#glow)"/>'
    )
    if name == "clock":
        glyph = (
            '<circle cx="128" cy="128" r="70" fill="none" stroke="url(#v)" stroke-width="20"/>'
            '<path d="M128,86 L128,128 L158,146" fill="none" stroke="url(#v)" stroke-width="18" stroke-linecap="round" stroke-linejoin="round"/>'
        )
    else:
        glyph = (
            '<mask id="h">'
            '<rect width="256" height="256" fill="#fff"/>'
            '<circle cx="128" cy="128" r="26" fill="#000"/>'
            '</mask>'
            '<path d="M186.8,116.1 L205.3,117.9 L205.3,138.1 L186.8,139.9 L178.0,161.2 L189.8,175.5 L175.5,189.8 L161.2,178.0 L139.9,186.8 L138.1,205.3 L117.9,205.3 L116.1,186.8 L94.8,178.0 L80.5,189.8 L66.2,175.5 L78.0,161.2 L69.2,139.9 L50.7,138.1 L50.7,117.9 L69.2,116.1 L78.0,94.8 L66.2,80.5 L80.5,66.2 L94.8,78.0 L116.1,69.2 L117.9,50.7 L138.1,50.7 L139.9,69.2 L161.2,78.0 L175.5,66.2 L189.8,80.5 L178.0,94.8 Z" fill="url(#v)" stroke="url(#v)" stroke-width="12" stroke-linejoin="round" mask="url(#h)"/>'
        )
    return tile + glyph + "</svg>\n"


def main():
    for name, folder in (("clock", "veroclock"), ("settings", "veroprefs")):
        if "--" + name in sys.argv or not any(arg in sys.argv for arg in ("--out", "--clock", "--settings")):
            dest = os.path.join(ROOT, folder, name + ".svg")
            if "--out" in sys.argv:
                dest = sys.argv[sys.argv.index("--out") + 1]
            with open(dest, "w") as f:
                f.write(brand_icon(name))
            print(dest)
    if "--clock" in sys.argv or "--settings" in sys.argv:
        return

    tonal = load("tonal", "tonal.py")
    sheet = load("build_sheet", "build-sheet.py")

    def hexof(key):
        fam, tone = key.rsplit("-", 1)
        return sheet.PALETTES[fam][sheet.TONES.index(int(tone))]

    icons = [("lumen", os.path.join(ROOT, "verolumen", "lumen.svg"), tonal.folder(emblem="explore")),
             ("lens", os.path.join(ROOT, "verolens", "lens.svg"), tonal.photo_print(emblem="search"))]
    if "--out" in sys.argv:
        pick = icons[1] if "--lens" in sys.argv else icons[0]
        icons = [(pick[0], sys.argv[sys.argv.index("--out") + 1], pick[2])]
    for prefix, out, parts in icons:
        defs, body = tonal.render(parts, hexof, prefix)
        svg = ('<svg xmlns="http://www.w3.org/2000/svg" width="256" height="256" viewBox="0 0 48 48">'
               "<defs>%s</defs>%s</svg>\n") % ("".join(defs), "".join(p for _, p in body))
        os.makedirs(os.path.dirname(out), exist_ok=True)
        with open(out, "w") as f:
            f.write(svg)
        print(out)


if __name__ == "__main__":
    main()
