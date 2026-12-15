#import "../config.typ": practice-standalone, paper-head, answer-lines, answer-grid

#let title = [Mã chập đổi đa thức sinh]
#let questions = [
  Mã chập có $k=1$, $n=2$, $K=3$, đa thức $G_1(x)=1+x$, $G_2(x)=1+x+x^2$. Nguồn phát `101011` ở 32 bit/s, sau đó phát hai bit đuôi 0 rồi giữ 0 trong phần còn lại của đoạn quan sát. Ban đầu hai tầng nhớ ở `00`. Phát ngõ của $G_1$ trước $G_2$.

  + *(5,5 điểm)* Dựng bộ phát và bộ thu Viterbi tương tự Hình 7.3. Ghi trellis, cách tạo nguồn, chu kỳ mẫu, khối ghép/tách, chế độ thu quyết định cứng, độ sâu 10 và các vệt cần quan sát.
  + *(2 điểm)* Viết quy tắc XOR và lập bảng tính đủ tám cặp mã, ghi trạng thái trước/sau tại mỗi bước và tốc độ đường bit mã.
  + *(1,5 điểm)* Vẽ trên cùng thang thời gian từ 0 đến $0","25$ s hai đường bit nguồn và bit mã, phân biệt đoạn tin với bit đuôi.
  + *(1 điểm)* Giải thích phải bù trễ ở đâu trước khi so sánh BER. Với sơ đồ có đủ khối như Hình 7.3, nêu mốc cần xem để đối chiếu bit tin đầu tiên.
]

#let paper = [
  #paper-head("L26", title)
  #questions

  #answer-lines(6)
  #v(3pt)
  #answer-grid(columns: 16)
  #v(4pt)
  #answer-grid(columns: 16)
]

#show: practice-standalone
#paper
