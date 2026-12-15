#import "../config.typ": practice-standalone, paper-head, answer-lines, answer-grid

#let title = [BPSK · Ánh xạ pha và quyết định cứng]
#let questions = [
  Nguồn $R_b=1","5$ kbit/s. Hai sóng mang sin đồng bộ có biên độ 1 V, $f_c=18$ kHz, pha 0, $f_s=180$ kHz. Dùng ánh xạ của khối `BPSK Modulator Baseband` đặt pha 0. Đoạn nguồn để tính và vẽ là `10110`.

  + *(5 điểm)* Dựng đủ mạch dải qua theo Hình 5.9. Ghi tham số của nguồn, sóng mang, tích lũy và bộ thu, rồi nêu các vệt tại hai Scope.
  + *(2 điểm)* Viết biểu thức sau bộ nhân thu. Tính số chu kỳ sóng mang, hai mức của tổng tích lũy và điền thứ tự các mức tương ứng với đoạn bit đã cho. Phác hai khoảng bit đầu.
  + *(2 điểm)* Với $r=0","6$, tính băng thông dải gốc, băng thông dải qua và hai mép phổ dương.
  + *(1 điểm)* Nếu chỉ đổi pha trong `BPSK Demodulator Baseband` thành $pi$ rad, sau khi căn đúng thời gian và trong điều kiện lý tưởng, thu được đoạn bit nào? Sửa trường nào để khôi phục nhãn bit?
]

#let paper = [
  #paper-head("L21", title)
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
