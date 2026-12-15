#import "config.typ": ink
#import "tap-de.typ": papers
#import "ten-khoi.typ": doi-chieu-khoi

#let khoi-theo-de = (
  ("Sine Wave", "Constant", "Add", "Product", "Digital Filter Design", "Subtract", "Gain", "Scope"),
  ("Sine Wave", "FM Modulator Passband", "Scope"),
  ("Sine Wave", "Sample and Hold", "Pulse Generator", "Switch", "Analog Filter Design", "Scope"),
  ("Sample and Hold", "Uniform Encoder", "Vector Concatenate", "Unbuffer", "Buffer", "Multiport Selector", "Uniform Decoder"),
  ("Repeating Sequence Stair", "Product", "Digital Filter Design", "Relay", "Zero-Order Hold", "BPSK Modulator Baseband", "Integrate and Dump"),
  ("Constant", "Add", "Product", "Integrate and Dump", "Relay", "Zero-Order Hold"),
  ("QPSK Modulator Baseband", "Complex to Real-Imag", "Integrate and Dump", "Real-Imag to Complex", "QPSK Demodulator Baseband", "AWGN Channel"),
  (),
  ("Buffer", "Binary Linear Encoder", "Binary Symmetric Channel", "Binary Linear Decoder", "Unbuffer", "Find Delay"),
  ("Repeating Sequence", "Rate Transition", "Convolutional Encoder", "Unbuffer", "Viterbi Decoder", "Error Rate Calculation"),
  ("Sine Wave", "Product", "Digital Filter Design", "Scope", "Spectrum Analyzer"),
  ("Sine Wave", "Product", "Digital Filter Design", "Spectrum Analyzer"),
  ("Product", "AWGN Channel", "Math Function", "Mean", "Display", "Digital Filter Design"),
  ("Sine Wave", "Gain", "FM Modulator Passband", "Derivative", "Sample and Hold", "Digital Filter Design", "Divide"),
  ("Constant", "Uniform Encoder", "Integer to Bit Converter", "Bit to Integer Converter", "Uniform Decoder"),
  ("Sine Wave", "Pulse Generator", "Sample and Hold", "Uniform Encoder", "Uniform Decoder", "Probe"),
  ("Uniform Encoder", "Vector Concatenate", "Unbuffer", "Buffer", "Multiport Selector", "Uniform Decoder"),
  ("Unbuffer", "Buffer", "Vector Concatenate", "Multiport Selector", "Analog Filter Design"),
  ("Product", "Digital Filter Design", "Relay", "Zero-Order Hold", "Find Delay", "Error Rate Calculation"),
  ("Constant", "Add", "Gain", "Product", "Integrate and Dump", "Relay"),
  ("BPSK Modulator Baseband", "Complex to Real-Imag", "Integrate and Dump", "Real-Imag to Complex", "BPSK Demodulator Baseband"),
  ("QPSK Modulator Baseband", "Complex to Real-Imag", "Integrate and Dump", "Real-Imag to Complex", "QPSK Demodulator Baseband", "AWGN Channel"),
  (),
  (),
  ("Binary Linear Encoder", "Binary Symmetric Channel", "Binary Linear Decoder", "Find Delay", "Error Rate Calculation"),
  ("Repeating Sequence", "Rate Transition", "Convolutional Encoder", "Unbuffer", "Buffer", "Viterbi Decoder"),
  ("Bernoulli Binary Generator", "AWGN Channel", "Digital Filter Design", "Relay", "Error Rate Calculation"),
  ("Sine Wave", "Product", "AWGN Channel", "Integrate and Dump", "Relay", "Error Rate Calculation"),
  ("Uniform Encoder", "Vector Concatenate", "Unbuffer", "Buffer", "Multiport Selector", "Bit to Integer Converter", "Probe"),
  ("Repeating Sequence", "Rate Transition", "Relay", "Convolutional Encoder", "Unbuffer", "Viterbi Decoder"),
)

#let nhac-de(code) = {
  let index = int(code) - 1
  let (_, questions, _) = papers.at(index)
  let names = khoi-theo-de.at(index)
  let destination = label("de-l" + code)
  block(width: 100%, inset: 8pt, fill: luma(97%), stroke: 0.5pt + luma(60%), breakable: false)[
    #set text(size: 11.5pt)
    #set par(leading: 0.40em, spacing: 0.50em)
    #set enum(spacing: 0.26em)
    #align(left)[*Dữ kiện và yêu cầu* #h(1fr) #context link(destination)[Đề trắng · trang #locate(destination).page()]]
    #parbreak()
    #questions
    #if names.len() > 0 { doi-chieu-khoi(trong: true, ..names) }
  ]
}

#let duong-tin-hieu(..steps) = {
  let nodes = steps.pos()
  let columns = range(2 * nodes.len() - 1).map(i => if calc.even(i) { 1fr } else { auto })
  grid(
    columns: columns,
    column-gutter: 4pt,
    align: center + horizon,
    ..range(columns.len()).map(i => if calc.even(i) {
      block(width: 100%, inset: (x: 3.5pt, y: 5pt), stroke: 0.5pt + ink, fill: luma(97%))[
        #set par(first-line-indent: 0pt, justify: false, leading: 0.30em)
        #set text(size: 11pt)
        #nodes.at(calc.div-euclid(i, 2))
      ]
    } else { [→] }),
  )
}

#let nguon-bit-thu(levels, step, group: false) = [
  Khi cần tạo đúng đoạn bit của đề trên Scope, thay nguồn Bernoulli bằng `Repeating Sequence Stair`.
  Nhập `Vector of output values` là #raw(levels), `Sample time` là #raw(step) s, kiểu dữ liệu `double`.
  #if group [
    Nối qua `Buffer` cỡ 2, chồng lấp 0, rồi đưa khung vào bộ điều biến.
    Xem bit phát từ ngõ khung này qua `Unbuffer` riêng và bỏ khung khởi tạo khi đọc dạng sóng.
  ] else [
    Nối ngõ ra vào đúng cổng đã nhận nguồn Bernoulli. Đọc một lượt đầu của chuỗi và bỏ đoạn quá độ đầu bộ thu.
  ]
  Dùng nguồn Bernoulli cho lượt đo BER và căn trễ trên dãy đủ dài.
]
