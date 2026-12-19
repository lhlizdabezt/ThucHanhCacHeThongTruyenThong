#set document(title: "Communication Systems Laboratory | Eight worked examples", author: "Luong Hai Long", date: datetime(year: 2026, month: 12, day: 19, hour: 0, minute: 0, second: 0))
#let ink = rgb("#192f3e")
#let teal = rgb("#0a6163")
#let warm = rgb("#903e1c")
#let faint = rgb("#d1dadd")
#let root = "https://github.com/lhlizdabezt/ThucHanhCacHeThongTruyenThong/blob/v1.3.0/"
#set page(paper: "a4", margin: (x: 20mm, y: 22mm), header: [
  #set text(font: "Arial", size: 9pt, fill: teal, weight: "bold")
  COMMUNICATION SYSTEMS LABORATORY #h(1fr) VNUHCM #h(5pt) / #h(5pt) UNIVERSITY OF SCIENCE
  #v(0pt)
  #line(length: 100%, stroke: 0.8pt + teal)
], footer: [
  #line(length: 100%, stroke: 0.6pt + faint)
  #v(0pt)
  #set text(font: "Arial", size: 9pt, fill: ink)
  Luong Hai Long #h(1fr) MATLAB and Simulink #h(5pt) / #h(5pt) 2026 #h(1fr) #context counter(page).display() of 8
])
#set text(font: "Times New Roman", size: 12pt, fill: ink, lang: "en", region: "US", hyphenate: false)
#set par(leading: 0.64em, spacing: 0.65em)
#show math.equation: set text(font: "Cambria Math")
#show heading: set block(above: 16pt, below: 10pt)
#show heading: set text(font: "Arial", size: 13pt, fill: teal)
#show link: set text(fill: teal)
#show link: underline
#set table(stroke: none, inset: (x: 7pt, y: 5pt), fill: (_, y) => if y == 0 { rgb("#dae9e7") } else if calc.even(y) { rgb("#f0f5f4") })
#let topic(lab, title, intro) = [
  #text(size: 10pt, font: "Arial", fill: warm, weight: "bold")[LAB #lab]
  #v(1pt)
  #heading(level: 1, text(font: "Times New Roman", size: 23pt, fill: ink, title))
  #intro
]
#let note(n, src, body) = [
  #v(1fr)
  #block(width: 100%, inset: (left: 10pt, y: 2pt), stroke: (left: 2pt + warm))[
    #set text(size: 10.5pt)
    #link(root + "pdf/Lab" + n + ".pdf")[*Lab #n report*] #h(5pt) #src
    #linebreak()
    #body
  ]
]
#let photo(path, height, body) = [
  #align(center, image("../" + path, width: 100%, height: height, fit: "contain"))
  #v(0pt)
  #text(size: 10.5pt, style: "italic")[#body]
]
#let labpic(n, filename, h, caption) = photo("reports/Lab" + n + "/assets/" + filename + ".png", h, caption)
#topic("01", "How much of each tone passes the filter?", [
  Two unit-amplitude sinusoids at 1 and 3 kHz enter a finite impulse response (FIR) low-pass filter. The sampling rate is 30 kHz and the cutoff is 1.5 kHz. Which order gives the largest separation between the tones?
])
#photo("HinhAnhBaoCao/Bai1/Screenshot 2026-10-03 223802.png", 264pt, [Fig. 1. The order-10 design uses a Hamming window and passband scaling. The response rolls off gradually near the cutoff.])
= Compare the tones at their exact frequencies
For each order $N$, evaluate the sum over the $N + 1$ saved taps $h[n]$. Use voltage gain in decibels.
$ G(f) = 20 log_10 abs(sum_(n=0)^N h[n] exp(-j 2 pi f n / f_s)). $
#table(columns: (1fr, 1.1fr, 1.1fr, 1.1fr), align: (left, right, right, right),
 [*FIR order*], [*1 kHz*], [*1.5 kHz*], [*3 kHz*],
 [10], [−0.736 dB], [−1.663 dB], [−6.830 dB],
 [15], [−1.395 dB], [−3.168 dB], [−13.401 dB],
 [20], [−1.968 dB], [−4.513 dB], [−20.614 dB],
 [30], [−2.258 dB], [−5.828 dB], [−39.039 dB],
)
Order 30 separates the two tones by 36.78 dB. It also attenuates the desired 1 kHz tone by 2.26 dB. Choose the filter order according to both the required stopband attenuation and the allowable loss at 1 kHz.
#note("01", [Table 6 and the saved coefficient file.], [These gains come from independent coefficient calculations. Export the coefficients from the design block to check a particular Simulink run.])
#pagebreak()
#topic("02", "Where do the AM sidebands appear?", [
  A 200 Hz message modulates a 5 kHz carrier. The transmitter adds a DC offset of 5 to a unit-amplitude sine before multiplying by the carrier. The envelope ranges from 4 to 6 V.
])
#labpic("02", "native/fc_model", 170pt, [Fig. 2. The first multiplier produces full-carrier amplitude modulation. The second multiplies the signal by a synchronized local oscillator before low-pass filtering.])
= Read the spectrum at the correct probe
At the transmitter output, expect lines at 4.8, 5.0 and 5.2 kHz on the positive frequency axis. The modulation index follows from the envelope extrema.
$ mu = (V_max - V_min)/(V_max + V_min) = (6 - 4)/(6 + 4) = 0.2. $
At the receiver mixer output, the carrier contribution shifts to DC and 10 kHz. The message gives a 200 Hz component and two additional lines at 9.8 and 10.2 kHz. The 300 Hz receive filter keeps DC and the message.
= Select a single sideband
A separate suppressed-carrier example uses a 1 kHz message and a 10 kHz carrier. The equal-amplitude sidebands lie at 9 and 11 kHz. To favor the lower sideband, use a 200th-order Hamming FIR filter with a 10 kHz cutoff at 100 kHz sampling.
#table(columns: (1fr, 1fr, 1fr), [*Gain at 9 kHz*], [*Gain at 11 kHz*], [*Difference*],
 [+0.022 dB], [−53.461 dB], [53.48 dB])
The difference is the filter response at two discrete frequencies. A residual upper sideband remains.
#note("02", [Tables 3, 5 and 11.], [Use the full-carrier model for the envelope calculation. The 53.48 dB result belongs to the separate lower-sideband filter.])
#pagebreak()
#topic("03", "Why is the recovered FM tone delayed?", [
  A 500 Hz tone frequency-modulates a 5 kHz carrier. Doubling the peak deviation doubles the excursion of the instantaneous frequency. The information signal still repeats every 2 ms.
])
#labpic("03", "fixed2000_Scope", 242pt, [Fig. 3. A sinusoidal message and the resulting frequency-modulated waveform at 2 kHz deviation. The carrier cycles bunch together as the instantaneous frequency rises.])
= Compare the two runs
#table(columns: (1.15fr, 1fr, 1fr, 1.2fr), [*Peak deviation*], [*Minimum*], [*Maximum*], [*FM index*],
 [1 kHz], [4 kHz], [6 kHz], [2],
 [2 kHz], [3 kHz], [7 kHz], [4])
The FM index is peak deviation divided by the message frequency. The two limits describe instantaneous frequency. The modulated spectrum also contains sidebands beyond these limits.
= Align the output
The receiver differentiates and squares the waveform, applies a low-pass filter, removes DC and rescales the output. The symmetric order-330 FIR filter has a cutoff of 750 Hz and a sampling rate of 50 kHz. Its group delay in the passband is
$ tau = N/(2 f_s) = 165 / (50 thin 000) "s" = 3.3 "ms". $
Discard the startup transient and account for this delay before measuring the residual phase or amplitude error. Other blocks may add delay.
#note("03", [Tables 4 and 6.], [Use the two models in the Lab 03 models folder. Inspect the input and output over the same steady-state interval.])
#pagebreak()
#topic("04", "How fast must the serial link run?", [
  Each channel supplies 8,000 samples per second. Pulse-code modulation (PCM) represents each sample with five bits. Time-division multiplexing (TDM) interleaves one word from each channel in every frame.
])
#labpic("04", "TDM_3CH5_ScopeTDM", 247pt, [Fig. 4. From top to bottom, the scope shows the sampling clock, channel 1, channel 2, the multiplexed stream and channel 3. Read the fourth trace to inspect the link.])
= Count the bits in one frame
For $M$ channels with $b$ bits per sample and no framing overhead, the payload rate is
$ R_b = M b f_s, quad T_"frame" = 1 / f_s = 125 "µs". $
#table(columns: (1fr, 1fr, 1.2fr, 1fr), [*Channels*], [*Bits/frame*], [*Payload rate*], [*Bit period*],
 [2], [10], [80 kbit/s], [12.5 µs],
 [3], [15], [120 kbit/s], [8.333 µs])
= Recover the channels
Use the 3, 2 and 1 kHz input tones in that order. Buffer 15 bits. Route positions 1–5, 6–10 and 11–15 to the three decoders, using one-based indexing. All three tones fall below the 4 kHz Nyquist frequency.
If the output frequencies appear at the wrong ports, inspect the word boundaries and the selector indices before adjusting the reconstruction filter.
#note("04", [Tables 5 and 6.], [The five-bit models use the instructor’s revised tone frequencies. Switching to the eight-bit variants changes the rates.])
#pagebreak()
#topic("05a", "How does the receiver decide each bit?", [
  On-off keying (OOK) sends a 10 kHz carrier for a one and suppresses it for a zero. Binary frequency-shift keying (BFSK) sends 10 kHz for a one and 15 kHz for a zero. Both examples use 1 ms bit intervals.
])
= Reconstruct the BFSK decision
At 100 kHz sampling, a bit spans 100 samples. Let $u[n]$ and $v[n]$ be the unit-amplitude references at 10 and 15 kHz, respectively. For received samples $r[n]$, compute
$ d = sum_(n=0)^99 r[n] (u[n] - v[n]). $
Over a single bit interval, the lower tone completes ten cycles and the upper tone completes fifteen. Both waveforms return to their initial phase at the bit boundary.

The two references are orthogonal over this interval. Each has a sum of squared samples of 50. With no noise and perfect alignment, the receiver obtains the following results.
#table(columns: (1fr, 1.4fr, 1.4fr, 1fr), [*Bit*], [*10 kHz sum*], [*15 kHz sum*], [*Decision*],
 [1], [50], [0], [+50],
 [0], [0], [50], [−50])
= Check the timing before measuring errors
The saved models introduce different delays. Align the transmitted sequence to the received one before counting mismatches.
#table(columns: (1.45fr, 1fr, 1fr), [*Model*], [*Delay in bits*], [*Time*],
 [OOK without shaping], [1], [1 ms],
 [OOK with transmit and receive filters], [6], [6 ms],
 [BFSK], [1], [1 ms])
= Separate filtering delay from bit errors
When the filter pair is enabled, shift the reference by six bits before comparing it with the detector output. Carrying the one-bit delay from the unfiltered case into this run would compare data five bits apart.

The filtered OOK run with a roll-off factor of one recorded zero errors over 9,995 compared bits. A finite error-free run cannot establish an error probability of zero.
#note("05a", [Figure 16 and Table 5.], [The decision values above come from ideal sinusoidal sums. Noise, frequency offset and timing errors change the correlator outputs.])
#pagebreak()
#topic("05b", "What does a 5 dB setting mean?", [
  Quadrature phase-shift keying (QPSK) carries two bits per symbol. The same numerical setting in the additive white Gaussian noise (AWGN) block gives different noise levels depending on whether the reference is a bit or a symbol.
])
#grid(columns: (1fr, 1fr), gutter: 12pt,
  image("../reports/Lab05b/assets/qpsk-const5.png", width: 100%),
  image("../reports/Lab05b/assets/qpsk-const10.png", width: 100%))
#text(size: 10.5pt, style: "italic")[Fig. 5. QPSK constellations at $E_b\/N_0$ of 5 dB (left) and 10 dB (right). At the higher setting, received points cluster more closely around the four reference positions.]
= Convert energy per symbol to energy per bit
With two bits per symbol, $E_s=2E_b$. A setting of 5 dB per symbol corresponds to
$ (E_b\/N_0)_"dB" = 5 - 10 log_10(2) approx 1.99 "dB". $
#table(columns: (1.25fr, 0.7fr, 1fr, 1fr),
 [*AWGN setting*], [*Errors*], [*Bits checked*], [*Bit error rate*],
 [$E_b\/N_0 = 5 "dB"$], [100], [17,991], [0.005558],
 [$E_s\/N_0 = 5 "dB"$], [100], [2,732], [0.03660])
Each run stopped at 100 errors. The shorter second run reached that count sooner because the energy per bit was lower relative to the noise. Keep the energy convention fixed when comparing modulation schemes.
#note("05b", [Table 3 and the constellation plots.], [The saved QPSK model starts in bit-energy mode. Select symbol-energy mode and enter 5 dB for the second case.])
#pagebreak()
#topic("06", "How many bits does Huffman coding save?", [
  The recorded source message is 0100010000. Under the independent source model, a one occurs with probability 0.2. Larger blocks let a prefix code assign short codewords to more common patterns.
])
#labpic("06", "11-m2-tree", 181pt, [Fig. 6. The order-two Huffman tree. Each leaf gives a two-bit source block and its probability. Following the branch labels from the root gives its codeword.])
= Encode the same ten source bits twice
#table(columns: (0.6fr, 1.65fr, 1.45fr, 0.65fr),
 [*Order*], [*Input blocks*], [*Codewords*], [*Bits*],
 [2], [01 00 01 00 00], [100 0 100 0 0], [9],
 [3], [010 001 000 000], [101 110 0 0], [8])
The order-three example appends two zeros before encoding. The receiver needs the original length to trim the decoded sequence. The counts exclude the cost of sending that length and the dictionary.
= Compare with the source model
For block size $m$, the expected coded bits per source bit equal the probability-weighted codeword length divided by $m$.
$ R_m = 1/m sum_i p_i ell_i, quad R_2 = 1.56/2 = 0.780, quad R_3 = 2.184/3 = 0.728. $
The observed rates, 0.9 and 0.8, reflect just one short message. The Python check also encodes and decodes all 1,024 ten-bit inputs for each dictionary.
#note("06", [Second- and third-order coding examples.], [The check uses the report’s two dictionaries. Other valid ways of resolving equal probabilities may assign different codewords.])
#pagebreak()
#topic("07", "How do the two BPSK links compare?", [
  Two binary phase-shift keying (BPSK) links carry 1,000 information bits per second. A rate-1/2 convolutional encoder sends two coded bits for each information bit. The second link sends the same information rate without coding.
])
#photo("HinhAnhBaoCao/Bai7/convolutional-viterbi-alignment-scope.png", 206pt, [Fig. 7. The separate alignment experiment shows the source, encoded stream and decoded data. The coded branch in the error-rate experiment compensates for ten bits of receive delay.])
= Divide by the number of bits actually compared
Each simulated run lasts 50 s. After delay compensation, the coded and uncoded comparisons contain 49,991 and 50,001 bits, respectively.
#table(columns: (1fr, 1fr, 1.1fr, 1.1fr, 1.2fr), inset: 4.5pt, align: (left, right, right, right, right),
 [*Setting*], [*Coded errors*], [*Coded BER*], [*Uncoded errors*], [*Uncoded BER*],
 [0 dB], [1,708], [0.03417], [4,060], [0.08120],
 [2 dB], [135], [0.002701], [1,917], [0.03834],
 [4 dB], [5], [0.0001000], [673], [0.01346],
 [6 dB], [0], [0], [133], [0.002660],
 [8 dB], [0], [0], [12], [0.0002400],
 [10 dB], [0], [0], [0], [0])
= Interpret the channel settings
Both AWGN blocks use the same $E_b\/N_0$ setting per modulator input bit. At 4 dB the coded link recorded fewer errors, but it used twice as many channel bits. A comparison at equal energy per information bit would need a code-rate adjustment. Zero counts apply only to these finite runs.
#note("07", [Table 4, error counts before rounding.], [The saved model has both channels set to 10 dB. Change both settings together when repeating the sweep.])
