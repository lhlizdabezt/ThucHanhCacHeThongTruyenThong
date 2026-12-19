# Lab07: Error-control coding

Compare linear block coding and convolutional coding with Viterbi decoding.

[Read the submitted report](../../pdf/Lab07.pdf).

[English results, page 8](../../guide/Communication-Lab-Results.pdf#page=8) · [Check the calculations](../../guide/)

The [BER comparison](../../MATLAB_SImulink_Files/Bai7/Bai7_5_BER_Comparison.slx) opens with both AWGN blocks at 10 dB. To repeat the reported sweep, set both blocks to each level from 0 through 10 dB in 2 dB steps and run for 50 s. The two counters compare 49,991 and 50,001 bits because the coded receiver compensates for a ten-bit delay.

Build the editable source with Typst and the fonts named in the report. Run the following command from the repository root.

```powershell
typst compile --root . reports/Lab07/main.typ Lab07.pdf
```

See the [Simulink capture index](../../HinhAnhBaoCao/README.md#capture-index) for additional model settings and results.
