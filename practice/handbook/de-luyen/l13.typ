#import "../config.typ": practice-standalone, paper-head, answer-lines, answer-grid

#let title = [AM DSB-SC qua kênh AWGN]
#let questions = [
  Cho $m(t)=2sin(2 pi times 400t)$ V, $c(t)=sin(2 pi times 6000t)$ V và $f_s=60$ kHz. Kênh AWGN có phương sai $0","20$ V². Lọc thu FIR thông thấp Hamming bậc 30, tần số cắt 600 Hz.

  + *(5 điểm)* Dựng mạch điều chế và thu đồng bộ qua AWGN. Bố trí hai nhánh đo công suất trước và ngay sau kênh và hai nhóm Scope theo Bài 2. Ghi cách đặt kênh, bộ lọc và các đầu dây đo.
  + *(2 điểm)* Khai triển tín hiệu phát và tính công suất bình phương trung bình tín hiệu. Tính SNR lý thuyết ở ngõ ra kênh theo tỷ số và dB.
  + *(2 điểm)* Giả sử hai Display chỉ $1","000$ và $1","196$ V². Nêu ý nghĩa từng số, ước lượng công suất nhiễu và SNR đo. Vẽ hoặc mô tả phổ tại đầu vào kênh và sau lọc thu.
  + *(1 điểm)* Trong một bản sao, sinh viên nối nhầm cả hai Display về đầu ra kênh. Nêu dấu hiệu và cách nối lại để có thể ước lượng công suất nhiễu.
]

#let paper = [
  #paper-head("L13", title)
  #questions

  #answer-lines(12)
  #v(5pt)
  #answer-grid()
]

#show: practice-standalone
#paper
