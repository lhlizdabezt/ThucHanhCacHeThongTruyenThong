# Lab03: Frequency modulation

Generate FM, compare demodulator paths, and inspect the receive filter and output signal.

[Read the submitted report](../../pdf/Lab03.pdf).

The source includes the authored FM modulation and demodulation programs and adjusted Simulink models. Open the matching model in MATLAB R2025b. Use the receive chain and waveform captions in the PDF to interpret the result. The run depends on the communications and signal-processing toolboxes.

[English results, page 3](../../guide/Communication-Lab-Results.pdf#page=3) · [Check the calculations](../../guide/)

Run the [1 kHz](models/Lab03_fixed1000.slx) and [2 kHz](models/Lab03_fixed2000.slx) deviation cases. The message stays at 500 Hz. Account for the 165-sample FIR delay before estimating phase error.

Build the editable source with Typst and the fonts named in the report. Run the following command from the repository root.

```powershell
typst compile --root . reports/Lab03/main.typ Lab03.pdf
```
