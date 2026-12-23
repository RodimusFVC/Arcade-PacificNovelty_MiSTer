#!/usr/bin/env python3
# MIT License
#
# Copyright (c) 2026 Rodimus
#
# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this software and associated documentation files (the "Software"), to deal
# in the Software without restriction, including without limitation the rights
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
# copies of the Software, and to permit persons to whom the Software is
# furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included in all
# copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
# SOFTWARE.
"""Two mono WAVs (left, right) -> one interleaved stereo WAV, sample for sample (lossless).

    wav_stereo_merge.py [--tape] <left> <right> <out.wav>

<left> / <right> are WAV files, or members of a zip written as `archive.zip:member.wav`
(e.g. MAME's twotiger.zip:left.wav). Both must have the same rate and sample width; the
shorter one is padded with silence (reported). Streams in chunks, so any length fits.

--tape: two tracks of one endless tape dumped as loops of different lengths (Pacific Novelty talk / crash).
The shorter track repeats to the longer one's length, the output is 16-bit, and rates under 44.1 kHz are raised by
a whole factor (11025 -> 44100, 16000 -> 48000) with a windowed-sinc filter that keeps every original sample.
Uses numpy when installed; without it a long tape takes a few minutes.
Made for tape-stream cores (Two Tigers' 8-track = one stereo recording dumped as two files).
"""
import math
import sys
import wave
import zipfile
import array

CHUNK = 1 << 16


def open_wav(spec):
    if ":" in spec and spec.split(":", 1)[0].lower().endswith(".zip"):
        zpath, member = spec.split(":", 1)
        return wave.open(zipfile.ZipFile(zpath).open(member), "rb")
    return wave.open(spec, "rb")


def track16(w):
    raw = w.readframes(w.getnframes())
    if w.getsampwidth() == 1:
        return array.array("h", [(b - 128) << 8 for b in raw])
    if w.getsampwidth() != 2:
        sys.exit("--tape needs 8-bit or 16-bit files")
    a = array.array("h", raw)
    if sys.byteorder == "big":
        a.byteswap()
    return a


def upsample(a, up, half=16):
    """a (one whole loop) at `up` times the rate; the filter wraps around the loop point."""
    if up == 1:
        return a
    n = len(a)
    out = array.array("h", bytes(2 * n * up))
    out[0::up] = a
    idx = [i % n for i in range(-half + 1, 0)], [i % n for i in range(n, n + half)]
    pad = array.array("h", [a[i] for i in idx[0]]) + a + array.array("h", [a[i] for i in idx[1]])
    for ph in range(1, up):
        x = [k - ph / up for k in range(-half + 1, half + 1)]
        c = [math.sin(math.pi * t) / (math.pi * t) * math.cos(math.pi * t / (2 * half)) ** 2 for t in x]
        g = sum(c)
        c = [v / g for v in c]
        try:
            import numpy as np
            y = np.convolve(np.asarray(pad, dtype=np.float64), np.array(c[::-1]), "valid")
            col = array.array("h", np.clip(np.floor(y + 0.5), -32768, 32767).astype(np.int16).tobytes())
        except ImportError:
            m = 2 * half
            col = array.array("h", [max(-32768, min(32767, math.floor(sum(map(float.__mul__, c, map(float, pad[i:i + m]))) + 0.5)))
                                    for i in range(n)])
        out[ph::up] = col
    return out


def tape(left, right, path):
    rate = left.getframerate()
    up = 1
    while rate * up < 44100:
        up += 1
    a, b = upsample(track16(left), up), upsample(track16(right), up)
    n = max(len(a), len(b))
    if not len(a) or not len(b):
        sys.exit("empty track")
    a, b = [(t * (n // len(t) + 1))[:n] for t in (a, b)]
    buf = array.array("h", bytes(4 * n))
    buf[0::2] = a
    buf[1::2] = b
    if sys.byteorder == "big":
        buf.byteswap()
    with wave.open(path, "wb") as out:
        out.setnchannels(2)
        out.setsampwidth(2)
        out.setframerate(rate * up)
        out.writeframes(buf.tobytes())
    print(f"{path}: {n} frames, {rate * up} Hz, 16-bit stereo, {n / (rate * up):.2f} s")


def main(argv):
    as_tape = "--tape" in argv
    argv = [v for v in argv if v != "--tape"]
    if len(argv) != 4:
        sys.exit(__doc__)
    left, right = open_wav(argv[1]), open_wav(argv[2])
    for name, w in (("left", left), ("right", right)):
        if w.getnchannels() != 1:
            sys.exit(f"{name}: {w.getnchannels()} channels, expected mono")
    if as_tape and left.getframerate() == right.getframerate():
        return tape(left, right, argv[3])
    if left.getframerate() != right.getframerate() or left.getsampwidth() != right.getsampwidth():
        sys.exit(f"format mismatch: left {left.getframerate()} Hz {8 * left.getsampwidth()}-bit, "
                 f"right {right.getframerate()} Hz {8 * right.getsampwidth()}-bit")
    sw = left.getsampwidth()
    nl, nr = left.getnframes(), right.getnframes()
    if nl != nr:
        print(f"lengths differ: left {nl} frames, right {nr}; shorter padded with silence")
    n = max(nl, nr)
    silence = b"\x80" if sw == 1 else b"\x00" * sw
    out = wave.open(argv[3], "wb")
    out.setnchannels(2)
    out.setsampwidth(sw)
    out.setframerate(left.getframerate())
    done = 0
    while done < n:
        k = min(CHUNK, n - done)
        a = left.readframes(k)
        b = right.readframes(k)
        a += silence * (k - len(a) // sw)
        b += silence * (k - len(b) // sw)
        buf = bytearray(2 * k * sw)
        for i in range(sw):
            buf[i::2 * sw] = a[i::sw]
            buf[sw + i::2 * sw] = b[i::sw]
        out.writeframes(bytes(buf))
        done += k
    out.close()
    print(f"{argv[3]}: {n} frames, {left.getframerate()} Hz, {8 * sw}-bit stereo, {n / left.getframerate():.2f} s")


if __name__ == "__main__":
    main(sys.argv)
