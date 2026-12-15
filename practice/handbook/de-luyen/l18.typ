#import "../config.typ": practice-standalone, paper-head, answer-lines, answer-grid

#let title = [PCM–TDM ba luồng và lệch biên khung]
#let questions = [
  Ba nguồn sin biên độ 1 V, pha đầu 0 có tần số luồng 1, 2 và 3 lần lượt là 4,5 kHz, 2,5 kHz và 1,5 kHz. Cả ba lấy mẫu 12 kHz, mã hóa PCM không dấu 8 bit, `Peak = 1`, MSB trước. Bộ ghép truyền mỗi khung theo thứ tự 3–1–2.

  + *(5 điểm)* Dựng mô hình phát và thu. Nêu cài đặt các khối ghép, tách, lọc và các ngõ Scope để kiểm tra đúng thứ tự.
  + *(2 điểm)* Tính tốc độ bit riêng và tổng. Tính chu kỳ khung và ghi các mốc đổi khe.
  + *(2 điểm)* Thử đường truyền với ba từ mã biết trước. Luồng 1 gửi `11001011`, luồng 2 gửi `00110100`, luồng 3 gửi `10101010`. Bit đầu của khung kế là `0`. Viết khung đúng. Nếu Buffer bắt đầu muộn đúng một bit, tính ba nhóm 8 bit ở đầu ra Selector.
  + *(1 điểm)* Giải thích vì sao chỉ sửa thứ tự các cổng Selector sẽ chưa khôi phục được khung. Nêu cách kiểm tra lại vị trí bắt đầu gom khung bằng bộ từ thử.
]

#let paper = [
  #paper-head("L18", title)
  #questions

  #answer-lines(11)
  #v(5pt)
  #answer-grid()
]

#show: practice-standalone
#paper
