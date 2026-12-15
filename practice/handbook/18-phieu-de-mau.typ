#import "config.typ": tab, tbl
#import "hinh-ly-thuyet.typ": conv-taps, nrz
#import "phieu-loi-giai.typ": duong-tin-hieu
#import "ten-khoi.typ": doi-chieu-khoi

= Phiếu điền hai đề mẫu <phieu-de-mau>

Các đoạn dưới có thể chép vào phần trả lời trên giấy sau khi đối chiếu với cấu hình và kết quả thật trên máy. Mọi mốc thời gian trong phiếu đều tính từ đầu khung.

== Đề mẫu 1. TDM hai nguồn 3 kHz và 6 kHz

*Câu 1.* Chia mỗi khung thành ba khe bằng nhau theo thứ tự 3 kHz, 6 kHz, 3 kHz. Chọn $f_F=48$ kHz. Hai nhịp lấy mẫu $2 f_F=96$ kHz và $f_F=48$ kHz đều vượt hai lần tần số nguồn tương ứng. Dùng hai bộ lấy mẫu và giữ (`Sample and Hold`) ở mỗi đầu, bộ chọn khe (`Switch`) ở giữa và hai bộ lọc tương tự (`Analog Filter Design`) ở thu. Đấu luồng 6 kHz vào cổng trên của `Switch`, luồng 3 kHz vào cổng dưới, ngưỡng 0,5.

*Câu 2.* Xung chọn cao ở khe giữa, có mức cao 1, mức thấp 0, chu kỳ $T_F=1/48000 approx 20","83333$ µs, độ rộng $T_K=T_F/3 approx 6","94444$ µs, cùng độ trễ $T_K$. Trong chế độ `Sample based`, nhập chu kỳ, độ rộng và trễ bằng số bước. Dùng bước $d=1/1152000$ s và đọc bảng.

#tbl(tab((2fr,1fr,1fr,1fr),
  table.header([Ngõ xung], [Chu kỳ], [Rộng], [Trễ]),
  [Giữ mẫu phát 3 kHz], [12], [6], [0],
  [Giữ mẫu phát 6 kHz], [24], [12], [0],
  [Chọn khe 6 kHz], [24], [8], [8],
  [Giữ mẫu thu 3 kHz], [12], [2], [6],
  [Giữ mẫu thu 6 kHz], [24], [2], [12],
), [Thông số xung điền vào mô hình Đề mẫu 1, tính theo bước $d$])

*Câu 3.* Luồng 3 kHz giữ mỗi mẫu trong khoảng $10","41667$ µs, luồng 6 kHz giữ mỗi mẫu trong khoảng $20","83333$ µs. Dây ghép giữ mỗi giá trị mẫu trong một khe dài $6","94444$ µs theo thứ tự 3–6–3 kHz. Khi hai nguồn có cùng biên độ 1 V và pha ban đầu 0, hai khung đầu có các mức gần đúng $(0;0;0","1951)$ V và $(0","3827;0","7071;0","5556)$ V. Ghi trên Scope lần lượt hai sóng đã giữ mẫu, xung chọn và đường ghép.

*Câu 4.* Dùng hai bộ lọc thông thấp Butterworth bậc 5. Tần số biên của nhánh 3 kHz và 6 kHz lần lượt là 4,5 kHz và 9 kHz. Nhập `2*pi*4500` và `2*pi*9000` nếu khối yêu cầu rad/s. Đặt Scope ở trước và sau lọc để kiểm tra hai luồng. Các tham số và hình đo đủ từng ngõ có ở @sample-tdm-1.

=== Dựng trên máy và kiểm tra thứ tự khe

+ Thêm hai nguồn sóng sin (`Sine Wave`). Đặt `Sine type = Time based`, biên độ 1 V, pha và Bias bằng 0, `Sample time = 1/1152000` s. Nhập tần số góc `2*pi*3000` ở nguồn 1 và `2*pi*6000` ở nguồn 2.
+ Thêm bốn `Sample and Hold` gồm Phát 1, Phát 2, Thu 1 và Thu 2. Cả bốn đặt `Trigger type = Rising edge`, `Initial condition = 0` và bỏ `Latch (buffer) input`. Nguồn 1 vào cổng 1 của Phát 1, nguồn 2 vào cổng 1 của Phát 2. Thêm năm nguồn xung (`Pulse Generator`) loại `Sample based`, biên độ 1, nhịp `1/1152000` s. Điền chu kỳ, rộng và trễ cho từng xung theo bảng. Nối bốn xung giữ mẫu vào cổng kích số 2 của khối tương ứng.
+ Đặt `Switch` ở giữa. Nối Phát 2 vào cổng 1, xung Chọn vào cổng 2 và Phát 1 vào cổng 3. Chọn `Criteria for passing first input = u2 >= Threshold`, ngưỡng 0,5. Rẽ ngõ ra Switch vào cổng 1 của cả Thu 1 và Thu 2.
+ Nối ngõ Thu 1 đến `Analog Filter Design` thứ nhất, Thu 2 đến bộ lọc thứ hai. Chọn `Butterworth`, `Lowpass`, bậc 5, và tần số biên rad/s như Câu 4. Nối một `Scope` bốn cổng lần lượt với Phát 1, Phát 2, xung Chọn và Switch. Hai Scope hai cổng còn lại lấy nguồn gốc và ngõ lọc của từng luồng.
+ Trong `Model Settings` → `Solver`, chọn `Fixed-step`, `ode4`, bước `1/1152000` s, dừng `0.004` s. Phóng Scope tổng đến 62,5 µs. Xung Chọn cao ở khe giữa. Đối chiếu hai khung đầu với Câu 3, vẽ mức ngang theo V và mốc đổi khe theo µs. Đọc hai Scope thu sau quá độ.

#figure(image("figures/tdm-sample-scope.png", width: 100%),
  caption: [Bốn vệt TDM của Đề mẫu 1. Xung chọn ở vệt 3, tín hiệu ghép ở vệt 4.])

#pagebreak(weak: true)
== Đề mẫu 2. Mã chập $(3,1,4)$

*Câu 1.* Vẽ ba tầng trễ nối tiếp. Gọi tín hiệu vào là $u$, ba đầu ra các tầng trễ theo thứ tự là $a,b,c$. Điền quy tắc nối cổng XOR
$
  v_1=u⊕a⊕c, quad v_2=u⊕b, quad v_3=a.
$
Tại mỗi bước, đọc ba đầu ra theo thứ tự $v_1,v_2,v_3$ rồi cập nhật thanh ghi thành $(u,a,b)$. Với đa thức sinh $1+x+x^3$, $1+x^2$ và $x$, ba dãy hệ số là 1101, 1010 và 0100. Chúng tương ứng với các số bát phân 15, 12 và 4.

*Câu 2.* Tạo nguồn `Repeating Sequence` với thời gian `(0:6)/10` s và các mức `[1 0 1 1 0 0 1]`. Chọn `Rate Transition` nhịp $1/10$ s, `Convolutional Encoder` trellis `poly2trellis(4,[15 12 4])` ở chế độ liên tục, `Unbuffer` để trải bit mã. Nối Scope ở bit tin sau đổi nhịp và bit mã sau Unbuffer. Dùng solver rời rạc bước $1/30$ s và đọc trong $0 <= t < 0","6$ s.

#tbl(tab((.7fr,.85fr,1.05fr,1.1fr,1.05fr),
  table.header([Bước],[Tin],[Trước],[Bộ ba mã],[Sau]),
  [1],[1],[000],[110],[100],
  [2],[0],[100],[101],[010],
  [3],[1],[010],[100],[101],
  [4],[1],[101],[111],[110],
  [5],[0],[110],[111],[011],
  [6],[0],[011],[110],[001],
), [Chuỗi mã 18 bit của Đề mẫu 2, khởi tạo ba tầng nhớ bằng 0])

Điền *`110 101 100 111 111 110`* hay *`110101100111111110`*. Tỷ số mã $k/n=1/3$, tốc độ tin 10 bit/s, tốc độ mã 30 bit/s. Bit tin dài 0,1 s, bit mã dài $1/30$ s.

*Câu 3.* Vẽ chung mốc 0 đến 0,6 s. Ô trên ghi *mức bit tin* và vẽ `1 0 1 1 0 0` theo sáu ô 0,1 s. Ô dưới ghi *mức bit mã*, chia mỗi 0,1 s thành ba khe bằng nhau và vẽ theo bảng. Hai bit liên tiếp cùng giá trị là một đoạn giữ mức qua biên. Xem hình có đủ hai vệt và sơ đồ bộ mã ở @sample-chap-2.

=== Dựng trên máy và đọc hai đầu ra

#doi-chieu-khoi("Repeating Sequence", "Rate Transition", "Convolutional Encoder", "Unbuffer", "Scope")

#figure(conv-taps, caption: [Các đường lấy nhánh của bộ mã chập Đề mẫu 2. Chấm đen đánh dấu nút nối.])

#duong-tin-hieu([Repeating Sequence], [Rate Transition], [Convolutional Encoder], [Unbuffer])

+ Tạo bốn khối theo sơ đồ, nối ngõ ra của từng khối vào ngõ vào duy nhất của khối kế. Trong nguồn, nhập `Time values = (0:6)/10`, `Output values = [1 0 1 1 0 0 1]`. Trong bộ đổi nhịp đặt `Output port sample time = 1/10` s. Mức ở mốc 0,6 s bắt đầu lần lặp kế tiếp.
+ Trong bộ mã, nhập `Trellis structure = poly2trellis(4,[15 12 4])` và chọn `Operation mode = Continuous`. Giữ khởi tạo 0, tắt cổng khởi tạo ngoài và bỏ puncturing để giữ đủ ba bit trên vectơ ra. `Unbuffer` trải lần lượt $v_1,v_2,v_3$ thành ba khoảng bit.
+ Rẽ dây ngay sau Rate Transition vào `Scope/1`, dây sau Unbuffer vào `Scope/2`. Chọn bố cục hai hàng trên dưới. Đặt solver rời rạc cố định bước `1/30` s, tắt tùy chọn tách mỗi nhịp thành một tác vụ, `Stop time = 0.6` s. Ở vệt trên đọc sáu bit, ở vệt dưới đọc 18 bit trước biên 0,6 s. Nếu một đoạn ngang kéo qua nhiều khe, chia đoạn theo lưới $1/30$ s trước khi chép.

#let tin-moc = ((0,[0]),(1,[0,1]),(2,[0,2]),(3,[0,3]),(4,[0,4]),(5,[0,5]),(6,[0,6]))
#let ma-moc = ((0,[0]),(3,[0,1]),(6,[0,2]),(9,[0,3]),(12,[0,4]),(15,[0,5]),(18,[0,6]))
#figure(stack(
  nrz((1,0,1,1,0,0), [Mức bit tin], ticks:tin-moc, show-slots:true),
  nrz((1,1,0,1,0,1,1,0,0,1,1,1,1,1,1,1,1,0), [Mức bit mã], ticks:ma-moc, show-slots:true),
  spacing: 4pt,
), caption: [Hai đồ thị điền vào phần vẽ của Đề mẫu 2])

#metadata(none) <phieu-de-mau-cuoi>
