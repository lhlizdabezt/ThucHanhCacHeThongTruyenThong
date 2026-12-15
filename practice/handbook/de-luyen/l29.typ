#import "../config.typ": answer-grid, answer-lines, paper-head, practice-standalone

#let title = [PCM–TDM ba luồng có kích thước khác nhau]
#let questions = [
  Ba nguồn sin 1 V pha 0. Luồng 1, 2 và 3 có tần số 1, 2 và 3 kHz, lượng tử đều lần lượt 16, 32 và 256 mức trong miền $[-1;1]$ V. Cả ba lấy mẫu ở 8 kHz. Phát từ mã không dấu, MSB trước. Thứ tự ghép là 2–3–1.

  + *(5 điểm)* Dựng mạch. Ghi đầy đủ cỡ từ mã, các ngõ Vector Concatenate, Buffer thu, chỉ số tách, bộ giải lượng tử và các Scope cần thiết.
  + *(2 điểm)* Tính tốc độ từng luồng, tốc độ dây ghép, chu kỳ bit chung, chu kỳ khung và các mốc đổi khe.
  + *(2 điểm)* Ở $t=1/8000$ s, tính điện áp từng nguồn, chỉ số khoảng lượng tử và từ mã. Viết một khung đầy đủ, vẽ mức bit dưới từng khe.
  + *(1 điểm)* Chỉ định vị trí cắm `Probe` để xác nhận tốc độ đường ghép. Nếu bộ chọn trả đúng độ dài nhưng hai tín hiệu thu bị đổi vị trí, kiểm tra hai nhóm kết nối nào?
]

#let paper = [
  #paper-head("L29", title)
  #questions

  #answer-lines(8)
  #v(5pt)
  #answer-grid(columns: 17)
]

#show: practice-standalone
#paper
