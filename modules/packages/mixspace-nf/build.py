#!/usr/bin/env python3
"""Monta a familia "Mixspace NF" a partir das Monaspace NF (SIL OFL 1.1).

Regular     <- Monaspace Neon NF    Regular
Italic      <- Monaspace Xenon NF   Italic
Bold        <- Monaspace Krypton NF Bold
Bold Italic <- Monaspace Xenon NF   Bold Italic

As features ss01-ss08 sao embutidas no feature `calt`, para ficarem sempre ativas.
Uso: build.py <dir com "Monaspace <Familia>/Monaspace<Familia>NF-<Estilo>.otf"> <dir de saida>
"""
import sys
from pathlib import Path
from fontTools.ttLib import TTFont

FAMILY = "Mixspace NF"  # nao pode conter Monaspace/Neon/Xenon/Krypton (Reserved Font Name da OFL)
PS_FAMILY = "MixspaceNF"
SS = [f"ss{n:02d}" for n in range(1, 9)]
FACES = [  # (estilo, fonte-fonte, subfamily, weight, italic, bold)
    ("Regular", ("Neon", "Regular"), "Regular", 400, False, False),
    ("Italic", ("Xenon", "Italic"), "Italic", 400, True, False),
    ("Bold", ("Krypton", "Bold"), "Bold", 700, False, True),
    ("BoldItalic", ("Xenon", "BoldItalic"), "Bold Italic", 700, True, True),
]


def bake_features(font):
    recs = font["GSUB"].table.FeatureList.FeatureRecord
    extra = set()
    for fr in recs:
        if fr.FeatureTag in SS:
            extra.update(fr.Feature.LookupListIndex)
    calts = [fr for fr in recs if fr.FeatureTag == "calt"]
    assert calts, "sem calt"
    for fr in calts:
        fr.Feature.LookupListIndex = sorted(set(fr.Feature.LookupListIndex) | extra)
        fr.Feature.LookupCount = len(fr.Feature.LookupListIndex)
    return len(extra)


def rename(font, sub, style):
    full = f"{FAMILY} {sub}"
    ps = f"{PS_FAMILY}-{style}"
    name = font["name"]
    keep = {n.nameID: str(n) for n in name.names if n.platformID == 3 and n.nameID in (0, 13, 14)}
    name.names = []

    def put(i, s):
        name.setName(s, i, 3, 1, 0x409)
        name.setName(s, i, 1, 0, 0)

    for i, s in keep.items():
        put(i, s)
    put(1, FAMILY)
    put(2, sub)
    put(3, f"1.400;mix;{ps}")
    put(4, full)
    put(5, "Version 1.400; mix of Monaspace NF faces (OFL-1.1)")
    put(6, ps)
    if "CFF " in font:
        cff = font["CFF "].cff
        cff.fontNames = [ps]
        top = cff.topDictIndex[0]
        top.FullName, top.FamilyName = full, FAMILY


def main(src, out):
    src, out = Path(src), Path(out)
    out.mkdir(parents=True, exist_ok=True)
    for style, (fam, sty), sub, wc, ital, bold in FACES:
        p = src / f"Monaspace {fam}" / f"Monaspace{fam}NF-{sty}.otf"
        f = TTFont(p)
        n = bake_features(f)
        rename(f, sub, style)
        os2 = f["OS/2"]
        os2.usWeightClass = wc
        sel = os2.fsSelection & ~0b1100001  # limpa italic(0) bold(5) regular(6)
        sel |= (1 if ital else 0) | (0x20 if bold else 0) | (0x40 if not (ital or bold) else 0)
        os2.fsSelection = sel
        f["head"].macStyle = (1 if bold else 0) | (2 if ital else 0)
        dst = out / f"{PS_FAMILY}-{style}.otf"
        f.save(dst)
        print(f"{dst.name}: {p.name} + {n} lookups ss01-ss08 -> calt")


if __name__ == "__main__":
    main(*sys.argv[1:3])
