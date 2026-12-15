#import "../config.typ": practice-standalone, paper-head, answer-lines, answer-grid

#let title = [Mã chập và đối chiếu hiệu năng]
#let questions = [
  Dùng mã chập $(7_8,5_8)$, $K=3$, ban đầu hai thanh ghi ở `00`. Mã hóa tin `100110` ở 20 bit/s. Chế độ liên tục, chỉ xét sáu bit tin đã cho.

  + *(4 điểm)* Dựng mô hình phát và giải mã Viterbi như Bài 7. Ghi nguồn, trellis, tốc độ, thời gian chạy và các vệt Scope. Nêu giới hạn khi quan sát ngõ thu Viterbi ngay trong đoạn sáu bit đầu.
  + *(3 điểm)* Lập bảng chuyển trạng thái cho từng bit, viết dãy mã và ghi độ dài một bit mã. Vẽ hai vệt nguồn và mã trên cùng mốc thời gian.
  + *(3 điểm)* Nêu các khối của hai nhánh đo BER BPSK có và không mã. Sau khi bù trễ, nhánh có mã ghi 7/9.990 lỗi/bit, nhánh không mã ghi 125/10.000. Tính BER và giải thích cái giá về tốc độ trên kênh.
]

#let paper = [
  #paper-head("L10", title)
  #questions

  #answer-lines(4)
  #v(5pt)
  #answer-grid()
  #v(4pt)
  #answer-grid()
]

#show: practice-standalone
#paper
