# Communication Laboratory Handbook

[Read the handbook](Communication-Lab-Handbook.pdf) · [Typst source](main.typ) · [Numerical checks](check_handbook.py)

Use page 25 to navigate the practice sets in the full PDF. Pages 26–30 translate Simulink block functions, pages 32–52 cover sampling and model setup, and pages 53–131 work through the modulation and coding examples. Each student-written practice set begins on a separate page. Page 162 is a blank worksheet.

## Run a model

1. In MATLAB R2025b with Simulink, open the [models folder](models/). Use the Communications, DSP System, and Signal Processing toolboxes for the corresponding blocks.
2. Open `Revision_L01_DSBFC.slx` for coherent AM, `DeMau1_TDM.slx` for time-division multiplexing, or `DeMau2_MaChap.slx` for rate-1/3 convolutional coding.
3. Check the source, sample time, and stop time before running. Inspect the Scope after startup. Compare the output with the worked solution on pages 163–167, 87–91, or 129–131, respectively.
4. Run `python practice/handbook/check_handbook.py` from the repository root for independent checks of the AM spectrum, the L29 PCM frame, and the Appendix I encoder sequence. These calculations use only the Python standard library.

## How to check L29

At 8,000 frames per second, channels 1, 2, and 3 contribute 4, 5, and 8 bits apiece. Their transmission order is 2, 3, 1. With no synchronization overhead, 17 bits per frame give 136 kbit/s.

![The receiver splits a 17-bit PCM frame into 5-bit, 8-bit, and 4-bit words](figures/l29-routing-demo.png)

The example frame `11111 11011010 1101` decodes to 31, 218, and 13, respectively. If the output words have the correct sizes but appear on the wrong channels, compare the transmitter concatenation order with the receiver selector indices.

## Practice index

| Source | Topic | Worksheet page | Solution pages |
| --- | --- | ---: | ---: |
| [L01](de-luyen/l01.typ) | Full-carrier AM and coherent recovery | 132 | 163–167 |
| [L02](de-luyen/l02.typ) | FM and demodulation | 133 | 168–170 |
| [L03](de-luyen/l03.typ) | Two-channel TDM with a 2:1 slot ratio | 134 | 171–172 |
| [L04](de-luyen/l04.typ) | Three-channel PCM-TDM with 6-bit words | 135 | 173–174 |
| [L05](de-luyen/l05.typ) | OOK and BPSK comparison | 136 | 175–176 |
| [L06](de-luyen/l06.typ) | BFSK integration and bandwidth | 137 | 177–178 |
| [L07](de-luyen/l07.typ) | QPSK symbols and bit error rate | 138 | 179–180 |
| [L08](de-luyen/l08.typ) | Second- and third-order Huffman codes | 139 | 181–182 |
| [L09](de-luyen/l09.typ) | Block codes and single-bit correction | 140 | 183–184 |
| [L10](de-luyen/l10.typ) | Convolutional coding and bit error rate | 141 | 185–186 |
| [L11](de-luyen/l11.typ) | DSB-SC reception with a phase offset | 142 | 187–188 |
| [L12](de-luyen/l12.typ) | Upper-sideband selection | 143 | 189–190 |
| [L13](de-luyen/l13.typ) | DSB-SC with additive white Gaussian noise | 144 | 191–192 |
| [L14](de-luyen/l14.typ) | FM with a 2 V message | 145 | 193–195 |
| [L15](de-luyen/l15.typ) | Signed and unsigned PCM quantization | 146 | 196–197 |
| [L16](de-luyen/l16.typ) | PCM timing and bit duration | 147 | 198–199 |
| [L17](de-luyen/l17.typ) | Unequal word lengths in two-channel PCM-TDM | 148 | 200–201 |
| [L18](de-luyen/l18.typ) | Frame alignment for three-channel PCM-TDM | 149 | 202–203 |
| [L19](de-luyen/l19.typ) | OOK receiver delay compensation | 150 | 204–206 |
| [L20](de-luyen/l20.typ) | BFSK branch decisions | 151 | 207–209 |
| [L21](de-luyen/l21.typ) | BPSK phase mapping and hard decisions | 152 | 210–211 |
| [L22](de-luyen/l22.typ) | QPSK receive branches and error counts | 153 | 212–214 |
| [L23](de-luyen/l23.typ) | Second-order Huffman coding | 154 | 215–217 |
| [L24](de-luyen/l24.typ) | Third-order Huffman padding and recovery | 155 | 218–220 |
| [L25](de-luyen/l25.typ) | Syndromes on a binary symmetric channel | 156 | 221–222 |
| [L26](de-luyen/l26.typ) | Convolutional generator polynomials | 157 | 223–224 |
| [L27](de-luyen/l27.typ) | OOK with unequal symbol probabilities | 158 | 225–226 |
| [L28](de-luyen/l28.typ) | BFSK tone order and error counts | 159 | 227–228 |
| [L29](de-luyen/l29.typ) | Three-channel PCM-TDM with unequal word lengths | 160 | 229–231 |
| [L30](de-luyen/l30.typ) | Terminating a three-output convolutional encoder | 161 | 232–233 |

## Rebuild

Run `typst compile --root . practice/handbook/main.typ Communication-Lab-Handbook.pdf` from the repository root. The handbook uses Times New Roman, Cambria Math, and the Codly packages pinned in `config.typ`. The printed page numbers below the exercises refer to the full public handbook.

**Are the exercises official exams?** Luong Hai Long prepared the 30 practice sets for individual study. The bibliography identifies the course references. The instructor's exam forms remain outside this edition.
