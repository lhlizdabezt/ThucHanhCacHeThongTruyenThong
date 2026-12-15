#import "../config.typ": practice-standalone, paper-head, answer-lines

#let title = [QPSK và đọc kết quả BER]
#let questions = [
  Dùng QPSK, $R_b=4$ kbit/s, $f_c=20$ kHz, $f_s=200$ kHz và roll-off $r=0","5$. Khối phát dùng kiểu bit, Gray và độ lệch pha $pi/4$.

  + *(5 điểm)* Dựng đường điều chế và giải điều chế dải qua cho hai nhánh đồng pha và vuông pha. Ghi nhịp nguồn, chu kỳ ký hiệu, số mẫu tích lũy, cách đổi lại hai bit và các vệt Scope cần quan sát.
  + *(2 điểm)* Tính băng thông dải gốc và dải qua danh định. Tính hai mép của cụm phổ tần số dương.
  + *(2 điểm)* Với mô hình đo BER dải gốc, đặt AWGN và bộ đếm thế nào? Nếu nhập 5 dB ở chế độ $E_s\/N_0$, tính $E_b\/N_0$ hiệu dụng.
  + *(1 điểm)* Hai lần chạy ở $4$ và $6$ dB trên cùng cấu hình cho 18 và 3 lỗi trong 12.000 bit mỗi lần. Tính BER, ghi nhận xét.
]

#let paper = [
  #paper-head("L07", title)
  #questions

  #answer-lines(8)
]

#show: practice-standalone
#paper
