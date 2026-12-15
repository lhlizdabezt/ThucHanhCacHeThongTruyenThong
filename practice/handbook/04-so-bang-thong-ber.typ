#let digital-table(columns, heads, caption: none, ..cells) = figure(table(
  columns: columns,
  inset: (x: 6pt, y: 5pt),
  stroke: .45pt + luma(175),
  table.header(..heads.map(head => table.cell(fill: luma(235), strong(head)))),
  ..cells.pos(),
), kind: table, supplement: [Bảng], caption: caption)

#let digital-figure(name, caption, width: 100%) = figure(
  image("figures/digital-" + name + ".png", width: width),
  caption: caption,
)

#import "ten-khoi.typ": doi-chieu-khoi

= Điều chế số, băng thông và tỉ lệ lỗi bit <dieu-che-so>

Các sơ đồ phát–thu trong chương bám theo Hình 5.5, 5.7, 5.9 và 5.11 của _Bài 5a và 5b – Điều chế và giải điều chế số_. Bốn mô hình khảo sát phổ bám theo Hình 5.6, 5.8, 5.10 và 5.12. Mô hình BER của BPSK và QPSK theo Hình 5.13 và 5.14. Với OOK và BFSK, đặt thêm kênh AWGN vào đúng đường tín hiệu dải qua rồi dùng phép đếm lỗi như ở phần BER của bài giảng.

Điều chế số chuyển chuỗi bit thành dạng sóng truyền được qua kênh. OOK biểu diễn bit bằng trạng thái có hoặc mất sóng mang, BFSK biểu diễn bit bằng hai tần số, BPSK dùng hai pha cách nhau $pi$ rad, còn QPSK dùng bốn pha để mang một cặp bit trong mỗi ký hiệu.

== Đọc đề và quy đổi thông số

+ Xác định đề yêu cầu mạch phát–thu dải qua, mạch khảo sát băng thông hay mạch khảo sát BER. Ghi các ngõ quan sát ngay trên nháp theo đề rồi mới kéo khối.
+ Gọi $R_b$ là tốc độ bit, $R_s$ là tốc độ ký hiệu, $k$ là số bit trong một ký hiệu, $T_b$ là chu kỳ bit, $T_s$ là chu kỳ ký hiệu và $f_"mẫu"$ là tần số lấy mẫu của nhánh dải qua. Từ số bit mà một ký hiệu mang, suy ra
  $
    T_b = 1/R_b, quad R_s = R_b/k, quad T_s = k T_b = 1/R_s.
  $
+ Nhập `Sample time` của `Bernoulli Binary Generator` bằng $T_b$. Khối OOK, BFSK và BPSK phát một bit trên mỗi ký hiệu. Với QPSK mô hình dải qua, đặt `Samples per frame = 2` để mỗi khung đủ hai bit tạo một ký hiệu. Giá trị `Sample time` của nguồn vẫn là $T_b$.
+ Trong khối `Sine Wave` có nhãn `Frequency (rad/sec)`, nhập `2*pi*f` với $f$ theo Hz. Nếu dùng khối ghi đơn vị Hz, nhập trực tiếp $f$. Với mô hình số rời rạc, đặt `Fixed-step`, `discrete (no continuous states)` và bước cơ sở bằng chu kỳ mẫu nhỏ nhất khi các chu kỳ là bội của bước đó. Nguồn ở Bài 5 dùng xác suất bit 0 bằng $"0,5"$ và `Source of initial seed = Auto`.
+ Bộ thu có `Integrate and Dump` lấy tổng đủ một ký hiệu rồi xóa bộ tích lũy. Nếu chu kỳ mẫu là $T_"mẫu"$, số mẫu trên mỗi cửa sổ là
  $
    N = T_s/T_"mẫu" = f_"mẫu"/R_s.
  $
  Chọn $N$ nguyên và nhập tại `Integration period (number of samples)`. Đặt `Offset (number of samples) = 0` nếu cửa sổ đầu bắt đầu đúng biên ký hiệu, tắt `Output intermediate values` để lấy một tổng mỗi ký hiệu. Khi ký hiệu đã là mẫu dải gốc của mô hình đo BER BPSK hoặc QPSK, nối thẳng với kênh, bỏ các khối tạo sóng mang và tổng nhiều mẫu theo Hình 5.13 hoặc 5.14.

== OOK · Điều chế và giải điều chế <digital-ook>

=== Kéo khối và nhập tham số theo Hình 5.5

#doi-chieu-khoi("Sine Wave", "Product", "Digital Filter Design", "Relay", "Zero-Order Hold")

+ Nối `Bernoulli Binary Generator` tới ngõ thứ nhất của `Product`, nối `Sine Wave1` tới ngõ còn lại. Đặt `Sample time = 1/1000` s cho nguồn bit và `Samples per frame = 1`. Sóng mang có biên độ 1 V, tần số 10 kHz, pha 0, `Sample time = 1/100000` s.
+ Nối ngõ ra `Product` và sóng `Sine Wave2` vào `Product2`. Hai sóng mang dùng cùng tần số, biên độ, pha và chu kỳ mẫu. Đưa ngõ ra sau bộ nhân thu qua `Digital Filter Design`, `Relay`, `Zero-Order Hold` theo thứ tự.
+ Chọn lọc thông thấp. Thông số đã dùng trong mô hình Bài 5a là FIR `Equiripple`, tần số lấy mẫu 100 kHz, mép dải thông 1,5 kHz, mép dải chắn 6 kHz, độ gợn dải thông 1 dB và suy hao dải chắn 50 dB. Nếu đề cho bộ thông số khác, kiểm tra mép thông giữ được tín hiệu dải gốc và mép chắn suy giảm được cụm tại $2f_c$. Ghi rõ bộ số thực sự đã nhập.
+ Đặt `Relay` bật ở 0,3, tắt ở 0,2, ngõ ra khi bật bằng 1 và khi tắt bằng 0. Nhập `Sample time = 1/1000` s cho `Relay` và `Zero-Order Hold`. Chọn `Output data = Port` trong `Error Rate Calculation`. Nối bit phát vào cổng `Tx` và bit sau `Zero-Order Hold` vào cổng `Rx`. Nối hai nguồn bit đó vào `sRef` và `sDel` của `Find Delay` để đo độ trễ.

=== Tính tốc độ, số chu kỳ và biểu thức sau bộ nhân

Với một mẫu nguồn trên mỗi bit, ta có $T_b = 1/1000 " s" = 1 " ms"$ và $R_b = 1000 " bit/s"$. Mỗi ký hiệu OOK mang một bit nên $R_s = 1000 " baud"$. Chu kỳ sóng mang là $T_c = 1/10000 " s" = "0,1" " ms"$, một khoảng bit chứa $T_b/T_c = 1/"0,1" = 10$ chu kỳ. Tín hiệu phát bằng 0 tại khoảng bit 0.

Gọi $b(t)$ là bit đang được giữ và xét hai sóng mang hình sin đúng như khối `Sine Wave`. Tín hiệu truyền là $s(t)=b(t)sin(2 pi times 10000 t)$. Sau bộ nhân thu,
$
  v(t) &= b(t) sin^2(2 pi times 10000 t) \
       &= b(t)/2 - b(t)/2 cos(2 pi times 20000 t).
$
Thành phần tại $20 " kHz"$ bị lọc thông thấp, còn thành phần dải gốc có mức gần 0 và 0,5. `Relay` đưa mức về 0 hoặc 1. Khi đầu vào nằm giữa hai ngưỡng, `Relay` giữ trạng thái cũ. `Zero-Order Hold` lấy mẫu và giữ quyết định đến biên bit tiếp theo.

=== Vẽ Scope và điền Display

+ `Scope1` có ba ngõ theo thứ tự bit nguồn, sóng mang phát và tín hiệu OOK. Phác một cửa sổ vài ms, ghi trục ngang $t$ (ms), trục tung mức bit hoặc biên độ (V). Ví dụ đoạn bit $1, 0, 1$ có sóng mang trên khoảng 0–1 ms và 2–3 ms, vùng 1–2 ms nằm ở 0.
+ `Scope2` có sáu ngõ theo thứ tự bit nguồn, OOK, tín hiệu sau bộ nhân thu, sau lọc thông thấp, sau `Relay`, sau `Zero-Order Hold`. Sau bộ nhân, sóng có giá trị không âm nếu tín hiệu và sóng mang cùng pha. Bộ lọc cho các đoạn gần 0 và 0,5 với sườn chuyển mức có trễ. Hai đường cuối là mức nhị phân.
+ `Display1` đọc lần lượt $["BER", N_"lỗi", N_"so sánh"]$. `Display2` đọc trễ thu theo số mẫu bit. Hình 5.5 minh họa 0 lỗi trên khoảng 10.000 bit và trễ một bit. Với cấu hình này đặt `Receive delay = 1`. Khi đổi bộ lọc, chạy lại `Find Delay` và đối chiếu hai chuỗi trên `Scope2` rồi mới ghi số đo vào đề.

#digital-figure("ook-scope1", [Scope1 của OOK. Ba đường lần lượt là bit nguồn, sóng mang và tín hiệu phát.])
#digital-figure("ook-scope2", [Scope2 của OOK. Bộ lọc thông thấp tạo hai vùng mức để Relay quyết định chuỗi bit thu.])

== BFSK · Điều chế và giải điều chế <digital-bfsk>

=== Mạch phát hai tần số và mạch thu tương quan

#doi-chieu-khoi("Sine Wave", "Product", "Add", "Integrate and Dump", "Relay")

+ Dùng nguồn một bit mỗi khung, $T_b=1 " ms"$, $R_b=R_s=1000$ tương ứng bit/s và baud. Ở nhánh trên nhân $b(t)$ với `Sine Wave1` tần số $f_1=10000 " Hz"$. Ở nhánh dưới tạo $1-b(t)$ rồi nhân với `Sine Wave2` tần số $f_0=15000 " Hz"$. Để mắc giống Hình 5.7, cộng $b(t)$ với hằng $-1$ qua `Add1`, sau đó đặt `Gain = -1`. Cộng hai ngõ `Product1` và `Product2` tại `Add2`.
+ Dùng hai `Sine Wave` đồng bộ ở thu, tần số tương ứng 10 và 15 kHz. Cả bốn sóng mang đặt biên độ 1 V, pha 0, `Sample time = 1/100000` s. Tách tín hiệu BFSK vào hai khối nhân thu, lần lượt với sóng mang 10 và 15 kHz. Nối mỗi kết quả với `Integrate and Dump` có $N=100000/1000=100$ mẫu và `Offset = 0`.
+ Dùng `Add3` với dấu `+-` để lấy hiệu tổng nhánh 10 kHz trừ tổng nhánh 15 kHz. Qua `Relay` ngưỡng bật 1, ngưỡng tắt 0, mức ra 1 và 0. Cả `Relay` và `Zero-Order Hold` đặt $T_b=1 " ms"$. Nối `Find Delay`, `Error Rate Calculation` và hai `Display` như OOK. Hình 5.7 ghi trễ 1 bit và không có lỗi ở lần mô phỏng không nhiễu sau khi bù trễ.

#digital-figure("bfsk-model", [Sơ đồ MATLAB Simulink của BFSK. Hai nhánh thu tích lũy cùng số mẫu rồi trừ để quyết định bit.])

=== Tính độ dịch tần và tín hiệu từng nhánh

Tín hiệu BFSK theo các khối phát có dạng
$
  s(t) = b(t) sin(2 pi times 10000 t)
       + [1-b(t)] sin(2 pi times 15000 t).
$
Một bit chỉ kích hoạt một sóng mang. Bit 1 có $10000 times "0,001"=10$ chu kỳ, bit 0 có $15000 times "0,001"=15$ chu kỳ. Tần số giữa và độ lệch từng sóng mang là
$
  f_"giữa" &= (10+15)/2 " kHz" = "12,5" " kHz", \
  Delta f &= (15-10)/2 " kHz" = "2,5" " kHz", \
  abs(f_1 - f_0) &= 2 Delta f = 5 " kHz".
$
Nếu đề đặt tên “độ dịch tần” cho khoảng cách trực tiếp 5 kHz, ghi rõ cả khoảng cách giữa hai tần số và độ lệch 2,5 kHz tính từ tần số giữa. Khi thay vào công thức băng thông theo giáo trình, $2 Delta f$ là khoảng cách 5 kHz.

Sau khi nhân với sóng mang trùng tần số và pha, tích là $sin^2(2 pi f t)$. Phần một chiều bằng $1/2$, cho tổng $100/2=50$ khi lấy đủ 100 mẫu trong các chu kỳ đã chọn. Nếu nhân với tần số còn lại, áp dụng công thức tích hai sin,
$
  sin(2 pi times 10000 t) sin(2 pi times 15000 t)
  = 1/2 [cos(2 pi times 5000 t) - cos(2 pi times 25000 t)].
$
Trong 1 ms, hai thành phần 5 và 25 kHz có số chu kỳ nguyên. Tổng của chúng bằng 0 trong cửa sổ đồng bộ 100 mẫu. Do đó bit 1 cho cặp tổng $(50,0)$, hiệu $+50$ và quyết định 1. Bit 0 cho $(0,50)$, hiệu $-50$ và quyết định 0. Nếu đề đổi tần số hoặc thời điểm tích lũy, xem lại tổng của nhánh chéo trên Scope trước khi kết luận bằng 0.

=== Vẽ Scope và trả lời về tín hiệu thu

+ `Scope1` theo Hình 5.7 quan sát $b(t)$, ngõ ra nhánh 10 kHz, ngõ ra nhánh 15 kHz và tổng BFSK. Vẽ hai nhánh bật luân phiên theo bit. Trên đường tổng, đoạn 15 kHz dày chu kỳ hơn đoạn 10 kHz.
+ `Scope2` quan sát hai tổng, hiệu của chúng và hai tích trước khi cộng dồn. Hai tổng thay đổi theo từng bit giữa 0 và 50. Hiệu nhận gần $plus.minus 50$ sau giai đoạn đầu. Hai tích ở nhánh trùng tần có phần dương trung bình, nhánh chéo dao động quanh 0.
+ `Scope3` so sánh bit phát, ngõ `Relay` và ngõ `Zero-Order Hold`. Hai dãy thu là bản đã quyết định và giữ mẫu, dịch một khoảng bit trong mô hình bài giảng. Ghi trễ theo mẫu bit vào `Receive delay` và dùng ba số trên `Display1` để kết luận số lỗi.

#digital-figure("bfsk-scope1-zoom", [Dạng sóng ở Scope1 BFSK, phóng to từ dữ liệu mô phỏng. Hai nhánh sóng mang lần lượt hoạt động theo bit.])
#digital-figure("bfsk-scope2-zoom", [Ba đường quyết định của Scope2 BFSK, gồm tổng hai nhánh và hiệu của chúng. Các mức tổng là 0 hoặc 50, mức hiệu là ±50.])

== BPSK · Điều chế và giải điều chế <digital-bpsk>

=== Mô hình dải qua theo Hình 5.9

#doi-chieu-khoi("BPSK Modulator Baseband", "Complex to Real-Imag", "Integrate and Dump", "Real-Imag to Complex", "BPSK Demodulator Baseband")

+ Nối nguồn `Bernoulli Binary Generator` ($T_b=1 " ms"$, một mẫu trên khung) vào `BPSK Modulator Baseband`, đặt `Phase offset (rad) = 0`. Dùng `Complex to Real-Imag` chọn `Output = Real` để đưa mức thực sang `Product1`. Nhân với sóng sin 10 kHz, biên độ 1 V, pha 0, chu kỳ mẫu 10 µs.
+ Nối `Product1` vào `Product2` và nhân với một sóng mang thu có bộ thông số giống hệt. Nối với `Integrate and Dump`, chọn `Integration period = 100`, `Offset = 0` và xuất một tổng mỗi bit.
+ Đưa tổng tích lũy qua `Real-Imag to Complex`, chọn `Input = Real` và phần ảo cố định 0. Nối sang `BPSK Demodulator Baseband`, chọn `Hard decision` và `Phase offset (rad) = 0`. Nối phép đo độ trễ và phép đếm lỗi cho chuỗi bit phát–thu, sau đó kiểm tra trễ 1 bit trong mạch không nhiễu của Hình 5.9.

#digital-figure("bpsk-model", [Sơ đồ MATLAB Simulink của BPSK. Bộ thu tích lũy một bit trước khối quyết định cứng.])

=== Tính biểu thức và xác định pha

Giáo trình ở Hình 5.3 vẽ bit 1 ứng với pha 0, bit 0 ứng với pha $pi$. Ở `BPSK Modulator Baseband` của mô hình, bit 0 ứng với $+1$ và bit 1 ứng với $-1$ khi pha đặt bằng 0. Ghi quy ước ở đầu bài vẽ. Khi đề yêu cầu ánh xạ của Hình 5.3 trong mô hình, đặt pha `pi` ở cả hai khối BPSK để đảo hai mức thực. Các biểu thức dưới đây dùng pha đặt bằng 0 theo Hình 5.9. #link("https://www.mathworks.com/help/comm/ref/bpskmodulatorbaseband.html")[Tài liệu khối BPSK Modulator Baseband].

Với $a=1-2b$ giữ nguyên trên mỗi bit, tín hiệu BPSK là $s(t)=a sin(2 pi times 10000 t)$. Đảo dấu $a$ làm tín hiệu đổi pha $pi$ rad, giữ nguyên tần số và biên độ. BPSK dùng một bit mỗi ký hiệu nên $R_s=1000 " baud"$ và có 10 chu kỳ sóng mang trên một ký hiệu. Sau khi nhân ở thu,
$
  v(t) = a/2 [1 - cos(2 pi times 20000 t)].
$
Trong 100 mẫu có đủ 20 chu kỳ của thành phần 20 kHz, nên tổng của phần dao động bằng 0. Ngõ tích lũy có tổng $50a$, tức $+50$ khi bit 0 và $-50$ khi bit 1. Bộ giải điều chế quyết định cứng theo dấu của tổng.

=== Vẽ đúng từng cổng Scope

+ `Scope1` gồm hệ số dải gốc $a$, sóng mang và tín hiệu sau `Product1`. Vẽ trục thời gian ms, các mức $plus.minus 1$ của hệ số, sóng mang biên độ 1 V. Mỗi lần $a$ đổi dấu, hai đường sóng mang và sóng BPSK đối cực.
+ `Scope2` gồm bit phát, tín hiệu sau bộ nhân thu, tổng tích lũy và bit thu. Vẽ các mức tổng $plus.minus 50$ theo biên bit. Bit thu đi sau bit phát một khoảng trong ví dụ, do phải thu đủ mẫu của ký hiệu rồi mới quyết định. Dùng `Find Delay` để xác nhận khi thay đổi thông số.

#digital-figure("bpsk-scope", [Scope2 BPSK. Tín hiệu sau nhân giữ dấu theo ký hiệu, ngõ tích lũy có hai mức và bit thu trễ một bit.], width: 82%)

== QPSK · Điều chế và giải điều chế <digital-qpsk>

=== Kéo mô hình hai nhánh vuông pha theo Hình 5.11

#doi-chieu-khoi("QPSK Modulator Baseband", "Complex to Real-Imag", "Product", "Integrate and Dump", "Real-Imag to Complex", "QPSK Demodulator Baseband")

+ Ở nguồn, nhập `Sample time = 1/2000`, `Samples per frame = 2`. Nối vào `QPSK Modulator Baseband`, đặt `Input type = Bit`, `Constellation ordering = Gray`, `Phase offset (rad) = pi/4`.
+ Dùng hai khối `Complex to Real-Imag` để lấy riêng phần thực $I$ và phần ảo $Q$, hoặc dùng một khối chọn hai cổng `Real and imag`. Nối $I$ tới `Product2`, nhân với `Sine Wave1` pha 0. Nối $Q$ tới `Product3`, nhân với `Sine Wave2` pha `pi/2`. Cả hai sóng biên độ 1 V, tần số 10 kHz, `Sample time = 1/100000`. Cộng hai tích bằng `Add`.
+ Chia tín hiệu sau `Add` vào hai khối nhân thu. `Sine Wave3` có pha 0, `Sine Wave4` có pha `pi/2`, cả hai đồng bộ với nhánh phát tương ứng. Đặt hai `Integrate and Dump` cùng $N=100$ mẫu và `Offset = 0`. Chọn `Input = Real and imag` ở `Real-Imag to Complex` rồi nối hai tổng vào đúng cổng thực và ảo.
+ Nối sang `QPSK Demodulator Baseband` với `Output type = Bit`, `Decision type = Hard decision`, `Constellation ordering = Gray` và `Phase offset (rad) = pi/4`. Gắn hai `Unbuffer` trên nhánh quan sát để trải bit phát và bit thu ra từng mẫu. Căn trễ khi so sánh bằng `Error Rate Calculation`. Với Hình 5.11, trễ một ký hiệu tương ứng hai bit, nên có thể kiểm tra bằng `Receive delay = 2` theo mẫu bit.

#digital-figure("qpsk-model", [Mô hình MATLAB Simulink của QPSK, từ cặp bit đến hai nhánh vuông pha và các ngõ quan sát.])

=== Tính tốc độ, số mẫu tích lũy và viết tín hiệu

Với $T_b=1/2000 " s" = "0,5" " ms"$, tốc độ nguồn là $R_b=2000 " bit/s"$. Mỗi cặp bit được phát trong $T_s=2T_b=1 " ms"$, tốc độ ký hiệu là $R_s=1000 " baud"$. Cửa sổ tích lũy trên mỗi nhánh có $N=100000/1000=100$ mẫu. Nếu lấy $T_b$ để tính, cửa sổ sẽ chỉ có 50 mẫu và hai lần quyết định trong một ký hiệu. Trên Casio fx-580VN X, vào `MENU`, chọn `Tính toán`, nhập `100000÷(2000÷2)` rồi bấm `=` để kiểm tra số mẫu.

Với khối QPSK chuẩn hóa, $I$ và $Q$ nhận các giá trị $plus.minus 1/sqrt(2)$. Chọn `View Constellation` trong cửa sổ khối để đối chiếu cặp bit Gray. Bảng dưới trình bày góc của ký hiệu *dải gốc* $I+j Q$ theo `pi/4`. #link("https://www.mathworks.com/help/comm/ref/qpskmodulatorbaseband.html")[Tài liệu khối QPSK Modulator Baseband].

#digital-table((1fr, 1.3fr, 1.3fr, 1.3fr), ([Cặp bit], [Góc dải gốc], [$I$], [$Q$]),
  [00], [$pi/4$], [$+1/sqrt(2)$], [$+1/sqrt(2)$],
  [01], [$3pi/4$], [$-1/sqrt(2)$], [$+1/sqrt(2)$],
  [11], [$5pi/4$], [$-1/sqrt(2)$], [$-1/sqrt(2)$],
  [10], [$7pi/4$], [$+1/sqrt(2)$], [$-1/sqrt(2)$],
  caption: [Ánh xạ cặp bit Gray của QPSK với độ lệch pha π/4],
)

Ký hiệu $θ$ là góc dải gốc, nên $I=cos(theta)$ và $Q=sin(theta)$. Với cặp sóng mang $sin(omega_c t)$ và $cos(omega_c t)$ của Hình 5.11, tín hiệu dải qua là
$
  s(t) = I sin(2 pi times 10000 t) + Q cos(2 pi times 10000 t)
       = sin(2 pi times 10000 t + theta).
$
Chẳng hạn cặp `01` cho $I=-1/sqrt(2)$ và $Q=1/sqrt(2)$, do đó $s(t)=sin(2 pi times 10000 t + 3pi/4)$ khi lấy sin làm mốc. Sau nhân với sóng mang nhánh $I$ và $Q$ lần lượt,
$
  v_I(t) &= I/2 [1 - cos(2 pi times 20000 t)]
       + Q/2 sin(2 pi times 20000 t), \
  v_Q(t) &= I/2 sin(2 pi times 20000 t)
       + Q/2 [1 + cos(2 pi times 20000 t)].
$
Các thành phần tại 20 kHz cộng bằng 0 trên cửa sổ 100 mẫu. Phần giữ lại là $50I$ và $50Q$, đối chiếu dấu với đúng góc phần tư trên bảng để lấy cặp bit. Ví dụ `01` cho $(-50/sqrt(2), +50/sqrt(2))$ nên điểm thu nằm ở góc phần tư thứ hai.

=== Vẽ dạng sóng và ghi nhận xét

+ Trên `Scope1`, vẽ các cổng cặp bit theo khung, $I$, $Q$ và tín hiệu sau `Add`. Nếu dùng chuỗi `00 01 11 10`, đánh dấu biên ký hiệu 0, 1, 2, 3, 4 ms. Các dấu $(I,Q)$ lần lượt là $(+,+)$, $(-,+)$, $(-,-)$, $(+,-)$. Mỗi đoạn 1 ms mang 10 chu kỳ 10 kHz, góc pha đổi tại biên ký hiệu. Chuyển sang điểm kề đổi pha $pi/2$, sang điểm đối diện đổi pha $pi$.
+ Trên `Scope2`, vẽ bit phát và bit thu sau `Unbuffer` ở nhịp 0,5 ms trên một trục thời gian. Phân biệt vạch biên bit 0,5 ms với vạch biên ký hiệu 1 ms. Ở mô hình Hình 5.11, sau giai đoạn đầu, bit thu dịch hai vị trí bit. Các nhánh `Find Delay` và `Error Rate Calculation` xác nhận trễ và số lỗi.

#digital-figure("qpsk-scope1", [Scope1 QPSK. Khung bit quyết định các mức của hai nhánh I, Q và pha của tín hiệu dải qua.])
#digital-figure("qpsk-scope2", [Scope2 QPSK. Hai chuỗi đã được trải khung để so sánh trên cùng trục thời gian.])

== Tạo dạng xung và đo băng thông <digital-bang-thong>

=== Dựng các mô hình khảo sát phổ theo Bài 5

#doi-chieu-khoi("Raised Cosine Transmit Filter", "Raised Cosine Receive Filter", "Spectrum Analyzer")

Bắt đầu với `Raised Cosine Transmit Filter`. Dùng `Filter shape = Square root`, `Rolloff factor = 1`, `Filter span in symbols = 10`, `Output samples per symbol = 10`, `Linear amplitude filter gain = 1`, `Input processing = Columns as channels (frame based)` và `Rate options = Allow multirate processing`. Tạo dạng xung làm mềm sườn chuyển mức và giảm năng lượng ngoài băng. Với $R_s=1000 " baud"$, tốc độ mẫu hiệu dụng sau lọc phát là $10R_s=10000$ mẫu/s. Khi nối sang bộ nhân với sóng mang có 100.000 mẫu/s, giữ mỗi mẫu dải gốc trong 10 bước sóng mang. Nếu ngõ ra bộ lọc còn một vectơ khung, dùng `Unbuffer` để đưa về một mẫu theo thời gian trước khi nhân với sóng mang.

#digital-table((.6fr, 1.75fr, 1.45fr), ([Loại], [Bố trí lọc phát], [Hai ngõ đo phổ]),
  [OOK], [Đặt một bộ lọc trước `Product`. Bên thu đặt bộ lọc thu sau `Digital Filter Design` và trước `Relay`.], [Dải gốc sau lọc phát và dải qua sau bộ nhân phát.],
  [BFSK], [Đặt riêng hai bộ lọc giống nhau trên $b$ và $1-b$ trước hai `Product`.], [Dải gốc trên một nhánh đã lọc và dải qua sau `Add`.],
  [BPSK], [Sau khối điều chế dải gốc, trước khối lấy phần thực và `Product`.], [Dải gốc sau ngõ thực và dải qua sau `Product`.],
  [QPSK], [Sau `QPSK Modulator Baseband`, trước khi tách $I,Q$.], [Dải gốc phức sau bộ lọc và dải qua sau bộ cộng hai nhánh.],
  caption: [Vị trí lọc phát và điểm đo phổ của bốn mô hình],
)

#digital-figure("ook-model-filter", [Mô hình tạo dạng xung OOK. Bộ lọc phát đặt trước bộ nhân phát, bộ lọc thu đặt sau lọc thông thấp.])
#digital-figure("bpsk-model-bandwidth", [Mô hình đo phổ BPSK. Hai điểm đo nằm ở dải gốc trước phép nhân và ở dải qua sau phép nhân.])

Trong Hình 5.6 của OOK, `Raised Cosine Receive Filter` đặt `Filter shape = Square root`, `Rolloff factor = 1`, `Filter span in symbols = 10`, `Input samples per symbol = 10`, `Decimation factor = 10`, `Decimation offset = 3` và `Linear amplitude filter gain = 1`. Hai bộ lọc dạng căn cosin nâng hỗ trợ tạo dạng xung đầu cuối. `Decimation offset` chọn vị trí mẫu trong nhóm giảm mẫu. Trễ của cả đường truyền được đo riêng bằng `Find Delay`. Ở mô hình tham khảo OOK, nhánh thông thấp chạy 100 kHz nên ngõ giảm mẫu của khối lọc thu chạy 10 kHz, sau đó `Relay` và `Zero-Order Hold` đưa chuỗi về 1 kbit/s. Khi đổi roll-off OOK, đổi đồng thời hai bộ lọc phát và thu rồi chạy lại để kiểm tra trễ và ngưỡng.

=== Tính băng thông và tần số biên

Theo giáo trình, $W_"gốc"$ là khoảng từ 0 đến mép dương ở dải gốc. Trên mô tả phổ hai phía, mép đối xứng ở $-W_"gốc"$. Ở dải qua lấy khoảng từ mép thấp đến mép cao của cụm tần số dương. Với $r$ là hệ số roll-off,
$
  W_"gốc" &= (1+r) R_s/2, \
  W_"qua, OOK/BPSK/QPSK" &= (1+r) R_s, \
  W_"qua, BFSK" &= (1+r) R_s + 2 Delta f.
$
Với OOK, BPSK và QPSK, các mép dương là $f_c-W_"gốc"$ và $f_c+W_"gốc"$. Với hai tần số BFSK $f_"thấp", f_"cao"$, mép ngoài là $f_"thấp"-W_"gốc"$ và $f_"cao"+W_"gốc"$. Độ rộng bao gồm cả khoảng trống giữa hai cụm BFSK. Với thông số Bài 5, $R_s=1 " kbaud"$ cho cả bốn mô hình. Giữ $f_c=10 " kHz"$ khi xét OOK, BPSK, QPSK. BFSK dùng 10 và 15 kHz.

*Với $r=1$*, $W_"gốc"=(1+1) times 1000/2=1000 " Hz"$. Ba mạch dùng một tần số mang có $W_"qua"=2 times 1000=2000 " Hz"$, mép 9 và 11 kHz. BFSK có $W_"qua"=2000+5000=7000 " Hz"$, mép ngoài 9 và 16 kHz.

*Với $r="0,5"$*, $W_"gốc"=(1+"0,5") times 1000/2=750 " Hz"$. Ba mạch OOK, BPSK và QPSK có $W_"qua"=1500 " Hz"$, mép 9,25 và 10,75 kHz. BFSK có $W_"qua"=1500+5000=6500 " Hz"$, mép ngoài 9,25 và 15,75 kHz.

Trên Casio, chọn `MENU` → `Tính toán`. Với BFSK, nhập `(15000−10000)÷2`, bấm `=` được 2500 Hz. Nhập tiếp `(1+0.5)×1000+2×2500`, bấm `=` được 6500 Hz. Với QPSK, nhập `(1+0.5)×(2000÷2)÷2`, bấm `=` được 750 Hz ở dải gốc. Dùng dấu thập phân theo cài đặt máy.

#digital-table((1fr, 1fr, 1fr, 1fr, 1fr),
  ([Điều chế], [$W_"gốc"$ kHz, $r=1$], [$W_"qua"$ kHz, $r=1$], [$W_"gốc"$ kHz, $r="0,5"$], [$W_"qua"$ kHz, $r="0,5"$]),
  [OOK], [1], [2], [0,75], [1,5],
  [BFSK], [1], [7], [0,75], [6,5],
  [BPSK], [1], [2], [0,75], [1,5],
  [QPSK], [1], [2], [0,75], [1,5],
  caption: [Băng thông dải gốc và dải qua với hai hệ số roll-off],
)

Khi đề yêu cầu so sánh ở *cùng tốc độ bit* $R_b=2000 " bit/s"$, BPSK đạt 2000 baud còn QPSK đạt 1000 baud. Chẳng hạn với $r="0,5"$, $W_"qua,BPSK"="1,5" times 2000=3000 " Hz"$, còn $W_"qua,QPSK"="1,5" times 1000=1500 " Hz"$. Khi so ở *cùng tốc độ ký hiệu* như bảng trên, hai mạch có cùng băng thông và QPSK gửi gấp đôi số bit mỗi giây.

=== Quan sát và giải thích phổ khi làm bài

+ Mở `Spectrum Analyzer1` tại dải gốc, dùng phổ một phía cho tín hiệu thực hoặc phổ hai phía khi cần đối chiếu mép. QPSK ở ngõ phức nên dùng phổ hai phía quanh 0 Hz. Ghi đúng đơn vị trục dọc theo màn hình, chẳng hạn dBW hoặc dBW/Hz, tùy chế độ phổ công suất hay mật độ phổ công suất.
+ Mở `Spectrum Analyzer2` ở dải qua và phóng quanh cụm tần số dương. Đặt con trỏ ở hai mép dương dự kiến, lấy hiệu hai giá trị. Nếu hiển thị phổ hai phía, vẽ thêm phần phản chiếu quanh tần số âm và ghi rõ khoảng nào dùng để tính băng thông.
+ Dữ liệu gốc 0/1 của OOK và từng nhánh BFSK có giá trị trung bình khác 0, nên có thành phần tại 0 Hz. Sau nhân, thành phần này xuất hiện gần tần số sóng mang tương ứng. BPSK hai mức đối cực cân bằng trung bình trong lượt đủ dài. QPSK Gray có bốn điểm đối xứng nên trung bình lý tưởng bằng 0 khi các ký hiệu đồng xác suất. Bản ghi hữu hạn có thể còn dao động ở vùng giữa.
+ Ghi nhận phổ chưa tạo dạng xung có búp phụ do chuyển mức đột ngột. Với bộ lọc cosin nâng, cụm chính tập trung hơn về các mép danh định. Khi đổi $r$ từ 1 sang 0,5, hai mép tiến về tâm. Độ dài lọc hữu hạn, thời gian mô phỏng và độ phân giải máy phân tích làm vùng ngoài mép suy giảm dần. Báo số đo thực của mô hình cùng số lý thuyết và giải thích sai khác nếu đề yêu cầu.

#digital-figure("bfsk-spectrum", [Ảnh phổ BFSK sau tạo dạng xung. Hai cụm dải qua tương ứng với hai tần số mang.])
#digital-figure("bpsk-spectrum", [Ảnh phổ BPSK dải qua sau lọc tạo dạng xung. Đọc hai mép của cụm quanh sóng mang.])

== Khảo sát BER bằng MATLAB Simulink <digital-ber>

=== Mạch đo BPSK và QPSK theo Hình 5.13, 5.14

#doi-chieu-khoi("AWGN Channel", "Constellation Diagram", "Find Delay", "Error Rate Calculation", "Display")

+ Dựng `Bernoulli Binary Generator` → `BPSK Modulator Baseband` hoặc `QPSK Modulator Baseband` → `AWGN Channel` → khối giải điều chế tương ứng. Giữ quy ước pha 0 của BPSK. Với QPSK, dùng Bit, Gray và `pi/4` ở hai đầu. Chọn quyết định cứng tại bộ thu.
+ Nguồn BPSK dùng `Sample time = 1/1000` và `Samples per frame = 200`. Nguồn QPSK dùng `Sample time = 1/2000` và `Samples per frame = 200`, tương ứng 100 ký hiệu QPSK mỗi khung. Cả hai trường hợp có $T_s=1 " ms"$. Một khung BPSK dài $200 times 1 " ms"=200 " ms"$, một khung QPSK dài $200 times "0,5" " ms"=100 " ms"$.
+ Trong `AWGN Channel`, chọn `Mode = Signal to noise ratio (Eb/No)`, đặt `Eb/No (dB) = 5` để bắt đầu, `Number of bits per symbol = 1` với BPSK hoặc `2` với QPSK. Đặt `Input signal power, referenced to 1 ohm (watts) = 1` vì mỗi ký hiệu dải gốc được chuẩn hóa có môđun 1. Bật `Specify symbol duration in seconds` rồi nhập `Symbol period (s) = 1/1000`. Giá trị này ứng với một ký hiệu.
+ Nối một `Constellation Diagram` ngay trước AWGN và một khối ngay sau AWGN. Nối bit nguồn vào `Tx`, bit thu vào `Rx` của `Error Rate Calculation`. Theo Hình 5.14, đưa cả hai luồng QPSK qua hai `Unbuffer` rồi mới nối bộ đếm. Trong các mạch dải gốc này, `Receive delay = 0` khi hai đường đối chiếu có cùng căn thời gian.
+ Đặt `Computation mode = Entire frame`, `Output data = Port`, nối `Display`. Bật `Stop Simulation`, chọn `Target number of errors = 100`, `Maximum number of symbols = inf`, `Stop Time = inf` cho lượt chạy yêu cầu đủ 100 lỗi. Khi quét theo khung BPSK, lượt cuối có thể đẩy số lỗi vượt 100. Ghi bộ đếm thực tế. Khi kiểm tra sơ đồ lần đầu, chọn `Stop Time` hữu hạn trước để xác nhận khối nhận được tín hiệu.

```simulink
Nguồn BPSK: Sample time = 1/1000, Samples per frame = 200
Nguồn QPSK: Sample time = 1/2000, Samples per frame = 200
Kênh AWGN: Symbol period (s) = 1/1000, Signal power = 1 W
Bộ đếm lỗi: Target number of errors = 100
```

#digital-figure("bpsk-ber-model", [Mô hình MATLAB Simulink đo BER của BPSK. Bộ đếm so sánh bit nguồn và đầu ra quyết định.])
#digital-figure("qpsk-ber-model", [Mô hình MATLAB Simulink đo BER của QPSK. Hai khối Unbuffer trải khung trước khi đếm lỗi.])

#digital-figure("awgn", [Thiết lập AWGN cho BPSK. Mô hình QPSK đổi số bit trên ký hiệu thành 2 và giữ chu kỳ ký hiệu 1 ms.], width: 82%)

=== Mạch đo OOK và BFSK theo phạm vi ôn tập

+ Dùng mạch phát–thu dải qua ở @digital-ook và @digital-bfsk. Đặt đúng một `AWGN Channel` sau tín hiệu phát, trước bộ nhân thu OOK hoặc trước điểm chia vào hai nhánh nhân thu BFSK. Hai nhánh BFSK cùng nhận một hiện thực tín hiệu qua kênh.
+ Giữ tốc độ lấy mẫu 100 kHz. Với hai mạch nhị phân, nhập `Number of bits per symbol = 1` và `Symbol period (s) = 1/1000`. Dùng công suất trung bình tại đúng ngõ vào kênh. Với sóng mang 1 V, tải tham chiếu $1 Omega$, trung bình $sin^2$ trên đủ chu kỳ bằng $1/2$, nên công suất của một sóng đang hoạt động là 0,5 W. OOK có sóng ở một nửa số bit trung bình nên dùng $"0,5" times "0,5" = "0,25" " W"$. BFSK luôn bật một trong hai sóng mang nên dùng $"0,5" " W"$. Nếu đề đổi biên độ, xác suất bit hoặc đặt kênh ở vị trí khác, xác định lại bình phương trung bình của tín hiệu tại ngõ vào kênh. #link("https://www.mathworks.com/help/comm/ref/awgnchannel.html")[Tài liệu khối AWGN Channel].
+ Nối hai dãy nhị phân tới `Error Rate Calculation`. Kiểm tra độ trễ bằng lần chạy chuẩn bỏ qua nhiễu. Với sơ đồ và thông số gốc đang xét, độ trễ bằng một bit ở mỗi mạch. Cố định `Receive delay` theo độ trễ đã xác định trước khi đo với nhiễu. Đặt cùng ngưỡng dừng 100 lỗi. Nếu cần quan sát phân bố quyết định, lấy tín hiệu sau lọc thông thấp của OOK và hiệu hai bộ tích lũy của BFSK ở thời điểm lấy mẫu bit.

=== Đọc tỉ lệ lỗi và đổi chế độ năng lượng

Đại lượng BER được tính trên các *bit* đã so sánh. Ví dụ kết quả `[0.005882, 100, 17000]` của BPSK nghĩa là 100 lỗi trên 17.000 bit và
$
  "BER" = N_"lỗi"/N_"so sánh" = 100/17000
  approx "5,882" times 10^(-3) approx "0,5882"\%.
$
Gặp bộ ba có tử số 0, trình bày “không ghi nhận lỗi trong $N_"so sánh"$ bit của lượt chạy”. Khi tăng $E_b/N_0$ với cùng bộ thu, số bit cần quan sát để gặp khoảng 100 lỗi thường tăng mạnh. Đặt lại bộ đếm theo từng lượt quét và chép giá trị thực nếu kết quả thay đổi giữa các lần chạy.

Một ký hiệu chứa $k$ bit, nên $E_s=k E_b$. Khi biểu diễn hai tỉ số theo dB,
$
  (E_s/N_0)_"dB" = (E_b/N_0)_"dB" + 10 log_10(k).
$
Với BPSK, $k=1$ và $10 log_10(1)=0$ dB. Đặt 5 dB ở chế độ $E_b/N_0$ hoặc $E_s/N_0$ cho cùng mức nhiễu danh định. OOK và BFSK đang xét cũng mang một bit trên mỗi ký hiệu.

Với QPSK, $k=2$ và $10 log_10(2) approx "3,010"$ dB. Nếu giữ số nhập 5 và đổi từ $E_b/N_0$ sang $E_s/N_0$, tỉ số theo bit hiệu dụng là $5-"3,010"="1,990" " dB"$, nên BER đo được tăng. Để giữ điều kiện nhiễu tương đương mức $E_b/N_0=5 " dB"$, đặt $E_s/N_0=5+"3,010"="8,010" " dB"$.

Trên Casio, nhập `10×log(2)`, bấm `=` rồi nhập `5−Ans`, bấm `=` để được khoảng 1,9897 dB theo bit. Để tính BER tại 5 dB của QPSK trong bảng mẫu, nhập `100÷17991`, bấm `=` rồi bấm phím chuyển phân số sang số thập phân nếu cần. Kết quả xấp xỉ 0,005558, tương ứng 0,5558%.

=== Vẽ chòm sao và so sánh hai loại PSK

+ Đặt hai thang trục giống nhau khi vẽ hoặc chụp ở 5 và 10 dB. Ghi trục ngang $I$, trục dọc $Q$, giá trị lý tưởng và điểm thu bị nhiễu. BPSK có hai cụm quanh $(-1,0)$ và $(1,0)$, đường quyết định nằm ở $I=0$ khi pha bằng 0. QPSK Gray có bốn cụm quanh $(plus.minus 1/sqrt(2), plus.minus 1/sqrt(2))$, các trục $I=0$ và $Q=0$ chia vùng quyết định.
+ Ở 5 dB, các điểm nhận phân tán rộng hơn và dễ vượt biên quyết định. Ở 10 dB, các tâm lý tưởng giữ nguyên và đám điểm thu hẹp. Hai ảnh thể hiện phân bố của một nhóm ký hiệu. Đọc BER từ `Error Rate Calculation` trên toàn số bit so sánh.
+ Khi ghép các dòng cùng $E_b/N_0$ của BPSK và QPSK Gray, BER thường cùng bậc độ lớn. Chênh lệch nhỏ có thể do mẫu ngẫu nhiên và số lỗi dừng. Cùng $R_s$ và roll-off, QPSK mang hai bit/ký hiệu nên cho thông lượng gấp đôi BPSK trong cùng băng thông danh định.

#figure(
  grid(columns: (1fr, 1fr), gutter: 8pt,
    image("figures/digital-ber-bpsk-5.png", width: 100%, alt: "Hai cụm BPSK ở 5 dB"),
    image("figures/digital-ber-bpsk-10.png", width: 100%, alt: "Hai cụm BPSK ở 10 dB"),
  ),
  kind: image,
  caption: [Chòm sao BPSK sau AWGN với $E_b/N_0=5 " dB"$ (trái) và 10 dB (phải).],
)
#figure(
  grid(columns: (1fr, 1fr), gutter: 8pt,
    image("figures/digital-ber-qpsk-5.png", width: 100%, alt: "Bốn cụm QPSK ở 5 dB"),
    image("figures/digital-ber-qpsk-10.png", width: 100%, alt: "Bốn cụm QPSK ở 10 dB"),
  ),
  kind: image,
  caption: [Chòm sao QPSK sau AWGN với $E_b/N_0=5 " dB"$ (trái) và 10 dB (phải).],
)

=== Số liệu mẫu để đối chiếu bảng BER của bài giảng

Bảng dưới dùng số đếm từ mô phỏng MATLAB Simulink đã lưu của Bài 5b. Mỗi lượt dừng ở ít nhất 100 lỗi. Các mốc trên bảng để kiểm tra bậc độ lớn và xu hướng khi thực hành.

#digital-table((.7fr, 1.3fr, 1.4fr, 1.3fr, 1.4fr),
  ([$E_b/N_0$ (dB)], [BPSK lỗi/bit], [BER BPSK], [QPSK lỗi/bit], [BER QPSK]),
  [0], [110/1.400], [$"7,857" times 10^(-2)$], [100/1.445], [$"6,920" times 10^(-2)$],
  [1], [100/1.800], [$"5,556" times 10^(-2)$], [100/1.726], [$"5,794" times 10^(-2)$],
  [2], [105/3.000], [$"3,500" times 10^(-2)$], [100/2.838], [$"3,524" times 10^(-2)$],
  [3], [100/4.600], [$"2,174" times 10^(-2)$], [100/4.669], [$"2,142" times 10^(-2)$],
  [4], [100/9.800], [$"1,020" times 10^(-2)$], [100/9.020], [$"1,109" times 10^(-2)$],
  [5], [100/17.000], [$"5,882" times 10^(-3)$], [100/17.991], [$"5,558" times 10^(-3)$],
  [6], [101/49.600], [$"2,036" times 10^(-3)$], [100/39.456], [$"2,534" times 10^(-3)$],
  [7], [100/118.600], [$"8,432" times 10^(-4)$], [100/120.937], [$"8,269" times 10^(-4)$],
  [8], [100/456.200], [$"2,192" times 10^(-4)$], [100/524.432], [$"1,907" times 10^(-4)$],
  [9], [100/3.186.000], [$"3,139" times 10^(-5)$], [100/3.158.626], [$"3,166" times 10^(-5)$],
  [10], [100/26.382.800], [$"3,790" times 10^(-6)$], [100/22.518.470], [$"4,441" times 10^(-6)$],
  caption: [Đối chiếu BER thực nghiệm BPSK và QPSK từ 0 đến 10 dB],
)

Khi giữ số nhập 5 và chọn chế độ $E_s/N_0$, lượt BPSK ghi 100/18.800 bit, tức $"5,319" times 10^(-3)$, gần với mức theo bit tương ứng. Lượt QPSK ghi 100/2.732 bit, tức $"3,660" times 10^(-2)$, gần với dòng $E_b/N_0=2 " dB"$ của bảng.

=== Kết quả kiểm tra OOK và BFSK ở dải qua

Bảng sau là một lượt kiểm tra MATLAB Simulink R2025b cho từng điểm đo, với kênh AWGN và các bộ thu nêu trên. Mỗi mẫu kết quả dùng 100 bit lỗi. `Receive delay` bằng 1 và số bit được đếm sau khi căn chỉnh.

#digital-table((.7fr, 1.3fr, 1.4fr, 1.3fr, 1.4fr),
  ([$E_b/N_0$ (dB)], [OOK lỗi/bit], [BER OOK], [BFSK lỗi/bit], [BER BFSK]),
  [0], [100/307], [$"3,257" times 10^(-1)$], [100/637], [$"1,570" times 10^(-1)$],
  [2], [100/322], [$"3,106" times 10^(-1)$], [100/1.052], [$"9,506" times 10^(-2)$],
  [5], [100/445], [$"2,247" times 10^(-1)$], [100/3.012], [$"3,320" times 10^(-2)$],
  [8], [100/801], [$"1,248" times 10^(-1)$], [100/16.882], [$"5,923" times 10^(-3)$],
  caption: [Số đếm và BER đo được của OOK và BFSK ở dải qua],
)

Ở 5 dB, lấy số lỗi chia số bit cho OOK được $100/445 approx "0,2247"$, cho BFSK được $100/3012 approx "0,0332"$. BER của hai mạch trong bảng giảm khi tăng $E_b/N_0$. Khi so sánh, ghi rõ OOK dùng lọc thông thấp và Relay, còn BFSK dùng hai tích lũy đồng bộ và quyết định theo hiệu. Kết quả định lượng gắn với các bộ thu và các lần đo cụ thể.
