#import "../config.typ": practice-standalone, paper-head, answer-lines, answer-grid

#let title = [AM SSB chọn biên trên]
#let questions = [
  Cho $m(t)=2cos(2 pi times 1250t)$ V, $c(t)=cos(2 pi times 12000t)$ V và $f_s=120$ kHz. Dao động nội phía thu sao cùng sóng mang. Chọn FIR Hamming bậc 200 để tách biên và FIR Hamming bậc 30, tần số cắt 2,5 kHz để thu.

  + *(5 điểm)* Dựng mạch SSB giữ biên trên bằng các khối của Bài 2. Ghi tham số các nguồn, loại và trị số tần số cắt của hai bộ lọc. Nối bốn điểm đo phổ và nối Scope so sánh nguồn với tín hiệu thu.
  + *(2 điểm)* Khai triển tín hiệu DSB-SC và tín hiệu biên trên lý tưởng. Vẽ phổ một phía tại đầu vào và đầu ra bộ lọc chọn biên.
  + *(2 điểm)* Tính biểu thức sau nhân thu, tần số và biên độ đỉnh còn lại sau lọc lý tưởng. Cho biết hệ số khuếch đại cần để khôi phục biên độ nguồn.
  + *(1 điểm)* Nếu đề giao biên dưới, đổi bộ lọc chọn biên thế nào? Ghi vạch phát và vạch cao tần sau nhân ở trường hợp đã đổi.
]

#let paper = [
  #paper-head("L12", title)
  #questions

  #answer-lines(9)
  #v(5pt)
  #answer-grid()
  #v(5pt)
  #answer-grid()
]

#show: practice-standalone
#paper
