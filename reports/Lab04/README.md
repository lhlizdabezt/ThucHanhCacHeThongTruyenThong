# Lab04: PCM and time-division multiplexing

Model sampling, quantization, encoding, and two- and three-channel PCM-TDM.

[Read the submitted report](../../pdf/Lab04.pdf).

[English results, page 4](../../guide/Communication-Lab-Results.pdf#page=4) · [Check the calculations](../../guide/)

Open the [two-channel](models/TDM_2CH5.slx) and [three-channel](models/TDM_3CH5.slx) examples. With five bits per sample and 8,000 frames per second, serial payload rates are 80 and 120 kbit/s. The CH8 variants use eight bits per sample.

Build the editable source with Typst and the fonts named in the report. Run the following command from the repository root.

```powershell
typst compile --root . reports/Lab04/main.typ Lab04.pdf
```

See the [Simulink capture index](../../HinhAnhBaoCao/README.md#capture-index) for additional model settings and results.
