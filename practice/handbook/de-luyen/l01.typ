#import "../config.typ": practice-standalone, paper-head, answer-lines

#let title = [AM hai dải biên và dải biên đơn]
#let questions = [
  Cho $m(t)=2cos(2 pi times 300 t)$ V và sóng mang $c(t)=cos(2 pi times 6000t)$, hệ số dịch mức $C=4$ V. Dùng $f_s=60$ kHz.

  + *(5 điểm)* Xây dựng mô hình DSB-FC có khôi phục bằng nhân đồng bộ. Chọn bộ lọc thông thấp FIR Hamming bậc 30, tần số cắt 450 Hz. Ghi cài đặt nguồn, cách khử DC, hệ số khôi phục biên độ và năm vệt Scope.
  + *(2 điểm)* Tính độ sâu điều chế, hai giá trị biên đường bao và khai triển tín hiệu phát. Ghi các vạch tần số và hệ số biên độ.
  + *(2 điểm)* Khai triển tín hiệu sau nhân lại với sóng mang đơn vị, liệt kê các thành phần lọc giữ và loại.
  + *(1 điểm)* Nếu chuyển sang DSB-SC rồi giữ biên trên để làm SSB, cần đổi/bỏ khối nào và giữ vạch nào?
]

#let paper = [
  #paper-head("L01", title)
  #questions

  #answer-lines(9)
]

#show: practice-standalone
#paper
