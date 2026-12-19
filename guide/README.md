# Eight communication systems experiments

[Read the eight-page guide](Communication-Lab-Results.pdf) · [Typst source](main.typ) · [Python calculations](check_results.py)

Each page examines one result from the 2026 laboratory reports. The figures and error counts come from the original work. The calculations can be repeated without MATLAB.

## Check the numerical results

1. Download and extract the [full repository snapshot](https://github.com/lhlizdabezt/ThucHanhCacHeThongTruyenThong/archive/refs/tags/v1.3.0.zip), or use a local clone at this tag. Keep the model and report directories together.
2. From the repository root, run `python guide/check_results.py` with Python 3.10 or later. The script uses only the standard library and reads the XML in eight SLX files without running Simulink.
3. Compare the output with the table. A changed model setting or unexpected error count raises an exception. If a file is missing, check whether the working copy contains the complete source tree.

| Page | Inputs | What to check |
| --- | --- | --- |
| 1 | [FIR coefficients](../reports/Lab01/assets/filter_values.json) | At 3 kHz, the order-30 filter gives −39.039 dB. The 1 kHz tone loses 2.258 dB. |
| 2 | [AM model](../MATLAB_SImulink_Files/Bai2/Bai2.slx) and [filter results](../reports/Lab02/assets/results.json) | The full-carrier example uses a 200 Hz message. The separate lower-sideband filter gives a 53.48 dB difference between 9 and 11 kHz. |
| 3 | [FM models](../reports/Lab03/models/) | Both use a 500 Hz input. Changing deviation from 1 to 2 kHz changes the instantaneous frequency limits from 4–6 to 3–7 kHz. |
| 4 | [PCM-TDM models](../reports/Lab04/models/) | Two and three channels require 10 and 15 bits per frame in the five-bit cases. |
| 5 | [BFSK model](../MATLAB_SImulink_Files/Bai5/bfsk_hinh5_7.slx) | Aligned, noiseless correlations give decision scores of +50 and −50. |
| 6 | [QPSK model](../MATLAB_SImulink_Files/Bai5/ber_qpsk.slx) and [recorded counts](../reports/Lab05b/ber.csv) | At 5 dB, the two energy conventions give 100 errors in 17,991 and 2,732 bits. |
| 7 | [Huffman example](../reports/Lab06/) | Both dictionaries recover all 1,024 ten-bit messages, including any required padding. |
| 8 | [BPSK comparison](../MATLAB_SImulink_Files/Bai7/Bai7_5_BER_Comparison.slx) and [Table 4 source](../reports/Lab07/02-ma-chap.typ) | At 4 dB per modulator input bit, the two error counts are 5 in 49,991 bits and 673 in 50,001 bits. |

The checks compare selected saved parameters and reproduce the arithmetic. They do not establish model connectivity, rerun the noise experiments, or measure a physical radio link. The [lab instructions](../README.md#run-a-lab) list the MATLAB requirements.

## Rebuild the guide

Install Typst, Times New Roman, Cambria Math, and Arial. The smaller [guide source package](https://github.com/lhlizdabezt/ThucHanhCacHeThongTruyenThong/releases/download/v1.3.0/Communication-Lab-Guide-Source.zip) includes the source and eight original images for the PDF. Run this command from the extracted root or the full repository.

```sh
typst compile --root . --pdf-standard a-2u guide/main.typ Communication-Lab-Results.pdf
```

The source requires no Typst packages. Each page links to its corresponding report at the release tag. The numerical checks require the full repository.

## Reading the results

**Why can a saved model open at a different energy setting?** The saved model holds one setting. The lab report records a sweep. Set both channels to the same value at each step and keep the denominator for each run.

**Does a lower bit error rate at the same channel setting imply a coding gain of that size?** The coded path transmits two bits per information bit. Compare at equal energy per information bit and a stated error-rate target before quoting a coding gain.
