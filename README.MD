<p align="center">
  <img src="Useful Information/SharkAttack.png" width="260">
  <img src="Useful Information/Thief.png" width="260">
  <img src="Useful Information/NATODefense.png" width="260">
  <img src="Useful Information/MrFLea.png" width="260">
</p>

<h1 align="center">Pacific Novelty FPGA Core</h1>

<p align="center">
  Arcade hardware implementation for MiSTer FPGA
</p>

---

## Overview

FPGA implementation of **Thief (1981)** and the other Pacific Novelty arcade games: Shark Attack, NATO Defense and The
Amazing Adventures of Mr. F. Lea. One core runs them all; the .mra you launch selects the game and its board. Shark
Attack, Thief and NATO Defense are built from the original schematics, including the cassette deck that played the
voices and crashes in the cabinet.

This core targets MiSTer FPGA and aims for accurate gameplay behavior, video timing, and sound reproduction.

---

## Core Information

| Field        | Value |
|--------------|--------|
| Core Name    | PacificNovelty |
| Developer    | Pacific Novelty |
| Players      | 1–2 alternating |

## Games

4 games, plus 1 other version in `_alternatives`:

| Game | Year | Genre | MAME set | Other versions (`_alternatives`) |
|------|------|-------|----------|----------------------------------|
| NATO Defense | 1982 | Maze | `natodef` | NATO Defense (Alternate Mazes) |
| Shark Attack | 1980 | Shooter | `sharkatt` | – |
| The Amazing Adventures Of Mr. F. Lea | 1982 | Platform | `mrflea` | – |
| Thief | 1981 | Maze | `thief` | – |

---

## Controls

Default MiSTer gamepad mapping:

| Games | D-Pad / Joystick | A | B | Select | Start | Right Shoulder | Left Shoulder |
|-------|------------------|---|---|--------|-------|----------------|---------------|
| NATO Defense | Move (4-way) | Fire | – | Insert Coin | 1 Player Start | 2 Player Start | Pause |
| Shark Attack | Move (8-way) | Munch | Thrust | Insert Coin | 1 Player Start | 2 Player Start | Pause |
| The Amazing Adventures Of Mr. F. Lea | Move (4-way) | Jump | – | Insert Coin | 1 Player Start | 2 Player Start | Pause |
| Thief | Move (4-way) | – | – | Insert Coin | 1 Player Start | 2 Player Start | Pause |

---

## Features

- Arcade-accurate CPU timing
- High score saving support
- Cassette voices and crashes in stereo, played from WAV files (see Cassette Tapes)
- MAME artwork with the `_artwork` MRAs (NATO Defense, Thief)
- Flip Screen option: the whole picture turned 180° in the core (HDMI and analog)
- MiSTer-compatible .mra provided
- Verified ROM definitions with checksums

---

## ROM Requirements

ROM files are **not included**.

To use this arcade core, you must provide legally obtained ROM files.

To simplify setup:

- `.mra` files are provided in the **Releases** section.
- The `.mra` specifies all required ROM files along with checksums.
- The ROM `.zip` filename corresponds to the naming convention used by the MAME project.

For setup instructions and environment configuration, refer to:

MiSTer Arcade ROM guide:  
https://github.com/MiSTer-devel/Main_MiSTer/wiki/Arcade-Roms

---

## Installation

1. Copy the core `.rbf` file to your MiSTer `/_Arcade/cores` folder.
2. Copy the `.mra` files to your MiSTer `/_Arcade` folder, including the `_alternatives` folder (other versions of
   the games).
3. Place the appropriate ROM `.zip` files in your `/games/mame` directory.
4. Launch the core from the MiSTer Arcade menu.

**Artwork (optional):** use the MRAs from the `_artwork` folder instead, and put MAME's artwork `.zip` files in
`/games/mame-artwork/`. The views are chosen under Game Options > Artwork.

---

## Cassette Tapes (NATO Defense, Shark Attack, Thief)

These cabinets had a car cassette deck playing an endless tape: talk on one track, crashes or screams on the other. The
game runs the deck and switches each track on and off. The core plays the tape from a WAV file that the MRA loads when the
game starts. Without the file the games run normally, without the tape.

**Files** (not included; one WAV per game, in the folder named after the game's MAME set):

```text
games/
├── natodef/
│   └── natodef.wav
├── natodefa/
│   └── natodef.wav
├── sharkatt/
│   └── sharkatt.wav
└── thief/
    └── thief.wav
```

Each must be **one stereo file**, talk on the left and crash on the right. MAME's samples keep them as two short mono
files; `releases/wav_stereo_merge.py` (needs Python 3) joins them:

```text
python3 wav_stereo_merge.py --tape thief.zip:talk.wav thief.zip:crash.wav thief.wav
```

Your own recording works too: 16-bit PCM WAV, mono or stereo, any sample rate. If the tape does not load by itself, pick
the file with **Tape** in the OSD.

---

## Legal Notice

This project contains **no copyrighted game data**.

Users are responsible for obtaining and using ROM files in accordance with applicable laws.

Do not request ROM files in issues or discussions.

---

## Credits

FPGA core development: RodimusFVC  
Original arcade games © Pacific Novelty
