# Communication Systems Laboratory

These eight MATLAB and Simulink labs follow a signal from generation and modulation through multiplexing, detection, and error correction. The work comes from the October and November 2026 laboratory course at the University of Science, Vietnam National University Ho Chi Minh City.

[English results guide](guide/Communication-Lab-Results.pdf) · [Reproduce the calculations](guide/) · [Download the guide source and figures](https://github.com/lhlizdabezt/ThucHanhCacHeThongTruyenThong/releases/download/v1.3.0/Communication-Lab-Guide-Source.zip)

## Why the energy setting matters

A QPSK symbol carries two bits. In Lab 05b, the receiver recorded 100 errors in 17,991 bits with an energy-per-bit setting of 5 dB. Changing to 5 dB per symbol gave an equivalent bit setting of 1.99 dB. The receiver then recorded 100 errors in 2,732 bits. Both counts come from the [saved simulation results](reports/Lab05b/ber.csv).

| 5 dB per bit | 10 dB per bit |
| --- | --- |
| ![QPSK points spread toward the decision axes at 5 dB](reports/Lab05b/assets/qpsk-const5.png) | ![QPSK points cluster near the four reference positions at 10 dB](reports/Lab05b/assets/qpsk-const10.png) |

Both plots use energy per bit. The higher setting produces tighter clusters.

## Labs

| Report | Topic | Work |
| --- | --- | --- |
| [Lab01](pdf/Lab01.pdf) | Signal sources and FIR filtering | Create sampled signals, inspect time and frequency behavior, and design an FIR filter. |
| [Lab02](pdf/Lab02.pdf) | Amplitude modulation | Implement full-carrier, suppressed-carrier, and single-sideband AM. Inspect the receive spectrum before and after filtering. |
| [Lab03](pdf/Lab03.pdf) | Frequency modulation | Generate FM, compare demodulator paths, and inspect the receive filter and output signal. |
| [Lab04](pdf/Lab04.pdf) | PCM and time-division multiplexing | Model sampling, quantization, encoding, and two- and three-channel PCM-TDM. |
| [Lab05a](pdf/Lab05a.pdf) | OOK and BFSK | Compare symbol waveforms and the bandwidth before and after pulse shaping. |
| [Lab05b](pdf/Lab05b.pdf) | BPSK and QPSK | Inspect coherent receivers, bandwidth, and bit error rate (BER) under additive white Gaussian noise. |
| [Lab06](pdf/Lab06.pdf) | Huffman source coding | Build prefix codes, check decoding, and compare first-, second-, and third-order sources. |
| [Lab07](pdf/Lab07.pdf) | Error-control coding | Compare linear block coding and convolutional coding with Viterbi decoding. |

## Laboratory handbook

[Handbook, 233 pages](practice/handbook/Communication-Lab-Handbook.pdf) · [English topic index](practice/handbook/README.md) · [Three Simulink models](practice/handbook/models/)

The student handbook contains 30 practice sets and worked solutions, a Simulink block index, and step-by-step model setup. It preserves the original coursework language. The public edition omits the two instructor-provided exam forms.

![Full-carrier AM transmitter and synchronous receiver with six signals routed to a scope](practice/handbook/figures/am-l01-simulink-model.png)

Practice set L01 uses a 300 Hz message and a 6 kHz carrier. The transmitted signal has sidebands at 5.7 and 6.3 kHz. The receiver multiplies by a synchronized carrier, filters the result, and removes the DC term before restoring the message amplitude.

## Worked examples

[Worked Examples](practice/Communication-Systems-Worked-Examples.pdf) covers coherent AM detection, three-channel PCM-TDM framing, BFSK correlation, and block Huffman coding. Each example gives the input parameters, expected results, and the signals to inspect in Simulink. The [editable Typst source](practice/communication-systems-worked-examples.typ) is included.

Run `run('practice/check_worked_examples.m')` from the repository root in MATLAB to reproduce the four numerical checks. The script uses base MATLAB. It verifies the ideal coherent-mixer recovery, PCM frame ordering, BFSK branch sums, and Huffman round trips. Consult the reports above for the full Simulink models.

Rebuild the PDF with `typst compile --root . --pdf-standard a-2u practice/communication-systems-worked-examples.typ practice/Communication-Systems-Worked-Examples.pdf`.

## Run a lab

1. Open the relevant report and identify its model or script. The original executable lab folders are under [MATLAB_SImulink_Files](MATLAB_SImulink_Files/). The report sources and their figures are under [reports](reports/).
2. Open MATLAB R2025b with Simulink. Install Communications Toolbox, DSP System Toolbox, and Signal Processing Toolbox for models that use those blocks.
3. Open an SLX file in Simulink and run it. Review the model block settings, Scope traces, and the expected output in the corresponding report. Run the standalone M-files from their lab directory.
4. To rebuild a report, install Typst and the original Times New Roman and Cambria Math fonts. Run `typst compile --root . reports/LabNN/main.typ LabNN.pdf` from the repository root. Typst resolves the pinned Codly packages used in the report source.

## Simulation previews

![Two-channel, 5-bit PCM-TDM signal path](reports/Lab04/assets/TDM_2CH5_model.png)

The two-channel model serializes ten bits per 125 µs frame, for a payload rate of 80 kbit/s.

![Simulated BPSK and QPSK bit error rates](reports/Lab05b/assets/ber-compare.png)

The two curves use the same energy-per-bit convention. Each point represents a finite run with its own error count and denominator.

![Convolutional encoder and Viterbi decoder in Simulink](reports/Lab07/assets/chap-model.png)

For the input 11001, the convolutional encoder produces the pairs 11, 01, 01, 11, and 11 before termination. Align the decoded bits with the source before counting errors.

[Simulink lab captures](HinhAnhBaoCao/README.md) show the spectrum, receive filter startup, decoder settings, and other outputs from the original lab runs.

## FAQ

**Why can BER results vary between runs?** The simulations use finite random bit streams. Compare the modulation, signal-to-noise ratio, stopping conditions, and number of simulated bits before comparing runs.

**Where can I find the English results?** The [eight-page guide](guide/Communication-Lab-Results.pdf) gives one worked example per report, with links to the original Vietnamese course material.

Cataloged by Luong Hai Long. Published copies omit student-number fields from the submitted PDFs.
