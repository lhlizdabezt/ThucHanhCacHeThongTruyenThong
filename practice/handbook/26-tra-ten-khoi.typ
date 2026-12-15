#import "ten-khoi.typ": bang-ten-khoi

= Tra tên khối Simulink theo chức năng <tra-ten-khoi>

Gõ tên tiếng Anh ở cột giữa khi thêm khối. `Sine Wave2` và `Product1` là nhãn của từng bản trong mô hình. Trong chỉ dẫn nối dây, `Product1/2` là cổng vào số 2 của khối mang nhãn `Product1`.

== Nguồn tín hiệu và phép toán

Trong mạch AM, tạo *dao động nội* bằng một `Sine Wave` riêng và nối vào cổng 2 của bộ nhân thu (`Product`). Tín hiệu AM tới cổng 1. Với thu đồng bộ, dùng cùng tần số và pha với sóng mang phát, còn biên độ lấy theo đề.

#bang-ten-khoi((
  "Sine Wave", "Constant", "Pulse Generator", "Bernoulli Binary Generator", "Repeating Sequence",
  "Repeating Sequence Stair", "Add", "Sum", "Subtract", "Product", "Gain", "Divide",
), [Tên khối nguồn và các phép toán dùng khi dựng mạch])

#pagebreak(weak: true)
== Đạo hàm, lọc và điều chỉnh nhịp

`Digital Filter Design` là tên khối của bộ lọc số trong DSP System Toolbox › Filtering › Filter Designs. Nhấp đúp khối sẽ mở trình thiết kế mang tên *Filter Designer*. `Analog Filter Design` là khối lọc tương tự trong cùng nhóm. Khi nhìn trường tần số, kiểm tra chữ `Hz` hoặc `rad/s` trước khi nhập. [17]–[19]

#bang-ten-khoi((
  "Derivative", "Discrete Transfer Fcn", "Math Function", "Mean",
  "Digital Filter Design", "Analog Filter Design", "Raised Cosine Transmit Filter",
  "Raised Cosine Receive Filter", "Sample and Hold", "Zero-Order Hold", "Rate Transition", "Delay",
), [Tên khối dùng trong thu FM, tạo dạng xung và lấy mẫu])

#pagebreak(weak: true)
== PCM và TDM

Trên sơ đồ ghép PCM–TDM, *khung* là một véc-tơ chứa từ mã của nhiều luồng. `Vector Concatenate` ghép các véc-tơ theo thứ tự, `Unbuffer` đưa chúng lên dây bit, `Buffer` gom lại đủ số bit và `Multiport Selector` tách từng nhóm về đúng nhánh. Với ghép mẫu TDM ở Đề mẫu 1, `Switch` chọn giữa hai điện áp đã giữ mẫu.

#bang-ten-khoi((
  "Uniform Encoder", "Integer to Bit Converter", "Vector Concatenate", "Unbuffer",
  "Buffer", "Multiport Selector", "Bit to Integer Converter", "Uniform Decoder", "Switch",
), [Tên khối trên tuyến mã hóa, ghép và giải mã PCM–TDM])

#pagebreak(weak: true)
== Điều biến dải qua, dải gốc và quyết định

Ở QPSK, hai nhánh đồng pha và vuông pha lấy từ `Complex to Real-Imag`. Tại thu, hai đầu ra `Integrate and Dump` đi vào đúng cổng thực và ảo của `Real-Imag to Complex`. Hai tên cuối gần giống nhau, vì vậy hãy đọc theo chiều biến đổi từ tên khối.

#bang-ten-khoi((
  "FM Modulator Passband", "BPSK Modulator Baseband", "BPSK Demodulator Baseband",
  "QPSK Modulator Baseband", "QPSK Demodulator Baseband", "Complex to Real-Imag",
  "Real-Imag to Complex", "Integrate and Dump", "Relay",
), [Tên khối điều biến, giải điều biến và quyết định bit])

#pagebreak(weak: true)
== Kênh, mã sửa sai và quan sát

Trong phép đo BER, `Error Rate Calculation` đọc dãy phát và dãy thu đã căn theo cùng nhịp. Ở mô hình chỉ cần vẽ dạng sóng hoặc phổ, dành `Scope` hoặc `Spectrum Analyzer` cho các dây được yêu cầu. Bài Huffman dùng các hàm `huffmandict`, `huffmanenco` và `huffmandeco` trong MATLAB theo Bài 6.

#bang-ten-khoi((
  "AWGN Channel", "Binary Symmetric Channel", "Binary Linear Encoder", "Binary Linear Decoder",
  "Convolutional Encoder", "Viterbi Decoder", "Find Delay", "Error Rate Calculation",
  "Scope", "Spectrum Analyzer", "Constellation Diagram", "Probe", "Display",
), [Tên khối kênh, sửa sai, đếm lỗi và đo tín hiệu])

#metadata(none) <tra-ten-khoi-cuoi>
