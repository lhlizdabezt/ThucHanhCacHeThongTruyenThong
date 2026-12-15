#import "../config.typ": practice-standalone, paper-head, answer-lines, answer-grid

#let title = [TDM hai luồng chia khe theo tỉ lệ 2:1]
#let questions = [
  Dựng bộ TDM mẫu cho hai nguồn sin biên độ 1 V, pha 0, tần số lần lượt 2 kHz và 4 kHz. Luồng 4 kHz nhận đúng một khe trong mỗi khung ba khe. Chọn nhịp khung 32 kHz và dùng nguồn rời rạc, 24 bước mô phỏng/khung.

  + *(5 điểm)* Nêu sơ đồ nhánh phát, Switch, tách và khôi phục. Tính nhịp lấy mẫu từng luồng, thời gian khung và khe. Ghi cấu hình solver và các ngõ Scope.
  + *(2 điểm)* Lập bảng thời gian xung lấy mẫu phát, xung chọn và xung thu. Ghi số bước của chu kỳ, độ rộng và pha trễ.
  + *(2 điểm)* Vẽ hoặc lập bảng mức điện áp của dây TDM trong hai khung đầu, ghi mốc thời gian trên trục.
  + *(1 điểm)* Chọn hai tần số biên cho bộ lọc Butterworth bậc 5 và giải thích.
]

#let paper = [
  #paper-head("L03", title)
  #questions

  #answer-lines(4)
  #v(5pt)
  #answer-grid()
]

#show: practice-standalone
#paper
