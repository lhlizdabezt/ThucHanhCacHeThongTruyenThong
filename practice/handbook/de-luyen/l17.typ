#import "../config.typ": practice-standalone, paper-head, answer-lines, answer-grid

#let title = [PCM–TDM hai luồng có số bit khác nhau]
#let questions = [
  Ghép hai nguồn sin biên độ 1 V, pha đầu 0. Tần số luồng 1 và luồng 2 lần lượt là 2 kHz và 4 kHz. Cả hai lấy mẫu 12 kHz và lượng tử đều trong miền $[-1;1]$ V. Luồng 1 dùng 16 mức và luồng 2 dùng 128 mức. Từ mã không dấu, MSB trước. Mỗi khung ghép một từ của luồng 1 rồi một từ của luồng 2.

  + *(5 điểm)* Dựng bộ phát và thu. Ghi cấu hình các bộ mã hóa, ghép, nối tiếp hóa, gom khung, tách, giải mã và lọc. Ghi số tín hiệu cần quan sát trên Scope ghép và hai Scope thu.
  + *(2 điểm)* Tính số bit mỗi từ, tốc độ riêng, tốc độ tổng, chu kỳ bit chung và thời gian từng khe.
  + *(2 điểm)* Xét mẫu cùng thời điểm $t=1/12000$ s. Tính hai điện áp, tìm hai từ mã, viết khung trên dây và xác định mốc chuyển khe trên trục thời gian bắt đầu từ 0 của khung này.
  + *(1 điểm)* Giải thích vì sao không chia khung thành hai nửa bằng nhau. Dùng tên các khối và vị trí trong khung để mô tả cách tách đúng.
]

#let paper = [
  #paper-head("L17", title)
  #questions

  #answer-lines(9)
  #v(5pt)
  #answer-grid()
]

#show: practice-standalone
#paper
