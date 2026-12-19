# Lab05b: BPSK and QPSK

Inspect coherent receivers, bandwidth, and bit error rate (BER) under additive white Gaussian noise.

[Read the submitted report](../../pdf/Lab05b.pdf).

[English results, page 6](../../guide/Communication-Lab-Results.pdf#page=6) · [Check the calculations](../../guide/)

In the [QPSK model](../../MATLAB_SImulink_Files/Bai5/ber_qpsk.slx), keep two bits per symbol. Compare 5 dB per bit with 5 dB per symbol. In the [saved CSV](ber.csv), modes 1 and 2 refer to bit and symbol energy, respectively.

Build the editable source with Typst and the fonts named in the report. Run the following command from the repository root.

```powershell
typst compile --root . reports/Lab05b/main.typ Lab05b.pdf
```
