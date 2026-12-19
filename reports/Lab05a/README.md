# Lab05a: OOK and BFSK

Compare symbol waveforms and the bandwidth before and after pulse shaping.

[Read the submitted report](../../pdf/Lab05a.pdf).

[English results, page 5](../../guide/Communication-Lab-Results.pdf#page=5) · [Check the calculations](../../guide/)

For the [BFSK detector](../../MATLAB_SImulink_Files/Bai5/bfsk_hinh5_7.slx), integrate 100 samples per bit. With aligned unit-amplitude tones and no noise, subtracting the 15 kHz correlator output from the 10 kHz output gives +50 for a one and −50 for a zero.

Build the editable source with Typst and the fonts named in the report. Run the following command from the repository root.

```powershell
typst compile --root . reports/Lab05a/main.typ Lab05a.pdf
```
