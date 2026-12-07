# Simulink Lab Captures

Selected screen captures from the original Simulink lab runs. The captures show model settings and outputs alongside the [reports](../README.md#labs). Click a capture to inspect the original resolution.

The [capture archive](https://github.com/lhlizdabezt/ThucHanhCacHeThongTruyenThong/releases/download/v1.0.1/Simulink-Lab-Captures.zip) contains 380 original MATLAB and Simulink PNGs across six lab folders. It preserves the original filenames and includes a SHA-256 manifest.

## How to read the captures

1. Open the lab report and its matching model in Simulink.
2. Read the run settings before comparing spectra or traces. Check each analyzer's frequency span, scale, and averaging.
3. For PCM-TDM, allow the receive filter to settle and identify each recovered channel before comparing it with the source.
4. For error-control coding, align the decoded and transmitted streams before counting errors. Use the exact error and comparison counts in the report for BER calculations.

## Capture index

| Lab report | Capture | What it shows |
| --- | --- | --- |
| [Lab01](../pdf/Lab01.pdf) | [Fir response estimate](Bai1/fir-response-estimate.png) | FIR filter magnitude response with the response-estimate cursor. |
| [Lab02](../pdf/Lab02.pdf) | [Am spectrum carrier and sidebands](Bai2/am-spectrum-carrier-and-sidebands.png) | Amplitude-modulation spectrum with a carrier and two sidebands. |
| [Lab02](../pdf/Lab02.pdf) | [Am spectrum suppressed carrier](Bai2/am-spectrum-suppressed-carrier.png) | Amplitude-modulation spectrum with two sidebands and no carrier line. |
| [Lab02](../pdf/Lab02.pdf) | [Am awgn spectrum carrier](Bai2/am-awgn-spectrum-carrier.png) | AM spectrum with a carrier, two sidebands, and added noise. |
| [Lab02](../pdf/Lab02.pdf) | [Am noise time domain](Bai2/am-noise-time-domain.png) | Time-domain comparison of the reference sine wave and noisy recovered signal. |
| [Lab02](../pdf/Lab02.pdf) | [Am awgn spectrum sidebands](Bai2/am-awgn-spectrum-sidebands.png) | AM spectrum showing two sidebands against the noise floor. |
| [Lab02](../pdf/Lab02.pdf) | [Am magnitude squared block](Bai2/am-magnitude-squared-block.png) | Math Function block configured for magnitude squared. |
| [Lab02](../pdf/Lab02.pdf) | [Am running mean block](Bai2/am-running-mean-block.png) | Mean block configured to average the signal over time. |
| [Lab04](../pdf/Lab04.pdf) | [Pcm tdm serial scope](Bai4/pcm-tdm-serial-scope.png) | PCM-TDM scope view showing serialized pulse streams. |
| [Lab04](../pdf/Lab04.pdf) | [Pcm tdm startup reconstruction](Bai4/pcm-tdm-startup-reconstruction.png) | PCM-TDM output during the receive filter startup interval. |
| [Lab04](../pdf/Lab04.pdf) | [Pcm tdm decoder steady state](Bai4/pcm-tdm-decoder-steady-state.png) | Quantized and reconstructed outputs after the startup interval. |
| [Lab05a](../pdf/Lab05a.pdf) | [Lab05 spectrum passband](Bai5/lab05-spectrum-passband.png) | Modulation spectrum on a passband frequency axis. |
| [Lab05a](../pdf/Lab05a.pdf) | [Lab05 spectrum baseband](Bai5/lab05-spectrum-baseband.png) | Modulation spectrum on a baseband frequency axis. |
| [Lab07](../pdf/Lab07.pdf) | [Linear block encoder matrix](Bai7/linear-block-encoder-matrix.png) | Binary Linear Encoder dialog with its 3-by-6 generator matrix. |
| [Lab07](../pdf/Lab07.pdf) | [Linear block decoder matrix](Bai7/linear-block-decoder-matrix.png) | Binary Linear Decoder dialog with the matching 3-by-6 generator matrix. |
| [Lab07](../pdf/Lab07.pdf) | [Linear block error vector scope](Bai7/linear-block-error-vector-scope.png) | Simulated transmitted bits, encoded bits, channel error vector, received codeword, and decoded comparison. |
| [Lab07](../pdf/Lab07.pdf) | [Convolutional viterbi alignment scope](Bai7/convolutional-viterbi-alignment-scope.png) | Time-aligned transmitted, encoded, and decoded bit sequences. |
| [Lab07](../pdf/Lab07.pdf) | [Convolutional ber receive delay](Bai7/convolutional-ber-receive-delay.png) | Error Rate Calculation dialog for the coded branch of the BPSK comparison. |
| [Lab07](../pdf/Lab07.pdf) | [Convolutional find delay](Bai7/convolutional-find-delay.png) | Find Delay block used to check the decoded stream alignment. |

## Frequency-domain and coding examples

![Amplitude-modulation spectrum with a carrier and two sidebands](Bai2/am-spectrum-carrier-and-sidebands.png)

The carrier sits between the two modulation sidebands. Compare the [suppressed-carrier capture](Bai2/am-spectrum-suppressed-carrier.png) to see the two sidebands without the center line.

![Simulink scope showing transmitted, convolutionally encoded, and Viterbi-decoded bits](Bai7/convolutional-viterbi-alignment-scope.png)

The decoded sequence should follow the transmitted sequence after accounting for decoder latency. This trace illustrates alignment for a single run. The [Lab07 report](../pdf/Lab07.pdf) records the BER comparison and its settings.
