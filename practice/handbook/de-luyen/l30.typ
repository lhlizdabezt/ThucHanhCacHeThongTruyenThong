#import "../config.typ": answer-grid, answer-lines, paper-head, practice-standalone

#let title = [Mã chập ba ngõ ra và bit đuôi]
#let questions = [
  Dùng mã chập $(n,k,K)=(3,1,4)$ với $G_1(x)=1+x+x^3$, $G_2(x)=1+x^2$, $G_3(x)=x$. Thanh ghi khởi tạo 0. Tốc độ nguồn 12 bit/s. Tin `01101` nối thêm ba bit 0 để đưa thanh ghi về 0.

  + *(5 điểm)* Vẽ sơ đồ lấy nhánh, đổi ba đa thức sang số bát phân. Dựng nguồn lặp, bộ đổi nhịp, bộ mã và dây nối tiếp, ghi đủ thông số từng khối cùng hai cổng Scope.
  + *(2 điểm)* Lập bảng tám bước, gồm bit vào, trạng thái trước, ba bit ra và trạng thái sau. Chép riêng mã của tin và mã của ba bit đuôi.
  + *(2 điểm)* Tính tốc độ mã, thời gian bit tin, thời gian bit mã và thời gian phát cả đoạn. Vẽ hai vệt trên cùng mốc.
  + *(1 điểm)* Nếu thêm giải mã Viterbi truy hồi 10, nêu nơi gom lại các bit mã, tham số trellis và cách kiểm tra trễ khi dùng cùng sơ đồ nối tiếp rồi gom lại.
]

#let paper = [
  #paper-head("L30", title)
  #questions

  #answer-lines(7)
  #answer-grid(columns: 24)
  #v(4pt)
  #answer-grid(columns: 24)
]

#show: practice-standalone
#paper
