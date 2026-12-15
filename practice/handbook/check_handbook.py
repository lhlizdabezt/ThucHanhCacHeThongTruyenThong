"""Independent arithmetic checks for the communication laboratory handbook."""
from math import cos, floor, isclose, pi, sin


def full_carrier_am():
    # One hundred milliseconds covers an integer number of cycles at each frequency.
    rate = 60000
    times = [n/rate for n in range(rate//10)]
    samples = [(4 + 2*cos(2*pi*300*t)) * cos(2*pi*6000*t) for t in times]
    for freq, expected in [(5700, 1), (6000, 4), (6300, 1)]:
        amplitude = 2*sum(x*cos(2*pi*freq*t) for x, t in zip(samples, times))/len(samples)
        assert isclose(amplitude, expected, abs_tol=1e-10)
    print("L01: 5.7, 6.0 and 6.3 kHz components at 1, 4 and 1 V peak.")


def multiplex():
    # Unsigned midrise quantizer on [-1, 1] V, with upper-end saturation.
    def code(freq, bits):
        value = sin(2*pi*freq/8000)
        levels = 1 << bits
        index = min(levels-1, floor((value+1)*levels/2))
        return f"{index:0{bits}b}"
    frame = code(2000, 5) + code(3000, 8) + code(1000, 4)
    assert frame == "11111110110101101"
    assert [int(item, 2) for item in (frame[:5], frame[5:13], frame[13:])] == [31, 218, 13]
    assert len(frame)*8000 == 136000
    print("L29: 17 bits per frame, 136 kbit/s. Recovered indices: 31, 218, 13.")


def convolutional_code():
    a, b, c = 0, 0, 0
    output = []
    for u in (1, 0, 1, 1, 0, 0):
        output.extend((u ^ a ^ c, u ^ b, a))
        a, b, c = u, a, b
    assert "".join(map(str, output)) == "110101100111111110"
    print("Appendix I: six input bits, 18 coded bits, no termination bits.")


if __name__ == "__main__":
    full_carrier_am()
    multiplex()
    convolutional_code()
