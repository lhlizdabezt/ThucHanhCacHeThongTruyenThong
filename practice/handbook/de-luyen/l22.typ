#import "../config.typ": practice-standalone, paper-head, answer-lines, answer-grid

#let title = [QPSK · Hai nhánh thu và phép đo BER]
#let questions = [
  QPSK dùng $R_b=6$ kbit/s, $f_c=24$ kHz, $f_s=240$ kHz. Ánh xạ Gray với pha tham chiếu $pi/4$. Hai sóng mang nhánh phát có biên độ 1 V. Xét bốn cặp bit `00 10 11 01`.

  + *(5 điểm)* Dựng mô hình dải qua theo Hình 5.11. Ghi nhịp nguồn, nhịp ký hiệu, pha từng nhánh, số mẫu tích lũy, cách ghép lại số phức và các vệt Scope.
  + *(2 điểm)* Lập bảng dấu $I,Q$, góc pha và dấu hai tổng tích lũy của bốn cặp. Phác vệt dải qua của hai ký hiệu đầu, ghi biên ký hiệu.
  + *(1 điểm)* Một bạn đặt tích lũy theo chu kỳ bit thay vì chu kỳ ký hiệu. Tính số mẫu đã nhập sai và chỉ ra ảnh hưởng về nhịp quyết định.
  + *(2 điểm)* Với phép đo BER dải gốc theo Hình 5.14, ghi công suất vào, chu kỳ ký hiệu và số bit/ký hiệu của AWGN. Quy đổi $E_b\/N_0=6$ dB sang $E_s\/N_0$. Theo số liệu giả định của đề, ở 6 và 8 dB theo bit có 96 và 8 lỗi trên 40.000 bit mỗi lần. Tính hai BER.
]

#let paper = [
  #paper-head("L22", title)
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
