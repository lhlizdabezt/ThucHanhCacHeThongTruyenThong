#set document(title: "Communication Systems Laboratory | Worked Examples", author: "Luong Hai Long")
#set page(
  paper: "a4",
  margin: (x: 22mm, top: 20mm, bottom: 19mm),
  numbering: "1",
  header: align(right, text(size: 9pt, fill: luma(30%))[Communication Systems Laboratory]),
)
#set text(font: "Times New Roman", size: 11pt, lang: "en", region: "US")
#set par(leading: 0.67em, spacing: 0.82em)
#set heading(numbering: "1")
#show heading.where(level: 1): set text(size: 17pt)
#set table(inset: 6pt, stroke: 0.45pt + luma(75%))
#set figure(gap: 5pt)
#show figure.caption: set text(size: 9pt)

#text(size: 23pt, weight: "bold")[Communication Systems Laboratory]
#v(2pt)
#text(size: 15pt)[Worked Examples]
#v(6pt)
Luong Hai Long \
University of Science, Vietnam National University Ho Chi Minh City \
December 2026

Four worked examples adapted from the student's laboratory study notes. Each
case states the parameters required to reproduce the calculation and identifies
the corresponding submitted lab report. The results are analytical or synthetic.

= Coherent amplitude demodulation

*Setup.* Use $m(t) = 2 cos(2 pi dot 300 t)$ V, a unit-amplitude carrier at
6 kHz, a 4 V offset, and a 60 kHz sample rate. Add the offset to the message
before the transmit multiplier. Feed the same unit-amplitude carrier to
the receive multiplier so the transmitter and receiver share phase.

*Transmit spectrum.* The modulation index is $2/4 = 0.5$. The envelope
ranges from 2 V to 6 V. The product identity gives

$
  s(t) =
  4 cos(2 pi dot 6000 t) +
  cos(2 pi dot 5700 t) +
  cos(2 pi dot 6300 t).
$

The cosine amplitudes are 4 V at the carrier and 1 V at each sideband.
For a two-sided Fourier spectrum the magnitude at each signed frequency is
half the listed cosine amplitude.

*Receive check.* The second multiplication leaves a 2 V DC term and a
1 V cosine at 300 Hz. It also creates components at 11.7, 12.0, and 12.3
kHz. Use a Hamming-window FIR low-pass filter of order 30 with nominal cutoff
450 Hz, subtract 2 V, then multiply by two. The ideal output is the original
2 V cosine. In the discrete model, compare the settled waveform after
allowing for the filter gain at 300 Hz and the 15-sample (250 µs) group delay.

*Scope traces.* Record the message, carrier, transmitted AM waveform, receive
multiplier output, and low-pass output. Add the reconstructed waveform for
direct comparison with the delayed message.

*Lab report.* #link("https://github.com/lhlizdabezt/ThucHanhCacHeThongTruyenThong/blob/main/pdf/Lab02.pdf")[Lab 02, Amplitude Modulation].

#figure(
  image("../reports/Lab02/assets/native/fc_model.png", width: 90%),
  caption: [The Lab 02 DSB-FC model shows the transmitter, coherent mixer, and receive filter. Set the block parameters to the values in this example before comparing results.],
)

#pagebreak()

= Three-channel PCM-TDM

*Setup.* Sample three 1 V peak sinusoidal inputs at 3, 2, and 1 kHz. Each
channel uses 10 ksample/s and a uniform 64-level quantizer over $[-1, 1]$ V.
Encode each integer as an unsigned word, most significant bit first.
Multiplex channels in the order 1, 2, 3.

For $L=64$ levels, each word has $log_2 L = 6$ bits. For equal-width
quantization bins, the bin width is $(1 - (-1))/64 = 31.25$ mV.

#table(
  columns: (1.65fr, 1fr, 1.35fr),
  table.header([Quantity], [Value], [Calculation]),
  [Sample and frame period], [100 µs], [$1/(10 "kHz")$],
  [Per-channel bit rate], [60 kbit/s], [$6 / (100 "µs")$],
  [Serial link bit rate], [180 kbit/s], [$3 dot 60 "kbit/s"$],
  [Slot duration], [33.333 µs], [$100 "µs" / 3$],
  [Serial bit duration], [5.556 µs], [$100 "µs" / 18$],
)

*Framing check.* Use the three known words `101001`, `001111`, and
`110100`. The transmitted frame is `101001001111110100`. The first,
second, and third slots start at 0, 33.333, and 66.667 µs from the frame
start. Demultiplex six bits at a time and compare all three recovered
words before checking analog recovery.

*Simulink checks.*

1. Compare each PCM encoder and decoder pair using the same peak range,
   word length, and unsigned bit ordering.
2. Probe the three encoder outputs and the combined stream to check ordering.
3. Change one input at a time. If the recovered frequency appears on a
   different channel, trace the slot and selector indices. If the digital
   word is correct and the voltage is wrong, review quantizer scaling and
   saturation settings.

*Lab report.* #link("https://github.com/lhlizdabezt/ThucHanhCacHeThongTruyenThong/blob/main/pdf/Lab04.pdf")[Lab 04, PCM and Time Division Multiplexing].

#figure(
  image("../reports/Lab04/assets/TDM_2CH5_model.png", width: 100%),
  caption: [The two-channel, five-bit Lab 04 source model shows the encoder and decoder arrangement. This example adds a third channel and uses six-bit words.],
)

#pagebreak()

= Coherent binary frequency-shift keying

*Setup.* Assign 12 kHz to bit 1 and 18 kHz to bit 0. Use unit-amplitude
sine waves with zero initial phase. Set the bit rate to 2 kbit/s, the
sample rate to 240 ksample/s, and the input sequence to `1010`.

*Receiver.* Multiply the receive signal by each local carrier. Sum over
the 120 samples in each 0.5 ms bit. Subtract the 18 kHz branch output from
the 12 kHz branch output. With no noise and exact timing, the sign gives
the bit.

#table(
  columns: (0.6fr, 1fr, 1fr, 1fr),
  table.header([Bit], [12 kHz branch], [18 kHz branch], [Difference]),
  [1], [60], [0], [$+60$],
  [0], [0], [60], [$-60$],
)

The 12 kHz and 18 kHz tones complete six and nine cycles per bit,
respectively. The product of the two different tones contains cosines at
6 kHz and 30 kHz, which complete three and fifteen cycles in that same
window. Both sums vanish over the sampling grid. The matched-branch
sum is $120/2 = 60$.

*Bandwidth estimate.* With an assumed raised-cosine pulse shape and
roll-off 0.5, each tone has a one-sided baseband bandwidth of
$(1 + 0.5) (2000) / 2 = 1500$ Hz. The outer positive-frequency edges
are 10.5 and 19.5 kHz. The corresponding passband span is 9 kHz. The
rectangular bit windows used in the correlation check have sidelobes, so
the 9 kHz figure applies to the raised-cosine bandwidth calculation.

*Scope traces.* Record the source bits, both carriers, the keyed waveform,
the two correlator outputs, and the recovered bits. Use integer sample
indices for the integrate-and-dump windows.

*Lab report.* #link("https://github.com/lhlizdabezt/ThucHanhCacHeThongTruyenThong/blob/main/pdf/Lab05a.pdf")[Lab 05a, OOK and BFSK].

#pagebreak()

= Block Huffman source coding

*Setup.* Generate independent binary symbols with $P(1)=0.25$ and encode
the fixed source word `0100010000`. Group bits in twos or threes, most
significant bit first. The three-bit case pads two trailing zero bits.

#table(
  columns: (0.75fr, 1.2fr, 2.45fr),
  table.header([Order], [Groups], [Prefix codewords in group order]),
  [2], [00, 01, 10, 11], [0, 100, 11, 101],
  [3], [000, 001, 010, 100, 011, 101, 110, 111],
       [0, 110, 101, 100, 11110, 11101, 11100, 11111],
)

For order 2, the group sequence `01 00 01 00 00` encodes to
`100010000`. For order 3, the padded group sequence
`010 001 000 000` encodes to `10111000`. Decode one prefix at
a time, restore the fixed-width binary words, and trim to the original
ten source bits.

The binary source entropy is 0.811278 bit per source bit. Weighting each
code length by its group probability gives the expected length.

#table(
  columns: (0.75fr, 1.6fr, 1.7fr, 1fr),
  table.header([Order], [Code bits per group], [Code bits per source bit], [Efficiency]),
  [2], [1.687500], [0.843750], [96.15%],
  [3], [2.468750], [0.822917], [98.59%],
)

*Verification.* Use the same dictionary at both ends and compare the
decoded, trimmed sequence to the original. Equal probabilities can lead
to a different valid assignment of codewords. Compare the expected length
and recovered source bits across dictionaries.

*Lab report.* #link("https://github.com/lhlizdabezt/ThucHanhCacHeThongTruyenThong/blob/main/pdf/Lab06.pdf")[Lab 06, Huffman Source Coding].
