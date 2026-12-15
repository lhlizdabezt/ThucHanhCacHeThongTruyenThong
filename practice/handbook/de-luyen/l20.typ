#import "../config.typ": practice-standalone, paper-head, answer-lines, answer-grid

#let title = [BFSK · Tích lũy theo hai tần số]
#let questions = [
  Sóng sin biên độ 1 V, pha 0. Gán bit 1 cho 9 kHz và bit 0 cho 14 kHz. Nguồn 500 bit/s, nhánh dải qua lấy mẫu ở 140 kHz. Dùng đoạn bit `1001` để vẽ và $r=0","5$ để tính băng thông.

  + *(5 điểm)* Dựng mô hình BFSK theo Hình 5.7. Ghi rõ cách tạo $1-b$, các tham số sóng mang, số mẫu tích lũy, thứ tự lấy hiệu, thiết lập Relay và các nhóm vệt Scope.
  + *(2 điểm)* Tính số chu kỳ của mỗi sóng trong một bit. Viết tích của hai sóng khác tần, suy ra tổng tích lũy lý tưởng và hiệu ở mỗi trường hợp. Vẽ dải qua trong hai bit đầu.
  + *(2 điểm)* Tính tần số giữa, độ lệch từng sóng mang, băng thông dải gốc một nhánh và hai mép ngoài của phổ dương. Từ hai mép suy ra băng thông dải qua.
  + *(1 điểm)* Đề giả định hai chuỗi đã căn trễ, nhưng cả 1.000 bit đều sai trên kênh không nhiễu. Khối trừ hiện lấy tổng 14 kHz trừ tổng 9 kHz. Nêu cách sửa và BER lý tưởng sau sửa.
]

#let paper = [
  #paper-head("L20", title)
  #questions

  #[
    #set block(above: 1pt, below: 1pt)
    #answer-lines(16)
  ]
  #v(6pt)
  #answer-grid()
]

#show: practice-standalone
#paper
