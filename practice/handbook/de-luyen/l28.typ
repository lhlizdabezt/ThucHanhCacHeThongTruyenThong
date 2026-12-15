#import "../config.typ": answer-grid, answer-lines, paper-head, practice-standalone

#let title = [BFSK đổi thứ tự tần số và đo BER]
#let questions = [
  Cho $R_b=2000$ bit/s, $f_s=240$ kHz, $f_1=18$ kHz ứng với bit 1, $f_0=12$ kHz ứng với bit 0. Hai sóng mang sin pha 0, biên độ 1 V. Xét kênh AWGN, công suất tham chiếu tải 1 Ω.

  + *(5 điểm)* Dựng mạch BFSK theo Hình 5.7. Nêu tên và thông số bốn sóng mang, vị trí AWGN, số mẫu tích lũy, dấu cổng cộng trừ, ngưỡng quyết định và ba Scope.
  + *(2 điểm)* Với kênh sạch, tính các tổng tương quan trên một bit. Vẽ bit và hai tổng cho chuỗi `1 0 1 0`, đánh dấu mốc thời gian theo ms.
  + *(2 điểm)* Với roll-off 0,5, tính băng thông dải gốc, hai mép ngoài dải qua và băng thông dải qua. Tính công suất điền vào AWGN.
  + *(1 điểm)* Tính BER từ số liệu tự luận tại 2 và 6 dB, tương ứng 199 và 35 lỗi trên 2.000 bit mỗi lượt. Giải thích biểu hiện trên Scope khi lấy tổng nhánh bit 0 trừ nhánh bit 1.
]

#let paper = [
  #paper-head("L28", title)
  #questions

  #answer-lines(7)
  #v(5pt)
  #answer-grid()
]

#show: practice-standalone
#paper
