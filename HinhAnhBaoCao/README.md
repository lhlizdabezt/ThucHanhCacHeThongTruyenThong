# Simulink Lab Captures

Selected screen captures from the original Simulink lab runs. The captures show model settings and outputs alongside the [reports](../README.md#labs). Click a capture to inspect the original resolution.

The [first capture archive](https://github.com/lhlizdabezt/ThucHanhCacHeThongTruyenThong/releases/download/v1.0.1/Simulink-Lab-Captures.zip) contains 380 original MATLAB and Simulink PNGs across six lab folders. It preserves the original filenames and includes a SHA-256 manifest. The [supplemental archive](https://github.com/lhlizdabezt/ThucHanhCacHeThongTruyenThong/releases/download/v1.2.0/Simulink-Additional-Captures.zip) provides the remaining three lab captures.

## How to read the captures

1. Open the lab report and its matching model in Simulink.
2. Read the run settings before comparing spectra or traces. Check each analyzer's frequency span, scale, and averaging.
3. For PCM-TDM, allow the receive filter to settle and identify each recovered channel before comparing it with the source.
4. For error-control coding, align the decoded and transmitted streams before counting errors. Use the exact error and comparison counts in the report for BER calculations.

## Capture index

| Lab report | Capture | What it shows |
| --- | --- | --- |
| [Lab01](../pdf/Lab01.pdf) | [FIR response estimate](Bai1/fir-response-estimate.png) | FIR filter magnitude response with the response-estimate cursor. |
| [Lab02](../pdf/Lab02.pdf) | [AM mixer spectrum](Bai2/am-spectrum-carrier-and-sidebands.png) | Receiver spectrum with a central group and two groups around ±10 kHz. |
| [Lab02](../pdf/Lab02.pdf) | [AM transmitter spectrum](Bai2/am-spectrum-suppressed-carrier.png) | Two-sided view of the transmitter output around ±5 kHz. |
| [Lab02](../pdf/Lab02.pdf) | [AM mixer with noise](Bai2/am-awgn-spectrum-carrier.png) | A baseband pair and two groups near ±10 kHz above the noise floor. |
| [Lab02](../pdf/Lab02.pdf) | [AM noise time domain](Bai2/am-noise-time-domain.png) | Time-domain comparison of the reference sine wave and noisy recovered signal. |
| [Lab02](../pdf/Lab02.pdf) | [AM sidebands with noise](Bai2/am-awgn-spectrum-sidebands.png) | AM spectrum showing two sidebands against the noise floor. |
| [Lab02](../pdf/Lab02.pdf) | [AM magnitude squared block](Bai2/am-magnitude-squared-block.png) | Math Function block configured for magnitude squared. |
| [Lab02](../pdf/Lab02.pdf) | [AM running mean block](Bai2/am-running-mean-block.png) | Mean block configured to average the signal over time. |
| [Lab04](../pdf/Lab04.pdf) | [PCM-TDM serial scope](Bai4/pcm-tdm-serial-scope.png) | PCM-TDM scope view showing serialized pulse streams. |
| [Lab04](../pdf/Lab04.pdf) | [PCM-TDM startup reconstruction](Bai4/pcm-tdm-startup-reconstruction.png) | PCM-TDM output during the receive filter startup interval. |
| [Lab04](../pdf/Lab04.pdf) | [PCM-TDM decoder steady state](Bai4/pcm-tdm-decoder-steady-state.png) | Quantized and reconstructed outputs after the startup interval. |
| [Lab05a](../pdf/Lab05a.pdf) | [Passband spectrum](Bai5/lab05-spectrum-passband.png) | Modulation spectrum on a passband frequency axis. |
| [Lab05a](../pdf/Lab05a.pdf) | [Baseband spectrum](Bai5/lab05-spectrum-baseband.png) | Modulation spectrum on a baseband frequency axis. |
| [Lab07](../pdf/Lab07.pdf) | [Linear block encoder matrix](Bai7/linear-block-encoder-matrix.png) | Binary Linear Encoder dialog with its 3-by-6 generator matrix. |
| [Lab07](../pdf/Lab07.pdf) | [Linear block decoder matrix](Bai7/linear-block-decoder-matrix.png) | Binary Linear Decoder dialog with the matching 3-by-6 generator matrix. |
| [Lab07](../pdf/Lab07.pdf) | [Linear block error vector scope](Bai7/linear-block-error-vector-scope.png) | Simulated transmitted bits, encoded bits, channel error vector, received codeword, and decoded comparison. |
| [Lab07](../pdf/Lab07.pdf) | [Viterbi alignment scope](Bai7/convolutional-viterbi-alignment-scope.png) | Time-aligned transmitted, encoded, and decoded bit sequences. |
| [Lab07](../pdf/Lab07.pdf) | [Coded BER receive delay](Bai7/convolutional-ber-receive-delay.png) | Error Rate Calculation dialog for the coded branch of the BPSK comparison. |
| [Lab07](../pdf/Lab07.pdf) | [Find Delay block](Bai7/convolutional-find-delay.png) | Find Delay block used to check the decoded stream alignment. |

## Frequency-domain and coding examples

![Two-sided receiver mixer spectrum with groups near zero and plus or minus 10 kHz](Bai2/am-spectrum-carrier-and-sidebands.png)

The center of the horizontal axis is 0 Hz. The groups at ±10 kHz are the sum-frequency terms after mixing. The [transmitter spectrum](Bai2/am-spectrum-suppressed-carrier.png) has mirrored groups near ±5 kHz. To resolve sidebands separated from the carrier by 200 Hz, narrow the frequency span and use a resolution bandwidth below that spacing. The original filenames are retained for compatibility.

![Simulink scope showing transmitted, convolutionally encoded, and Viterbi-decoded bits](Bai7/convolutional-viterbi-alignment-scope.png)

The decoded sequence should follow the transmitted sequence after accounting for decoder latency. This trace illustrates alignment for a single run. The [Lab07 report](../pdf/Lab07.pdf) records the BER comparison and its settings.
