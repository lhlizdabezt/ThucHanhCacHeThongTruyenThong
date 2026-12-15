#import "../config.typ": practice-standalone, paper-head, answer-lines, answer-grid

#let title = [OOK, đối chiếu với BPSK]
#let questions = [
  Dùng nguồn bit `1010` ở 1 kbit/s, sóng mang biên độ 1 V, 10 kHz, lấy mẫu ở 100 kHz. Sóng mang phát/thu cùng pha và cùng dạng sin. Nếu đo băng thông, dùng hệ số roll-off $r=0","5$.

  + *(5 điểm)* Dựng mô hình OOK theo Bài 5. Ghi khối lọc thông thấp, ngưỡng Relay, nhịp lấy quyết định và tối thiểu sáu vệt tại Scope thu.
  + *(2 điểm)* Viết biểu thức OOK sau bộ nhân thu. Điền mức trước quyết định khi bit 1 và 0. Tính số chu kỳ sóng mang trong một bit.
  + *(2 điểm)* Với BPSK quy ước bit 1 có pha 0, bit 0 có pha $pi$, nêu cách đổi mức và đặt $N$ của Integrate and Dump. Tính quyết định lý tưởng.
  + *(1 điểm)* Tính dải gốc và hai mép phổ dương danh định của OOK và BPSK.
]

#let paper = [
  #paper-head("L05", title)
  #questions

  #answer-lines(4)
  #v(5pt)
  #answer-grid()
]

#show: practice-standalone
#paper
