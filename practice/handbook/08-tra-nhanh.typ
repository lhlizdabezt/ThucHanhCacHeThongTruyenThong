#import "config.typ": tab, tbl

= Bảng tra nhanh khi làm bài <tom-tat>

== Tần số, nhịp và đơn vị

#tbl(tab((1.2fr,2.55fr,1.25fr),
  table.header([Dạng bài], [Thông số cần tính], [Thao tác kiểm tra]),
  [AM], [Sóng mang $f_c$, tin $f_m$, hai biên $f_c plus.minus f_m$. Sau nhân đồng bộ DSB có tin ở $f_m$ và cụm quanh $2f_c$.], [Khai triển đầy đủ sau khi thay số.],
  [FM], [$Delta f=k_f A_m$, $beta=Delta f/f_m$, $f_i=f_c+k_f m(t)$. Dùng sin hay cos đúng như đề khi tích phân.], [Hai giới hạn $f_c plus.minus Delta f$.],
  [PCM], [$T_s=1/f_s$, $L=2^n$, $Delta=(x_"max"-x_"min")/L$, $R_b=n f_s$.], [Ghi bit/mẫu, mức, V, bit/s.],
  [TDM], [Khung gồm các khe theo đúng thứ tự. Với $M$ luồng đồng tốc và PCM cùng $n$, $R_"tổng"=M n f_s$. Nếu cấp khe theo tỉ lệ, tính số mẫu mỗi khung riêng từng luồng.], [Đọc Probe trên dây nối tiếp.],
  [Điều biến số], [$T_b=1/R_b$, $T_"sym"=1/R_s$, BPSK/OOK/BFSK: $R_s=R_b$, QPSK: $R_s=R_b/2$. Tích lũy $N=f_s/R_s$.], [Ghi pha, kiểu bit và chiều dấu.],
  [Phổ cosin nâng], [$W_"gốc"=(1+r)R_s/2$, dải qua của một tâm rộng $2W_"gốc"$. BFSK dùng hai mép ngoài của hai cụm, rộng $2W_"gốc"+2Delta f$.], [Đánh dấu mép, đơn vị và nêu quy ước.],
  [BER], [$"BER"=N_"lỗi"/N_"so"$. Đo trễ rồi căn chuỗi trước khi chia. Tính số bit mỗi ký hiệu khi đặt AWGN.], [Đọc cả ba số trên Display.],
), [Tham số động và đơn vị dễ nhầm])

Viết $omega=2pi f$ khi khối hỏi rad/s. Ghi riêng $T_s$ của lưới mô phỏng và $T_s$ của luồng nếu đang lấy mẫu nhiều tốc độ. Với % của BER, nhân 100 sau khi tính được tỉ lệ.

== Mã hóa và câu mẫu

#tbl(tab((1.38fr,3.26fr),
  table.header([Dạng bài], [Dữ kiện quyết định và đáp án chuẩn để đối chiếu]),
  [Đề mẫu 1], [3–6–3 kHz. $f_F=48$ kHz. Hai nguồn lấy mẫu 96 kHz và 48 kHz. Xung chọn có chu kỳ $20","83333$ µs, rộng $6","94444$ µs, trễ $6","94444$ µs. Lọc bậc 5, biên 4,5 và 9 kHz. Xem @sample-tdm-1.],
  [Đề mẫu 2], [Trellis `poly2trellis(4,[15 12 4])`. Tin `101100` cho mã `110 101 100 111 111 110`. Tốc độ 10 và 30 bit/s. Cùng trục 0–0,6 s, mỗi khe mã $1/30$ s. Xem @sample-chap-2.],
  [Huffman], [Cộng hai trọng số nhỏ nhất và xếp lại. Dùng cùng bảng ở hai đầu. Với $p=0","2$, $macron(L)_2=1","56$, $macron(L)_3=2","184$ bit/khối, $eta_2=92","5549%$ và $eta_3=99","1659%$. Xem @huffman.],
  [Mã khối], [$U=m G$, $s=r H^T$ theo modulo 2. Lỗi đơn có đặc trưng bằng cột $H$ tương ứng. Với Bài 7, $d_"min"=3$, bảo đảm sửa một lỗi trong từ mã. Xem @ma-sua-sai.],
  [Mã chập], [$R_c=k/n$, $R_"mã"=R_b/R_c$. Đọc các ngõ ra theo thứ tự đa thức. Ghi trạng thái ban đầu, cách ghép bit và số bit đuôi nếu có. Xem @ma-sua-sai.],
), [Các mốc đối chiếu của mã hóa và của hai đề mẫu])

== Đối chiếu trước khi gọi kiểm tra

+ Ghi họ tên và MSSV. Câu mô hình cần đúng loại mô hình, đúng tham số đề, chạy được và đủ các cửa sổ hoặc ngõ Scope. Khi mô hình cho các bit kề nhau cùng giá trị, kiểm tra thời gian một bit bằng mốc đồng hồ hoặc Probe.
+ Trong câu tính toán, ghi biểu thức gốc, phép thay số, đơn vị và câu kết luận. Với hình vẽ, đánh dấu điểm đổi mức, biên độ, chu kỳ hoặc thời gian khe. Với bảng lỗi, ghi rõ lỗi kênh, lỗi sau giải mã và số mẫu đã đo.
+ Khi làm phần viết MATLAB, chạy một lần từ đầu, kiểm tra không thiếu biến và kích thước đúng. Với Huffman kiểm tra chuỗi sau giải mã. Với FM quan sát phần sau quá độ của bộ lọc và ghi đơn vị ở mỗi đồ thị.

#metadata(none) <tom-tat-cuoi>
