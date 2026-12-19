# Lab02: Amplitude modulation

Implement DSB-FC, DSB-SC, and SSB. Inspect coherent detection and additive white Gaussian noise.

[Read the submitted report](../../pdf/Lab02.pdf).

[English results, page 2](../../guide/Communication-Lab-Results.pdf#page=2) · [Check the calculations](../../guide/)

In the full-carrier example, locate the 5 kHz carrier and the sidebands 200 Hz away. Move the probe to the receiver mixer output. The new groups near DC and 10 kHz appear before low-pass filtering.

Build the editable source with Typst and the fonts named in the report. Run the following command from the repository root.

```powershell
typst compile --root . reports/Lab02/main.typ Lab02.pdf
```

See the [Simulink capture index](../../HinhAnhBaoCao/README.md#capture-index) for additional model settings and results.
