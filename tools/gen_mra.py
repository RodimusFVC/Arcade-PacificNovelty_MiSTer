#!/usr/bin/env python3
"""Generate MRAs for the PacificNovelty core straight from MAME source. Engine: RodimusCoresMaster_MiSTer/tools/mra_lib.py
(its docstring has the release layout, the ioctl index map and the game-ID block).

Usage:
    gen_mra.py <releases_dir> [set ...]      (no sets: every supported set)
    gen_mra.py --check                       every GAME() in DRIVERS accounted for, every ROM_START parsed
"""
import re
import sys
sys.path.insert(0, "/Work/Projects/RodimusCoresMaster_MiSTer/tools")
import mra_lib

THIEF, MRFLEA = 1, 2                # board variant byte
# tape decks: one stereo WAV (talk = left, crash = right) in games/<setname>/, mounted after the ROM load into slot S0;
# built from MAME's sample pair with RodimusCoresMaster tools/wav_stereo_merge.py --tape
TAPE = {"sharkatt": "sharkatt.wav", "thief": "thief.wav", "natodef": "natodef.wav", "natodefa": "natodef.wav"}
F2_COPRO, F2_NATO_CPU = 0x01, 0x02  # game-ID byte 3: coprocessor board fitted; NATO CPU board rev 3 (6 MHz Z80B, AY clock = VAC)


class Core(mra_lib.Core):
    RBF = "PacificNovelty"
    DRIVERS = ["thief.cpp", "mrflea.cpp"]
    MACRO_HEADERS = []
    CLK_HZ, FRAME_HZ = 60_000_000, 5_000_000 / (320 * 272)     # rtl/pll outclk_0; thief / natodef (sharkatt: 268 lines)
    ART_NATIVE = (256, 256)         # the board's displayed raster, unrotated
    REGIONS = {                     # the dispatcher's Shared ROM blocks layout
        "maincpu":    (0x00000, 0xC000),
        "subcpu":     (0x0C000, 0x4000),
        "copro":      (0x0C000, 0x0400),
        "sprites":    (0x10000, 0x10000),
        "blitter_hi": (0x10000, 0x3000),    # even addresses
        "blitter_lo": (0x14000, 0x3000),    # odd addresses
        "chars":      (0x20000, 0x10000),
    }
    SUPPORTED = {("sharkatt", "empty_init"): THIEF, ("thief", "empty_init"): THIEF, ("natodef", "empty_init"): THIEF,
                 ("mrflea", "empty_init"): MRFLEA}
    PORTS = [("DSW1",), ("DSW2",), ("P1", "IN0"), ("P2", "IN1"), ("UNKNOWN",), ("-",)]
    CATEGORY_BY_PARENT = {"sharkatt": "Shooter", "thief": "Maze", "natodef": "Maze", "mrflea": "Platform"}
    BUTTONS_BY_MACHINE = {"sharkatt": {1: "Munch", 2: "Thrust"}, "mrflea": {1: "Jump"}}
    HISCORE_INIT_FRAME = {"sharkatt": 27, "thief": 58, "natodef": 66, "mrflea": 260}   # tools/hs_measure.py 2026-12-22
    FOUR_PLAYERS = True             # the top level feeds players 3 / 4 (joystick_2 / joystick_3, 7-bit control ids)
    PORT_SLOTS = 6                  # input port slots in the game-ID block: 8 with top level NP = 8 (README)

    def art_zip(self, g):
        """Shark Attack shows all 256 lines (picture 40 lines down); MAME's view crops to 192: no artwork MRA until placed."""
        return None if g["name"] == "sharkatt" else super().art_zip(g)

    def mra(self, g, games, with_art=False):
        text = super().mra(g, games, with_art)
        if g["name"] in TAPE:
            line = f'    <file type="s" index="0" path="{TAPE[g["name"]]}" delay="1"/>\n'
            text, n = re.subn(r"\n(    <remark>)", lambda m: "\n" + line + m.group(1), text, count=1)
            assert n == 1, g["name"]
        return text

    def flags2(self, g):
        return {"thief": F2_COPRO, "natodef": F2_COPRO | F2_NATO_CPU}.get(g["machine"], 0)

    def load_source(self, files=None):
        """thief.cpp writes DIP values as 0x80|0x10: fold them, the engine reads one literal."""
        return re.sub(r"(PORT_DIPSETTING\(\s*)(0x[0-9a-fA-F]+(?:\s*\|\s*0x[0-9a-fA-F]+)+)",
                      lambda m: m.group(1) + hex(sum_or(m.group(2))), super().load_source(files))

    def port_fixup(self, g, ports):
        """NATO Defense bonus switches (manual p.3): 1-2 = points, 4 = bonus tanks on; MAME's one 0x0b field has a hole."""
        if g["machine"] == "natodef":
            fs = ports["DSW2"]
            i = next(i for i, f in enumerate(fs) if f["mask"] == 0x0B)
            fs[i:i + 1] = [
                dict(mask=0x03, kind="dip", default=0, name="Bonus Tank Points",
                     settings=[(0, "10K"), (1, "20K"), (2, "30K"), (3, "40K")]),
                dict(mask=0x08, kind="dip", default=0, name="Bonus Tank", settings=[(0, "Off"), (8, "On")])]
        return ports


def sum_or(expr):
    v = 0
    for x in expr.split("|"):
        v |= int(x, 16)
    return v


if __name__ == "__main__":
    Core().main(sys.argv)
