#import "../config.typ": practice-standalone, paper-head, answer-lines, answer-grid

#let title = [BFSK, tích lũy và băng thông]
#let questions = [
  Cho bit 1 dùng 12 kHz và bit 0 dùng 18 kHz. Hai sóng mang dạng sin, biên độ 1 V, pha 0. Chọn $R_b=2$ kbit/s, $f_s=240$ kHz, chuỗi `1010` và roll-off $0","5$.

  + *(5 điểm)* Dựng hai nhánh phát, hai nhánh tương quan ở thu, khối trừ và quyết định. Ghi tham số nguồn, lấy mẫu tích lũy, ngưỡng và các vệt Scope.
  + *(2 điểm)* Tính $T_b$, số chu kỳ mỗi sóng mang và tổng ở hai bộ tích lũy với từng bit. Giải thích vì sao nhánh chéo có tổng 0 trong cửa sổ đã chọn.
  + *(2 điểm)* Tính tần số giữa, độ lệch, băng thông dải gốc mỗi nhánh, khoảng mép phổ dương ngoài cùng và băng thông dải qua.
  + *(1 điểm)* Phác dạng vệt BFSK trên hai khoảng bit đầu với trục thời gian và biên độ.
]

#let paper = [
  #paper-head("L06", title)
  #questions

  #answer-lines(4)
  #v(5pt)
  #answer-grid()
]

#show: practice-standalone
#paper
