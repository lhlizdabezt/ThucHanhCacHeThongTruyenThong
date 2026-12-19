# Lab06: Huffman source coding

Build prefix codes, check decoding, and compare first-, second-, and third-order sources.

[Read the report](../../pdf/Lab06.pdf).

The report compares second- and third-order Huffman coding on the same recorded 10-bit message. Run [replay_huffman_example.m](replay_huffman_example.m) in MATLAB with Communications Toolbox to reproduce the 9-bit and 8-bit encodings and check all 2,048 round trips across the two source extensions. The [course scripts](../../MATLAB_SImulink_Files/Bai6/) draw fresh samples on each run. They use 10 source bits for order 2 and 15 source bits for order 3. The order-3 course script follows the lecture symbol order.

[English results, page 7](../../guide/Communication-Lab-Results.pdf#page=7) · [Check the calculations](../../guide/)

For the recorded message 0100010000, grouping in pairs gives nine encoded bits. Grouping in triples gives eight encoded bits after padding the input with two zeros. Both comparisons exclude dictionary and length overhead.

Build the editable source with Typst and the fonts named in the report. Run the following command from the repository root.

```powershell
typst compile --root . reports/Lab06/main.typ Lab06.pdf
```
