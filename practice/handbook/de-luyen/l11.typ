#import "../config.typ": practice-standalone, paper-head, answer-lines, answer-grid

#let title = [Thu kết hợp AM DSB-SC]
#let questions = [
  Cho $m(t)=2sin(2 pi times 750t)$ V và $c(t)=1","5sin(2 pi times 9000t)$ V. Dùng $f_s=90$ kHz. Dao động nội phía thu có biên độ 1 V.

  + *(5 điểm)* Dựng mô hình điều chế và thu đồng bộ theo Bài 2. Lọc thu FIR thông thấp cửa sổ Hamming, bậc 30, tần số cắt 1,5 kHz. Ghi các tham số nguồn và nối đủ các vệt quan sát thông tin, sóng mang, tín hiệu phát, sau nhân thu và sau lọc.
  + *(2 điểm)* Khai triển tín hiệu phát, vẽ phổ biên độ một phía, ghi tần số và biên độ đỉnh từng thành phần.
  + *(2 điểm)* Thay số vào biểu thức sau khi nhân thu. Chỉ ra các vạch được giữ hoặc suy giảm và hệ số nhân để phục hồi biên độ thông tin theo lọc lý tưởng.
  + *(1 điểm)* Nếu dao động nội đúng tần số nhưng lệch pha $pi/2$ rad so với sóng mang, giải thích vì sao tín hiệu 750 Hz có thể biến mất sau lọc và chỉ cách sửa.
]

#let paper = [
  #paper-head("L11", title)
  #questions

  #answer-lines(13)
  #v(5pt)
  #answer-grid()
]

#show: practice-standalone
#paper
