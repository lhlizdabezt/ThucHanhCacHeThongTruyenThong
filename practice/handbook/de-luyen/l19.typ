#import "../config.typ": practice-standalone, paper-head, answer-lines, answer-grid

#let title = [OOK · Giải điều chế và căn trễ thu]
#let questions = [
  Tín hiệu nhị phân có $R_b=2$ kbit/s. Hai sóng mang sin đồng bộ có biên độ 1 V, $f_c=16$ kHz và pha 0. Lấy mẫu ở $f_s=160$ kHz. Khi vẽ theo đề, dùng đoạn bit `0110`.

  + *(5 điểm)* Dựng bộ phát và bộ thu OOK theo Hình 5.5. Chọn bộ lọc sau bộ nhân thu, ghi các trường nhập của nguồn, sóng mang, Relay và Zero-Order Hold. Nối đủ sáu vệt Scope thu và các cổng để kiểm tra BER.
  + *(2 điểm)* Tính $T_b$ và số chu kỳ sóng mang mỗi bit. Viết biểu thức sau bộ nhân thu bằng số cụ thể, suy ra hai mức trước Relay và phác vệt OOK trong bốn khoảng bit đã cho.
  + *(1 điểm)* Với lọc tạo dạng xung có roll-off $r=0","25$, tính băng thông dải gốc, dải qua và hai mép phổ dương.
  + *(2 điểm)* Đề giả định lượt chạy không nhiễu có `Receive delay = 0`. `Find Delay` báo 1 trong khi bộ đếm so sánh 1.000 bit và ghi 500 lỗi. Tính BER đang hiển thị, đổi tham số nào rồi kiểm tra hai vệt nào?
]

#let paper = [
  #paper-head("L19", title)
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
