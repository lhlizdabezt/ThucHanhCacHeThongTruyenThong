"""Recalculate the lab guide using saved model parameters and report counts.

Only XML, JSON, CSV and Typst text are read. No Simulink model is executed.
"""
from cmath import exp
from collections import Counter
from itertools import product
from math import cos, isclose, log10, pi, sin
from pathlib import Path
from xml.etree import ElementTree as ET
from zipfile import ZipFile
import csv
import json
import re


ROOT = Path(__file__).resolve().parents[1]
MODELS = ROOT / "MATLAB_SImulink_Files"
REPORTS = ROOT / "reports"


def check(actual, expected):
    if actual != expected:
        raise ValueError(f"Expected {expected!r}, found {actual!r}")


def close(value, reference):
    if not isclose(value, reference, rel_tol=1e-9, abs_tol=1e-10):
        raise ValueError(f"Expected {reference}, found {value}")


def parameters(model, name):
    with ZipFile(model) as archive:
        system = ET.fromstring(archive.read("simulink/systems/system_root.xml"))
    return Counter(p.text for p in system.iter("P") if p.get("Name") == name)


def magnitude(taps, freq, fs):
    response = sum(h * exp(-2j * pi * freq * k / fs) for k, h in enumerate(taps))
    return 20 * log10(abs(response))


def filtering():
    rows = json.loads((REPORTS / "Lab01/assets/filter_values.json").read_text("utf8"))
    check([row["order"] for row in rows], [10, 15, 20, 30])
    for row in rows:
        order, taps = row["order"], row["coefficients"]
        check(len(taps), order + 1)
        check(row["frequencies"], [1000, 1500, 3000])
        check(len(row["db"]), 3)
        close(sum(taps), 1)
        for a, b in zip(taps, reversed(taps)):
            close(a, b)
        gains = [magnitude(taps, f, 30000) for f in row["frequencies"]]
        for gain, reference in zip(gains, row["db"]):
            close(gain, reference)
        print(f"01  Order {order:2d} at 1, 1.5 and 3 kHz (dB)", *(f"{g:.3f}" for g in gains))


def amplitude_modulation():
    model = MODELS / "Bai2/Bai2.slx"
    check(parameters(model, "Frequency"), Counter(["2*pi*200", "2*pi*5000", "2*pi*5000"]))
    # Reconstruct the 200th-order Hamming low-pass filter for lower-sideband selection.
    taps = []
    for n in range(-100, 101):
        ideal = sin(0.2 * pi * n) / (pi * n) if n else 0.2
        taps.append(ideal * (0.54 + 0.46 * cos(pi * n / 100)))
    margin = magnitude(taps, 9000, 100000) - magnitude(taps, 11000, 100000)
    results = json.loads((REPORTS / "Lab02/assets/results.json").read_text("utf8"))
    close(margin, results["SSB_reject_dB"])
    print(f"02  Carrier and sidebands at 5, 4.8 and 5.2 kHz. LSB filter contrast {margin:.2f} dB")


def frequency_modulation():
    for deviation in (1000, 2000):
        model = REPORTS / f"Lab03/models/Lab03_fixed{deviation}.slx"
        check(parameters(model, "Kc"), Counter([str(deviation)]))
        check(parameters(model, "Fc"), Counter(["5000"]))
        check(parameters(model, "Frequency"), Counter(["2*pi*500"]))
        check(parameters(model, "SampleTime")["1/50000"] > 0, True)
        print(f"03  {5000-deviation} to {5000+deviation} Hz. FIR delay {330/2/50000*1000:.1f} ms")


def multiplexing():
    for channels in (2, 3):
        model = REPORTS / f"Lab04/models/TDM_{channels}CH5.slx"
        tones = ["2*pi*3000", "2*pi*2000", "2*pi*1000"][:channels]
        check(parameters(model, "Frequency"), Counter(tones))
        check(parameters(model, "SampleTime")["1/8000"], channels)
        frame = 5 * channels
        check(parameters(model, "N"), Counter(["5"] * channels + [str(frame)]))
        print(f"04  {channels} channels, {frame} bits per frame, {frame * 8000} bit/s")


def detection():
    model = MODELS / "Bai5/bfsk_hinh5_7.slx"
    check(parameters(model, "Frequency"), Counter({"2*pi*10000": 2, "2*pi*15000": 2}))
    check(parameters(model, "SampleTime")["1/100000"], 4)
    tones = [[sin(2 * pi * f * n / 100000) for n in range(100)] for f in (10000, 15000)]
    for signal, expected in zip(tones, (50, -50)):
        score = sum(x * (u - v) for x, u, v in zip(signal, *tones))
        close(score, expected)
        print(f"05a Ideal BFSK decision variable {score:+.2f}")
    model = MODELS / "Bai5/ber_qpsk.slx"
    check(parameters(model, "BitsPerSymbol"), Counter(["2"]))
    check(parameters(model, "EbNo"), Counter(["5"]))
    print(f"05b QPSK, 5 dB per symbol corresponds to {5 - 10*log10(2):.2f} dB per bit")
    with (REPORTS / "Lab05b/ber.csv").open(encoding="utf8", newline="") as source:
        counts = [(r["mode"], int(r["errors"]), int("".join(r["bits"].split())))
                  for r in csv.DictReader(source) if r["model"] == "ber_qpsk" and r["snr"] == "5"]
    check(counts, [("1", 100, 17991), ("2", 100, 2732)])
    for mode, errors, bits in counts:
        print(f"    Mode {mode}, {errors}/{bits} = {errors/bits:.6g}")


def huffman():
    # MATLAB dictionaries in the report, in binary block order from 00 or 000.
    dictionaries = (("0", "100", "11", "101"),
                    ("0", "110", "101", "11110", "100", "11101", "11100", "11111"))
    for order, words, sample, mean in zip((2, 3), dictionaries, ("100010000", "10111000"), (1.56, 2.184)):
        blocks = ["".join(bits) for bits in product("01", repeat=order)]
        code = dict(zip(blocks, words))
        inverse = {word: block for block, word in code.items()}
        check(len(inverse), 2**order)
        check(any(a != b and a.startswith(b) for a in words for b in words), False)
        length = sum(len(w) * 0.8**b.count("0") * 0.2**b.count("1") for b, w in code.items())
        close(length, mean)
        for i in range(1024):
            message = f"{i:010b}"
            padded = message + "0" * (-len(message) % order)
            encoded = "".join(code[padded[j:j+order]] for j in range(0, len(padded), order))
            if message == "0100010000":
                check(encoded, sample)
            decoded = pending = ""
            for bit in encoded:
                pending += bit
                if pending in inverse:
                    decoded += inverse[pending]
                    pending = ""
            check((decoded, pending), (padded, ""))
        print(f"06  Order {order}, 1024 round trips, {length/order:.3f} expected bits per source bit")


def channel_coding():
    model = MODELS / "Bai7/Bai7_5_BER_Comparison.slx"
    check(parameters(model, "trellis"), Counter({"poly2trellis(3, [7 5])": 2}))
    check(parameters(model, "N"), Counter(["10", "0"]))
    check(parameters(model, "BitsPerSymbol"), Counter({"1": 2}))
    check(parameters(model, "EbNo"), Counter({"10": 2}))
    first = second = 0
    pairs = []
    for bit in (1, 1, 0, 0, 1, 0, 0):
        pairs.append(f"{bit ^ first ^ second}{bit ^ second}")
        first, second = bit, first
    check(pairs, "11 01 01 11 11 10 11".split())
    check((first, second), (0, 0))
    # Read the integer error counts in Table 4, before rounding BER.
    text = (REPORTS / "Lab07/02-ma-chap.typ").read_text("utf8")
    lines = re.findall(r"^    \[(.*)\],$", text, re.M)
    start = lines.index("1708") - 1
    records = [tuple(int(lines[i+j]) for j in (0, 1, 3)) for i in range(start, start+30, 5)]
    check(records, [(0, 1708, 4060), (2, 135, 1917), (4, 5, 673),
                    (6, 0, 133), (8, 0, 12), (10, 0, 0)])
    for setting, coded, uncoded in records:
        print(f"07  {setting:2d} dB  coded {coded}/49991 = {coded/49991:.6g}, "
              f"uncoded {uncoded}/50001 = {uncoded/50001:.6g}")


if __name__ == "__main__":
    filtering()
    amplitude_modulation()
    frequency_modulation()
    multiplexing()
    detection()
    huffman()
    channel_coding()
