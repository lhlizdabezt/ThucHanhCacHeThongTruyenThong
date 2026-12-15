#import "../config.typ": practice-standalone, paper-head, answer-lines

#let title = [PCM–TDM ba luồng]
#let questions = [
  Ghép ba luồng sin biên độ 1 V, tần số lần lượt 3 kHz, 2 kHz và 1 kHz. Mỗi luồng lấy mẫu 10 kHz, lượng tử đều 64 mức trong miền $[-1;1]$ V, từ mã không dấu, bit cao trước.

  + *(5 điểm)* Dựng chuỗi PCM mỗi luồng và TDM theo thứ tự 1–2–3. Ghi cài đặt bộ lượng tử, ghép, đổi dạng và tách. Cho biết cần quan sát các ngõ nào để kiểm tra đủ ba luồng.
  + *(2 điểm)* Tính chu kỳ mẫu, số bit mỗi từ, độ rộng một mức lượng tử, tốc độ từng luồng, tốc độ tổng, thời gian khe và chu kỳ bit trên dây tổng.
  + *(2 điểm)* Cho ba từ đã lượng tử là `101001`, `001111`, `110100` ở cùng một khung. Viết dãy TDM, tách lại và ghi mốc đổi khe.
  + *(1 điểm)* Nêu cách kiểm tra lắp đúng giới hạn bộ giải lượng tử và đúng thứ tự khe.
]

#let paper = [
  #paper-head("L04", title)
  #questions

  #answer-lines(8)
]

#show: practice-standalone
#paper
