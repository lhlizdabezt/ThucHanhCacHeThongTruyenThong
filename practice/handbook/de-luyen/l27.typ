#import "../config.typ": answer-grid, answer-lines, paper-head, practice-standalone

#let title = [OOK qua AWGN với nguồn lệch xác suất]
#let questions = [
  Nguồn OOK có $P(0)=0","75$, $R_b=1000$ bit/s. Sóng mang sin 1 V, 10 kHz, pha 0. Lấy mẫu sóng mang ở 100 kHz. Dùng mạch thu theo Hình 5.5. Kênh AWGN đặt ở đầu vào bộ thu, đo ở 4 và 8 dB theo $E_b/N_0$.

  + *(5 điểm)* Dựng bộ phát, kênh, bộ thu và hai khối hiển thị trễ, lỗi. Ghi bộ tham số nguồn, hai sóng mang, kênh, lọc, Relay và thứ tự sáu vệt Scope2.
  + *(2 điểm)* Tính công suất sóng mang khi bật, công suất trung bình ở ngõ kênh và số mẫu cao tần trong mỗi bit. Viết biểu thức sau nhân thu khi bỏ qua nhiễu để giải thích hai mức trước Relay.
  + *(2 điểm)* Vẽ bit `1 0 0 1`, tín hiệu phát và mức lý tưởng sau lọc trên 0–4 ms. Ghi các mốc bit và ngưỡng Relay.
  + *(1 điểm)* Đọc và so sánh hai BER. Số liệu tự luận ở 4 dB và 8 dB lần lượt là 303 và 112 lỗi trên 2.000 bit mỗi lượt. Giải thích vì sao cần căn trễ trước.
]

#let paper = [
  #paper-head("L27", title)
  #questions

  #answer-lines(7)
  #v(5pt)
  #answer-grid()
]

#show: practice-standalone
#paper
