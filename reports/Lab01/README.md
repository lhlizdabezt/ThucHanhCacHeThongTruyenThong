# Lab01: Signal sources and FIR filtering

Create sampled signals, inspect time and frequency behavior, and design an FIR filter.

[Read the submitted report](../../pdf/Lab01.pdf).

[English results, page 1](../../guide/Communication-Lab-Results.pdf#page=1) · [Check the calculations](../../guide/)

For the order-10 filter, compare the 1 and 3 kHz output amplitudes with the inputs. The expected gains are 0.919 and 0.456. The guide calculates both values from the [saved taps](assets/filter_values.json).

Build the editable source with Typst and the fonts named in the report. Run the following command from the repository root.

```powershell
typst compile --root . reports/Lab01/main.typ Lab01.pdf
```
