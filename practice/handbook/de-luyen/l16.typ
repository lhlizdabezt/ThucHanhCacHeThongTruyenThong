#import "../config.typ": practice-standalone, paper-head, answer-lines, answer-grid

#let title = [PCM tín hiệu sin và đo thời gian bit]
#let questions = [
  Một nguồn sin có tần số 4 kHz, biên độ 0,8 V, pha đầu 0. Lấy mẫu 48 kHz và mã hóa PCM không dấu 16 mức trong miền $[-1;1]$ V, MSB trước. Khôi phục điện áp từ chuỗi bit.

  + *(5 điểm)* Dựng một mô hình PCM từ nguồn tới bộ lọc đầu thu. Nêu tham số từng khối và các ngõ cần xem trên Scope. Chọn bậc và tần số biên bộ lọc thông thấp để giữ sin 4 kHz.
  + *(2 điểm)* Tính chu kỳ lấy mẫu, số mẫu mỗi chu kỳ sin, số bit mỗi từ, bước lượng tử và tốc độ bit. Đặt `Probe` một lần trước và một lần sau `Unbuffer`, ghi kết quả dự kiến.
  + *(2 điểm)* Tính bốn mẫu liên tiếp từ $t=0$, tìm mã nguyên và từ mã từng mẫu. Vẽ đường giữ mẫu của bốn mẫu trên hệ trục có đơn vị.
  + *(1 điểm)* Nhận xét tần số, biên độ và pha của tín hiệu sau giải mã và lọc so với nguồn.
]

#let paper = [
  #paper-head("L16", title)
  #questions

  #answer-lines(9)
  #v(5pt)
  #scale(x: 100%, y: 140%, reflow: true, answer-grid())
]

#show: practice-standalone
#paper
