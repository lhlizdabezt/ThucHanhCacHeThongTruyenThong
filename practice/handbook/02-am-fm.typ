#let am-table(columns, caption: none, ..cells) = figure(table(
  columns: columns,
  inset: (x: 6pt, y: 5pt),
  align: left + horizon,
  fill: (_, row) => if row == 0 { luma(93%) },
  stroke: .45pt + luma(65%),
  ..cells,
), kind: table, supplement: [Bảng], caption: caption)

#let am-figure(file, caption, width: 100%) = figure(
  image("figures/" + file, width: width),
  caption: caption,
  supplement: [Hình],
)

#import "ten-khoi.typ": doi-chieu-khoi

= Điều chế và giải điều chế AM <rev-am>

== Chọn mô hình và xác định quy ước pha

*Bài 2: Điều chế và giải điều chế AM*, mục A và mục B, khảo sát bốn sơ đồ thực hành từ Hình 2.1 đến Hình 2.4 (trang in 2–5). Cả bốn đều giải điều chế kết hợp bằng phép nhân dao động nội rồi lọc thông thấp. Khâu phát của DSB-FC có khối `Constant` và `Add` trước phép nhân. DSB-SC chỉ nhân hai nguồn. SSB nhân như DSB-SC rồi lọc chọn một biên ở phía phát. Bài AM có nhiễu thêm `AWGN Channel` vào sau bộ phát DSB-SC.

#am-table(
  (1fr, 1.28fr, 1.25fr),
  [*Mô hình*], [*Cài đặt nguồn của giáo trình*], [*Các điểm quan sát cần nối*],
  [DSB-FC, Hình 2.1], [Thông tin 1 V, 200 Hz. Sóng mang 1 V, 5 kHz. `Constant = 5`. $T_s=20$ µs.], [`Scope1`: nguồn, sóng mang và tín hiệu phát. `Scope2`: nguồn và đầu ra lọc. Ba điểm phổ.],
  [DSB-SC, Hình 2.2], [Thông tin 1 V, 1 kHz. Sóng mang 1 V, 10 kHz. $T_s=10$ µs.], [Hai `Scope` như DSB-FC. Phổ sau `Product1`, sau `Product2` và sau lọc.],
  [SSB, Hình 2.3], [Hai nguồn và $T_s$ như DSB-SC. `Digital Filter Design1` chọn biên.], [`Scope1` có bốn ngõ: thông tin, sóng mang, DSB-SC và SSB. `Scope2` có hai ngõ. Bốn điểm phổ.],
  [DSB-SC có AWGN, Hình 2.4], [Hai nguồn và $T_s$ như DSB-FC. `Noise variance = 1`.], [Phổ trước/sau kênh, sau nhân thu và sau lọc. Hai nhánh công suất, hai `Scope`.],
  caption: [Các cấu hình AM theo Bài 2],
)

+ Trong MATLAB Simulink, dùng `Sine Wave` kiểu `Time based` với `Bias = 0`, `Sample time` theo đề và `Frequency (rad/sec) = 2*pi*f` khi trường nhập ghi rad/s. Ví dụ nhập `2*pi*200` và `2*pi*5000`. Nếu khối đang dùng ghi Hz, nhập thẳng 200 và 5000.
+ Đặt pha 0 để tái tạo sóng sin của mô hình thực hành. Nếu đề viết $cos(2 pi f t)$, đặt `Phase = pi/2` cho nguồn tương ứng. Đặt tần số, pha và thời điểm lấy mẫu của dao động nội cùng với sóng mang phát. Trong các bài mẫu dưới đây, biên độ dao động nội là 1.
+ Với mạch AM hoàn toàn rời rạc cùng tốc độ, dùng bộ giải `Fixed-step`, `discrete (no continuous states)`, bước $T_s$. Bật `Scale Passband` khi thiết kế FIR Hamming theo cấu hình khảo sát. Đặt `Fs` của bộ lọc và của bộ phân tích phổ phù hợp với chu kỳ tín hiệu vào. Nhấn `Design Filter` hoặc `Apply` để áp dụng hệ số.
+ Dùng cửa sổ thời gian đủ vài chu kỳ thông tin. Với 200 Hz, khoảng 15–25 ms cho thấy đường bao, rồi phóng vào khoảng 1 ms để kiểm tra sóng mang. Chạy đủ dài để bộ phân tích phổ tách được các vạch cách nhau 200 Hz. Khi vẽ lại phổ, ghi chế độ một phía hay hai phía, trục $f$ (Hz hoặc kHz) và đơn vị trục tung theo chế độ của bộ phân tích.

== AM DSB-FC

=== Câu 1–4. Phương trình, chuỗi khối và dao động nội

#doi-chieu-khoi(([Nguồn tin, sóng mang phát và dao động nội], "Sine Wave"), "Constant", "Add", "Product", "Digital Filter Design")

Đặt $m(t)=sin(400 pi t)$, $c(t)=sin(10000 pi t)$ và $C=5$. Hình 2.1 trong giáo trình cộng $C$ vào thông tin rồi mới nhân với sóng mang. Ký hiệu $C$ tách mức một chiều khỏi biên độ của chính khối sóng mang.

$ s_("FC")(t)=[5+sin(400 pi t)] sin(10000 pi t). $

Dùng $sin a sin b=[cos(a-b)-cos(a+b)]/2$. Thay từng tần số trong biểu thức, với $t$ tính bằng giây, được

$
  s_("FC")(t) &= 5 sin(10000 pi t) + 0","5 cos(9600 pi t) \
  &quad -0","5 cos(10400 pi t).
$

Vậy phổ dương có các vạch 4,8 kHz, 5 kHz và 5,2 kHz. Hai biên cách sóng mang 200 Hz và mỗi biên có biên độ đỉnh 0,5 V. Bề rộng giữa hai biên của bài đơn âm là 400 Hz. Phổ hai phía có thêm các vạch âm đối xứng về độ lớn.

#am-figure("am-fc-model.png", [Mô hình MATLAB Simulink cho DSB-FC, gồm ba điểm đo phổ và hai nhóm tín hiệu quan sát.])

+ *Câu 2.* Nối `Sine Wave1` và `Constant = 5` vào `Add` có hai dấu cộng. Nối tổng với `Sine Wave2` qua `Product1`. Tín hiệu phát lấy tại đầu ra tích.
+ *Câu 3.* Nối tín hiệu phát và `Sine Wave3` vào `Product2`. Sau phép nhân, đưa qua `Digital Filter Design` để giữ băng gốc và đưa cả thông tin gốc và đầu ra lọc vào `Scope2`.
+ *Câu 4.* `Sine Wave3` là dao động nội 1 V, 5 kHz, pha 0 rad, $T_s=20$ µs. Đồng bộ pha và tần số với `Sine Wave2` giúp thành phần 200 Hz chuyển về băng gốc.

=== Câu 5–6. Vẽ dạng sóng và đo hệ số điều chế

Vẽ nguồn thông tin biên độ 1 V, chu kỳ $T_m=1/(200 " Hz")=5 " ms"$. Trên trục cùng thời điểm $t$, vẽ tín hiệu cao tần chu kỳ $T_c=1/(5000 " Hz")=0","2 " ms"$, giới hạn bởi hai đường $+(5+sin(400 pi t))$ và $-(5+sin(400 pi t))$ V. Với pha sin, đường bao dương đạt 6 V tại 1,25 ms và 4 V tại 3,75 ms trong chu kỳ đầu. Trên Scope, dùng đỉnh của *đường bao dương* để suy ra $V_("max")$ và $V_("min")$.

$ mu=(V_("max")-V_("min"))/(V_("max")+V_("min"))=(6-4)/(6+4)=0","2=20%. $

#am-figure("am-fc-wave.png", [Scope1 của DSB-FC cho thấy nguồn 200 Hz, sóng mang 5 kHz và tín hiệu có đường bao biến thiên.])

=== Câu 7–8. Khai triển sau nhân và thiết kế lọc thu

Tại `Spectrum Analyzer2`, tín hiệu bằng tích của $s_("FC")(t)$ với $sin(10000 pi t)$. Dùng $sin^2 a=(1-cos(2a))/2$ và $sin a cos b=[sin(a+b)+sin(a-b)]/2$.

$
  v_("FC")(t)
  &= [5+sin(400 pi t)] sin^2(10000 pi t) \
  &= 2","5+0","5 sin(400 pi t)-2","5 cos(20000 pi t) \
  &quad +0","25 sin(19600 pi t)-0","25 sin(20400 pi t).
$

Ghi phổ từ thấp lên cao: DC (0 Hz), 0,2 kHz, 9,8 kHz, 10 kHz và 10,2 kHz. Thành phần chênh lệch tần số tạo ra băng gốc; phép cộng tần số khi nhân tạo ra cụm quanh $2f_c$.

Bộ lọc thu đặt `Lowpass` → `FIR` → `Window` → `Hamming`, bậc 30, `Fs = 50000` Hz và `Fc = 300` Hz. `Spectrum Analyzer3` cho thấy chủ yếu DC và 200 Hz. Theo lọc lý tưởng, $q(t)=2","5+0","5 sin(400 pi t)$ V. Khi đề cần tái tạo biên độ gốc và tâm 0 V, trừ DC, rồi nhân 2 theo lý thuyết. Với kết quả thực tế, đọc biên độ tại 200 Hz sau lọc để hiệu chỉnh và xét trễ của lọc khi so pha.

=== Câu 9. Chỉnh hai biên độ để đạt hệ số 0,5

Gọi $A_1,A_2$ là biên độ dương của `Sine Wave1` và `Sine Wave2`. Giữ `Constant = 5`, đường bao dương là $A_2[5+A_1 sin(400 pi t)]$. Trong trường hợp $A_1 <= 5$,

$ mu=(A_2(5+A_1)-A_2(5-A_1))/(A_2(5+A_1)+A_2(5-A_1))=A_1/5. $

Đặt $A_1=2","5$ V và có thể đặt $A_2=2$ V để thay đổi cả hai khối theo đề. Khi đó $s(t)=[10+5 sin(400 pi t)] sin(10000 pi t)$ V, $V_("max")=15$ V, $V_("min")=5$ V và $mu=0","5$. Nếu đề cho biên độ sóng mang riêng, dùng đúng giá trị đó. Biên độ sóng mang nhân toàn bộ đường bao với cùng một hệ số, còn $A_1/C$ quyết định $mu$.

#am-figure("am-fc-wave-mu05.png", [Scope1 với biên độ thông tin 2,5 V và biên độ sóng mang 2 V. Cực trị đường bao dương là 15 V và 5 V.])

== AM DSB-SC

=== Câu 1–3. Xác định tín hiệu và phổ ở hai điểm

Bỏ nhánh cộng hằng. `Product1` nhân $sin(2000 pi t)$ với $sin(20000 pi t)$, cho

$ s_("SC")(t)=0","5 cos(18000 pi t)-0","5 cos(22000 pi t). $

#am-figure("am-sc-model.png", [Mô hình MATLAB Simulink cho DSB-SC. Bộ phát chỉ cần một phép nhân trước nhánh truyền.])

`Spectrum Analyzer1` có hai vạch dương tại 9 và 11 kHz. Sóng mang 10 kHz bị triệt. Trên `Scope1`, vẽ nguồn chu kỳ 1 ms, sóng mang chu kỳ 0,1 ms và tín hiệu phát cao tần. Biên độ tức thời tỷ lệ với $|m(t)|$, còn tín hiệu cao tần đảo pha $pi$ khi thông tin đổi dấu. Hai chỗ triệt đường bao trong một chu kỳ thông tin cách nhau 0,5 ms. Chiều cao mỗi vạch khi vẽ theo biên độ đỉnh tương ứng 0,5 V.

#am-figure("am-sc-wave.png", [Scope1 của DSB-SC với ba tín hiệu. Các điểm thông tin qua 0 là các điểm thắt của đường bao tín hiệu phát.])

`Product2` dùng dao động nội $sin(20000 pi t)$. Thay từng biên vào tích hoặc dùng $sin^2(20000 pi t)$ để rút gọn:

$
  v_("SC")(t)
  &= sin(2000 pi t) sin^2(20000 pi t) \
  &= 0","5 sin(2000 pi t)+0","25 sin(38000 pi t) \
  &quad -0","25 sin(42000 pi t).
$

`Spectrum Analyzer2` có ba vạch dương lý thuyết tại 1, 19 và 21 kHz. Trong chế độ hai phía, có thêm ba vạch đối xứng. Tín hiệu thu không mang mức DC lý tưởng vì cả hai biên đều cách sóng mang 1 kHz.

=== Câu 3 về bộ lọc, Câu 4–5. Điền thông số và mô tả đầu ra

#doi-chieu-khoi("Product", "Digital Filter Design", "Scope")

Mục thực hành đánh số Câu 3 hai lần. Với Câu 3 thiết kế bộ lọc, điền `Lowpass`, `FIR: Window Hamming`, `Fs = 100000 Hz`, `Fc = 2000 Hz`, bậc 30. Đây là cấu hình phù hợp vì giữ 1 kHz và suy giảm hai ảnh tại 19 và 21 kHz. Tần số cắt chuẩn hóa theo Nyquist là $2000/(100000/2)=0","04$, chỉ dùng khi công cụ yêu cầu tần số chuẩn hóa.

+ *Câu 4.* Tại `Spectrum Analyzer3`, vẽ một thành phần dương chiếm ưu thế tại 1 kHz; phổ hai phía thể hiện cặp ±1 kHz. Phần dư 19 và 21 kHz phụ thuộc đáp ứng FIR.
+ *Câu 5.* Tại `Scope2`, vẽ hai tín hiệu cùng chu kỳ 1 ms. Tín hiệu lý tưởng sau lọc là $0","5 sin(2000 pi t)$ V. Bộ lọc thực tế còn làm thay đổi biên độ và dịch thời gian của tín hiệu thu. Đọc biên độ ở trạng thái xác lập, ghi giá trị đo được cùng đơn vị.

#am-figure("am-sc-rx-wave.png", [Ảnh Scope2 của buổi thực hành. Tín hiệu gốc và tín hiệu thu DSB-SC có cùng chu kỳ, nhưng biên độ và pha khác nhau.])

== AM SSB

=== Câu 1–3. Quan sát trước lọc và chọn biên

#doi-chieu-khoi("Product", ([Lọc chọn biên], "Digital Filter Design"), "Spectrum Analyzer")

SSB dùng nguồn thông tin 1 V, 1 kHz, sóng mang 1 V, 10 kHz và $T_s=10$ µs như bài DSB-SC. Tại `Spectrum Analyzer1`, sau `Product1` có hai biên 9 và 11 kHz. Tại `Scope1` vẽ bốn tín hiệu, gồm thông tin, sóng mang, DSB-SC và đầu ra lọc chọn biên. Với đầu vào đơn âm, DSB-SC có đường bao co giãn còn SSB lý tưởng gần như một sóng sin biên độ không đổi.

#am-figure("am-ssb-model.png", [Mô hình MATLAB Simulink cho SSB có bộ lọc chọn biên ở phía phát và bộ lọc thông thấp phía thu.])

Câu 3 yêu cầu giữ biên dưới. Các ô của `Digital Filter Design1` điền `Lowpass`, `FIR: Window Hamming`, `Fs = 100000 Hz`, `Fc = 10000 Hz`, chọn bậc 200 để dải chuyển tiếp tách được hai vạch cách nhau 2 kHz. Bậc này là một cấu hình thực hành phù hợp; giáo trình để trống để người làm bài thiết kế. Đọc đáp ứng của bộ lọc tại 9 kHz và 11 kHz rồi mới chốt bậc. Nếu đề đổi thành giữ biên trên, dùng `Highpass` với tần số cắt nằm giữa hai biên và kiểm tra lại phổ. Đặt $f_c$ của sóng mang và $f_("lọc")$ trong các trường riêng, dù giá trị bằng nhau ở ví dụ này.

#am-figure("am-ssb-spectrum.jpg", [Phổ tại Spectrum Analyzer2 với bộ lọc chọn biên dưới. Vạch hữu ích nằm tại ±9 kHz, còn biên ở ±11 kHz bị suy giảm.])

=== Câu 4–5. Khai triển sau nhân và điền phổ đầu thu

Với hai nguồn sin, biểu thức lý tưởng của LSB là $0","5 cos(18000 pi t)$. Nhân với $sin(20000 pi t)$ ở phía thu:

$
  v_("LSB")(t)
  &=0","5 cos(18000 pi t) sin(20000 pi t) \
  &=0","25 sin(2000 pi t)+0","25 sin(38000 pi t).
$

Nếu giữ USB, thành phần phát là $-0","5 cos(22000 pi t)$. Khi nhân dao động nội, thành phần băng gốc vẫn là $0","25 sin(2000 pi t)$ và ảnh cao tần là $-0","25 sin(42000 pi t)$. Các dấu này theo cấu hình nguồn *sin*; nếu đề cho nguồn *cos* đồng pha, hai biên phát của DSB-SC đều có dấu cộng và dùng đẳng thức tích hai cos.

#am-table(
  (1fr, 1fr, 1fr),
  [*Vị trí đo*], [*Biên dưới LSB*], [*Biên trên USB*],
  [Sau `Product1`, `Spectrum Analyzer1`], [9 và 11 kHz], [9 và 11 kHz],
  [Sau lọc phát, `Spectrum Analyzer2`], [9 kHz], [11 kHz],
  [Sau nhân thu, `Spectrum Analyzer3`], [1 và 19 kHz], [1 và 21 kHz],
  [Sau lọc thu, `Spectrum Analyzer4`], [1 kHz], [1 kHz],
  caption: [Các vạch tần số tại bốn điểm đo của mô hình SSB],
)

`Digital Filter Design2` dùng `Lowpass`, `FIR: Window Hamming`, `Fs = 100000 Hz`, `Fc = 2000 Hz`, bậc 30. Tại `Scope2`, tín hiệu lý tưởng sau lọc có biên độ bằng một phần tư biên độ thông tin ở ví dụ này. Vẽ hai đường chu kỳ 1 ms, ghi biên độ và độ lệch quan sát được. Trễ của cả lọc phát và lọc thu góp vào lệch pha.

#am-figure("am-ssb-wave.png", [Đối chiếu tín hiệu thu LSB với nguồn trên Scope2. Hai đường cùng tần số 1 kHz.])

== AM DSB-SC qua kênh nhiễu trắng Gaussian

#doi-chieu-khoi("AWGN Channel", "Math Function", "Mean", "Display")

=== Câu 1–2. Loại điều chế và công suất phát

Mạch phát của Hình 2.4 nhân trực tiếp nguồn và sóng mang, vì vậy đây là DSB-SC. Hai vạch dương ở 4,8 và 5,2 kHz. Với các nguồn 1 V, công suất bình phương trung bình của mỗi thành phần biên là $(0","5)^2/2=0","125$; tích chéo giữa hai thành phần có trung bình bằng 0 trên một số nguyên chu kỳ chung. Tổng công suất chuẩn hóa là

$ P_s=(0","5)^2/2+(0","5)^2/2=0","25 " V²". $

Trị số tương đương là 0,25 W nếu quy ước tải 1 Ω. Nối nhánh trước kênh qua `Math Function` chọn `magnitude^2`, `Mean` bật `Running mean`, rồi đến `Display1`.

#am-figure("am-noise-model.png", [Mô hình AM có AWGN. Nhánh đo trên lấy trước kênh và nhánh đo dưới lấy tại đầu ra kênh.])

=== Câu 3–4. Công suất nhiễu, SNR và kết luận

Đặt `AWGN Channel` ở `Mode = Variance`, `Noise variance source = Parameter`, `Noise variance = 1`. Tín hiệu ở ngõ ra kênh là $r(t)=s(t)+n(t)$, với nhiễu cộng trắng Gaussian trung bình bằng 0. Công suất chuẩn hóa của nhiễu bằng phương sai, $P_n=1$ V². Kỳ vọng của `Display2` là $P_r=P_s+P_n=1","25$ V²; ảnh cho giá trị hữu hạn khoảng 1,249 V². Để đo riêng nhiễu, lấy $r-s$ bằng `Sum` có dấu `+-` rồi đo bình phương trung bình.

$
  "SNR"&=P_s/P_n=0","25/1=0","25, \
  "SNR"_("dB")&=10 log_10(P_s/P_n)=10 log_10(0","25) approx -6","02 " dB".
$

#am-figure("am-noise-display.png", [Hai số đo công suất bình phương trung bình trong lần chạy mẫu. Display1 đo tín hiệu sạch, Display2 đo tín hiệu cộng nhiễu.], width: 56%)

Sau kênh, nhân với dao động nội 1 V, 5 kHz rồi lọc thu `Lowpass`, `FIR: Window Hamming`, 30, `Fs = 50000 Hz`, `Fc = 300 Hz`. Trên `Scope2`, tín hiệu thu còn dao động nhiễu quanh dạng sin 200 Hz. Lọc thu làm suy giảm các thành phần nhiễu và ảnh trộn ngoài dải; SNR vừa tính là SNR trước giải điều chế.

#am-figure("am-noise-rx-wave.png", [Ảnh Scope2 buổi thực hành. Tín hiệu thu sau lọc còn nhiễu trong dải của phần thông tin 200 Hz.])

== Kiểm tra phép tính AM bằng Casio fx-580VN X

+ Bấm `MENU`, dùng phím điều hướng chọn *Tính toán* rồi bấm `=`. Sử dụng dấu chấm trên bàn phím để nhập số thập phân trong các ví dụ.
+ *Hệ số điều chế.* Bấm `( 6 − 4 ) ÷ ( 6 + 4 ) =`. Máy có thể hiện $1/5$. Bấm *S$⇔$D* để đọc $0","2$ rồi ghi kết quả $20%$ trên giấy. Khi vẽ cấu hình $mu=0","5$, nhập `( 15 − 5 ) ÷ ( 15 + 5 ) =` để đối chiếu.
+ *Tần số biên.* Nhập `5000 − 200 =` và `5000 + 200 =` để nhận 4.800 và 5.200 Hz. Sau nhân, nhập `2 × 5000 − 200 =` và `2 × 5000 + 200 =` để nhận 9.800 và 10.200 Hz. Tính $f_m$ và $2f_c$ riêng, bổ sung DC nếu dạng phát có sóng mang.
+ *Công suất và dB.* Nhập `2 × ( 0.5 ) x² ÷ 2 =` để có $P_s=0","25$. Sau đó bấm `10 × log  ( 0.25 ÷ 1 ) =` theo ô đang hiện, đóng ngoặc đối số log, nhận $-6","0205999$ dB. Dùng `log` cơ số 10.
+ *Đổi Hz sang rad/s.* Nhập `2 × π × 200 =` (dùng `SHIFT` và phím có ký hiệu $pi$). Kết quả $400 pi approx 1256","637$ rad/s. Khi viết biểu thức, giữ $400 pi$ để dễ đọc tần số 200 Hz. Nếu thế thời gian vào hàm lượng giác, vào `SHIFT` → `MENU (SETUP)` → *Đơn vị góc* → *Radian*.

== Khi đề đổi pha nguồn hoặc đổi thông số

Nếu đề cho $m(t)=2 cos(2 pi dot 250 t)$ V, mức cộng $C=4$ và sóng mang đơn vị $cos(2 pi dot 5000 t)$, đặt pha $pi/2$ cho cả hai khối phát sin và cho dao động nội. Tín hiệu có dạng $[4+2 cos(500 pi t)]cos(10000 pi t)$. Dùng $cos a cos b=[cos(a-b)+cos(a+b)]/2$ để tách các vạch sau điều chế:

$ s(t)=4 cos(10000 pi t)+cos(9500 pi t)+cos(10500 pi t). $

Vạch dương ở 4,75; 5 và 5,25 kHz. Đường bao có đỉnh cao 6 V, thấp 2 V, nên $mu=0","5$. Sau nhân lần nữa với cùng dao động nội, áp dụng $cos^2 a=(1+cos(2a))/2$:

$
  v(t)&=2+cos(500 pi t)+2 cos(20000 pi t) \
      &quad+0","5 cos(19500 pi t)+0","5 cos(20500 pi t).
$

Vạch ở 0; 0,25; 9,75; 10 và 10,25 kHz. Chọn lọc thu thông thấp với tần số cắt trên 250 Hz và đủ thấp để suy giảm 9,75 kHz. Một cấu hình bắt đầu là $f_s=50$ kHz, FIR Hamming bậc 30, $f_("lọc")=375$ Hz. Đầu ra lý tưởng là $2+cos(500 pi t)$ V. Nếu yêu cầu tín hiệu gốc, trừ 2 V rồi nhân đôi phần còn lại. Khi pha nguồn thay đổi, xác định lại dấu của các hạng bằng tích lượng giác trước khi chép biểu thức.

= Điều chế và giải điều chế FM <rev-fm>

== Phân biệt thông số mô hình và thông số của câu viết mã

Trong *Bài 3: Điều chế và giải điều chế FM*, mục B (trang in 2–5), ba câu khảo sát khâu phát dùng khối `FM Modulator Passband` có độ lệch tần số 1.000 Hz. Hai Câu 4 của giáo trình yêu cầu hoàn thiện chương trình MATLAB với $k_f=2000$ Hz/V. Với tín hiệu biên độ 1 V, hai giá trị suy ra hai độ lệch khác nhau. Trước khi viết phương trình và trước khi chạy, xác định rõ đang làm trường hợp nào.

#am-table(
  (1.22fr, 1fr, 1fr, 1fr),
  [*Trường hợp*], [*$k_f$ (Hz/V)*], [*$Delta f$ (Hz)*], [*$f_i$ (kHz)*],
  [Mô hình của Câu 1–3], [1.000], [1.000], [4 đến 6],
  [Chương trình của Câu 4], [2.000], [2.000], [3 đến 7],
  caption: [Hai bộ thông số FM theo bài giảng],
)

== Điều chế FM trong MATLAB Simulink

=== Câu 1. Lập phương trình và tính tần số tức thời

Các phương trình (1)–(3) trong Bài 3 cho quan hệ $f_i(t)=f_c+k_f m(t)$ và $theta(t)=2 pi f_c t+2 pi k_f integral_0^t m(tau) dif tau$ nếu pha ban đầu bằng 0. Với $m(t)=V_m sin(2 pi f_m t)$,

$
  integral_0^t m(tau) dif tau
  = V_m/(2 pi f_m) [1-cos(2 pi f_m t)].
$

Thế $V_m=V_c=1$ V, $f_m=500$ Hz, $f_c=5000$ Hz, $k_f=1000$ Hz/V. Độ lệch cực đại $Delta f=k_f V_m=1000$ Hz. Biểu thức cuối cùng cần ghi là

$
  y_("FM")(t)&=cos[10000 pi t+2(1-cos(1000 pi t))] " V". \
  f_i(t)&=5000+1000 sin(1000 pi t) " Hz".
$

Giữ hạng $1-cos(1000 pi t)$ để pha ban đầu đúng $0$ rad. Khoảng $4000 <= f_i(t) <= 6000$ Hz mô tả tần số tức thời. Dải tần quan sát trên phổ phụ thuộc các vạch biên.

=== Cài đặt và nối các cổng quan sát

#doi-chieu-khoi("Sine Wave", "FM Modulator Passband", "Scope", "Spectrum Analyzer")

+ Kéo `Sine Wave` kiểu `Time based`, đặt `Amplitude = 1`, `Bias = 0`, `Phase = 0`, `Frequency = 2*pi*500` rad/s, `Sample time = 1/50000` s. Chu kỳ thông tin là 2 ms.
+ Nối vào `FM Modulator Passband`, chọn `Carrier frequency (Hz) = 5000`, `Initial phase (rad) = 0`, `Frequency deviation (Hz) = 1000`. Chọn 2.000 Hz ở dòng cuối khi cần mô hình tương đương số liệu của Câu 4.
+ Đưa nguồn và đầu ra FM vào hai cổng của cùng một `Scope`. Đưa nguồn vào `Spectrum Analyzer` và đầu ra FM vào `Spectrum Analyzer1`. Thiết lập đúng tốc độ tín hiệu 50 kHz. Với mạch phát rời rạc, chạy thử trong 0,1 s, sau đó phóng vùng 0–10 ms trên Scope để vẽ.
+ Khối điều chế xử lý tín hiệu thông tin thực vô hướng. Nối đầu ra của nguồn thông tin trực tiếp vào khối FM; giá trị sóng mang đã được đặt bằng các trường của chính khối.

#am-figure("fm-model.png", [Mô hình MATLAB Simulink điều chế FM. Scope nhận hai tín hiệu, bộ phân tích phổ đo riêng trước và sau điều chế.], width: 82%)

=== Câu 2–3. Đọc phổ và vẽ dạng sóng

`Spectrum Analyzer1` có nhiều vạch quanh 5 kHz, cách nhau $f_m=500$ Hz, kèm cụm đối xứng quanh $-5$ kHz khi xem hai phía. Khi vẽ cụm dương, đánh dấu các vị trí 3,5; 4; 4,5; 5; 5,5; 6 và 6,5 kHz để nhận ra bước 500 Hz, rồi chép độ cao tương đối từ màn hình. Mức của vạch tại sóng mang phụ thuộc độ lệch tần số. Trục đứng cần ghi công suất hoặc mật độ phổ đúng đơn vị đang hiển thị.

#am-figure("fm-tx-spectrum.png", [Ảnh Spectrum Analyzer1 buổi thực hành. Các đỉnh trong cụm dương cách nhau 500 Hz.])

Khi vẽ từ Scope, vẽ $m(t)$ trước, đặt các mốc 0; 0,5; 1; 1,5 và 2 ms trên cả hai trục thời gian. Tại 0,5 ms thông tin đạt +1 V, tần số FM bằng 6 kHz và vạch sóng sít nhất. Tại 1,5 ms thông tin đạt −1 V, tần số bằng 4 kHz và vạch sóng thưa nhất. Tại 0, 1 và 2 ms, thông tin qua 0 V, tần số tức thời bằng 5 kHz. Biên độ tín hiệu FM giữ xấp xỉ ±1 V trên hình; dùng sự thay đổi khoảng cách giữa đỉnh để mô tả điều chế.

#am-figure("fm-tx-wave.png", [Ảnh Scope buổi thực hành. Phía có thông tin dương tương ứng đoạn FM dao động sít hơn.])

== Giải điều chế FM bằng tách sóng đường bao

=== Tính lần lượt đạo hàm, bình phương và phổ cần giữ

Đặt $theta(t)$ là pha tức thời đã tính ở khâu phát. Vì $theta'(t)=omega_c+2 pi k_f m(t)$, phương trình (4) của giáo trình cho

$ z(t)=(dif y_("FM"))/(dif t)=-V_c[omega_c+2 pi k_f m(t)] sin theta(t). $

Bình phương và thay $sin^2 theta=[1-cos(2 theta)]/2$ theo phương trình (5), được

$
  z^2(t)= V_c^2/2 [omega_c+2 pi k_f m(t)]^2 [1-cos(2 theta(t))].
$

Hạng chứa $cos(2 theta(t))$ là cụm cao tần cần suy giảm. Khai triển hạng tần số thấp còn lại rồi dùng $sin^2(2 pi f_m t)=[1-cos(4 pi f_m t)]/2$:

$
  z_("thấp")^2(t)
  &= C_0+A_1 sin(2 pi f_m t)-A_2 cos(4 pi f_m t), \
  C_0 &= V_c^2 omega_c^2/2 + pi^2 k_f^2 V_c^2 V_m^2, \
  A_1 &= 2 pi k_f omega_c V_c^2 V_m, quad
  A_2 = pi^2 k_f^2 V_c^2 V_m^2.
$

Như vậy, sau bình phương có DC, 500 Hz cần giữ, 1.000 Hz cần suy giảm và một cụm cao tần. Đặt $omega_c=10000 pi$ rad/s. Làm tròn ở bước cuối khi tính các hệ số theo trường hợp của đề:

#am-table(
  (1.2fr, 1fr, 1fr, 1fr),
  [*$k_f$ (Hz/V)*], [*$C_0$ (V²/s²)*], [*$A_1$ (V²/s²)*], [*$A_2$ (V²/s²)*],
  [1.000], [$51 dot 10^6 pi^2$], [$20 dot 10^6 pi^2$], [$10^6 pi^2$],
  [2.000], [$54 dot 10^6 pi^2$], [$40 dot 10^6 pi^2$], [$4 dot 10^6 pi^2$],
  caption: [Biên độ các thành phần giữ lại sau bình phương và lọc],
)

Sau lọc lý tưởng, $q(t)=C_0+A_1 sin(1000 pi t)$. Khâu chỉnh mức thực hiện $(q(t)-C_0)/(A_1/V_m)$ để thu $m(t)$ tính bằng V. Mô hình lấy mẫu có thể cho mức DC và biên độ khác công thức liên tục; cần đo và chỉnh theo kết quả đang chạy.

=== Câu 1. Dựng chuỗi thu và điền thông số bộ lọc

#doi-chieu-khoi("Derivative", "Discrete Transfer Fcn", "Math Function", "Sample and Hold", "Pulse Generator", "Rate Transition", "Digital Filter Design", "Subtract", "Divide")

+ Thực hiện phép đạo hàm của FM, sau đó nối vào `Math Function` chọn `square`. Dùng `Sample and Hold` chốt ở sườn lên, giá trị đầu 0. Cổng tín hiệu nhận đầu ra bình phương; cổng xung nhận `Pulse Generator`. Đặt `Pulse Generator` kiểu `Time based`, biên độ 1, `Period = 1/50000` s, `Pulse Width = 50` phần trăm, `Phase delay = 0`.
+ Đưa tín hiệu giữ mẫu vào `Rate Transition` với `Output port sample time = 1/50000` s. Với mô hình dùng `Derivative` như hình giáo trình, thiết lập `Fixed-step`, chọn `ode4 (Runge-Kutta)`, bước $10$ µs để bắt đủ sườn của xung chu kỳ $20$ µs, rộng $10$ µs. Nếu khối đạo hàm liên tục nhận FM rời rạc và cảnh báo, tái hiện phép $Delta u/Delta t$ bằng `Unit Delay` tại $T_s$, `Sum` dấu `+-` và `Gain` bằng `1/Ts`. Giữ nguyên thứ tự bình phương, lấy mẫu và lọc.
+ Tín hiệu mong muốn ở 500 Hz, tần số bội gần nhất ở 1.000 Hz, nên chọn $500 < f_("lọc") < 1000$ Hz. Một cấu hình chạy được là `Lowpass`, `FIR: Window Hamming`, `Fs = 50000 Hz`, `Fc = 750 Hz`, bậc 330. Với đáp ứng này, thành phần 500 Hz được giữ tốt và 1.000 Hz suy giảm mạnh. Với bộ lọc Butterworth bậc 12 được yêu cầu trong *câu viết mã*, chuẩn hóa theo Nyquist bằng $W_n=750/(50000/2)=0","03$.
+ Đặt `Spectrum Analyzer2` ngay sau lọc. Nối ngõ sau lọc vào `Add` hoặc `Sum` với dấu `+-` để trừ mức DC. Nối qua `Divide` để chia hệ số căn chỉnh biên độ, rồi đưa cả tín hiệu nguồn và tín hiệu đã chỉnh vào `Scope1`. `Spectrum Analyzer3` đo sau khâu hiệu chỉnh. Nếu dùng đúng sơ đồ đạo hàm liên tục của giáo trình, có thể thử các hằng số $1","942 dot 10^9$ và $6 dot 10^8$ ghi trên Hình 3.2 rồi đối chiếu Scope. Với cấu trúc sai phân, đo DC và độ khuếch đại trên đoạn đã xác lập của cấu hình mới.
+ Để đo trên Scope, chờ hết quá độ rồi đọc đỉnh cao $q_("max")$ và thấp $q_("min")$ trong cùng chu kỳ. Khi dạng sóng gần sin, chọn mức trừ xấp xỉ $(q_("max")+q_("min"))/2$ và hệ số chia xấp xỉ $(q_("max")-q_("min"))/(2 V_m)$, sau đó đo lại đầu ra. Khi méo còn lớn, kiểm tra trước hết phổ sau lọc, tần số cắt và chu kỳ xung lấy mẫu.

#am-figure("fm-rx-fixed.png", [Mô hình MATLAB Simulink thu FM bằng sai phân, bình phương, giữ mẫu, lọc, trừ DC và chia hệ số.])

=== Câu 2–3. Trình bày kết quả tại hai điểm đo khác nhau

Ở `Spectrum Analyzer2` (sau lọc, trước trừ DC), vẽ vạch một chiều và cặp ±500 Hz. Phần dư ở ±1.000 Hz tùy đáp ứng lọc; ở `Spectrum Analyzer3`, vạch DC thấp hơn sau căn chỉnh. Ở `Scope1`, nguồn và tín hiệu thu có chu kỳ 2 ms. Trễ do chuỗi giữ mẫu và lọc làm lệch vị trí các đỉnh, nên ghi độ trễ và đo biên độ trong đoạn xác lập. Đo độ trễ giữa hai đỉnh tương ứng bằng con trỏ thời gian trên Scope và ghi kết quả theo mili giây.

#am-figure("fm-rx-good-spectrum.jpg", [Spectrum Analyzer2 của mô hình dùng FIR Hamming. Vạch DC và cặp vạch thông tin ±500 Hz chiếm ưu thế.])

#am-figure("fm-rx-good-wave.png", [Scope1 của mô hình dùng FIR Hamming. Tín hiệu thu đã chỉnh mức, cùng chu kỳ với nguồn và còn trễ.])

== Hai câu hoàn thiện chương trình MATLAB theo giáo trình

Giáo trình yêu cầu rõ hai Câu 4 viết mã. Phần dưới điền các chỗ trống và giữ chuỗi phép toán tích phân, đạo hàm, bình phương, lọc, bỏ DC và chỉnh biên độ. Trong phiên thi chỉ làm điều chế, chạy đoạn thứ nhất. Nếu đề yêu cầu cả giải điều chế, đặt đoạn thứ hai nối ngay sau đoạn thứ nhất trong cùng chương trình hoặc chạy tiếp khi các biến đã có trong cùng phiên MATLAB.

=== Câu 4 phần điều chế. Điền các ô và vẽ ba tín hiệu

Dùng $T_s=1/50000$ s, $f_m=500$ Hz, $f_c=5000$ Hz, $k_f=2000$ Hz/V, $V_m=V_c=1$ V. Tích phân từng đoạn là `TP = trapz(to,mtt)`, với `to` từ 0 đến thời điểm đang xét và `mtt` bằng tín hiệu thông tin trên đoạn đó. Mẫu đầu tiên có tích phân bằng 0. Giá trị lý thuyết cần đối chiếu là

$ y_("FM",2)(t)=cos[10000 pi t+4(1-cos(1000 pi t))] " V". $

#block(breakable: true)[
```matlab
clear; close all; clc

% Câu 4 phần điều chế FM
ts = 1/50000;
fs = 1/ts;
t = 0:ts:0.1;
Vm = 1; fm = 500;
mt = Vm*sin(2*pi*fm*t);
Vc = 1; fc = 5000;
omegac = 2*pi*fc;
xct = Vc*cos(omegac*t);
kf = 2000;
yFM = zeros(size(t));
yFM(1) = Vc;
for i = 2:numel(t)
    to = t(1:i);
    mtt = Vm*sin(2*pi*fm*to);
    TP = trapz(to,mtt);
    yFM(i) = Vc*cos(omegac*t(i) + 2*pi*kf*TP);
end

fPhat = figure;
s = {mt, xct, yFM};
n = {'Thông tin', 'Sóng mang', 'Tín hiệu FM'};
for j = 1:3
    subplot(3,1,j)
    plot(t,s{j},'k','LineWidth',1.2); grid on
    axis([0 0.01 -1.2 1.2])
    title(n{j},'Color','k'); xlabel('Thời gian (s)'); ylabel('V')
end
```
]

Đoạn quan sát 0–10 ms có năm chu kỳ thông tin, mỗi chu kỳ 2 ms. Sau khi chạy, tín hiệu FM có biên độ đỉnh 1 V, đổi tần số theo thông tin với tần số tức thời từ 3 đến 7 kHz.

#am-figure("fm-code-tx.png", [Kết quả chạy đoạn MATLAB của Câu 4 phần điều chế. Ba đồ thị lần lượt là thông tin, sóng mang và FM với độ lệch 2 kHz.], width: 84%)

=== Câu 4 phần giải điều chế. Điền các ô và vẽ bốn tín hiệu

Trong Câu 4 phần thu, các ô thời gian, sóng mang, thông tin và tích phân điền như ở câu phát. Các ô tiếp theo là `yFM_dh = gradient(yFM,ts)` để lấy đạo hàm số cùng chiều dài vector và `yFM_bp = yFM_dh.^2` để bình phương từng mẫu. Tần số cắt của bộ lọc là 750 Hz. Giá trị điền đúng hai dòng khung đề là `[b,a] = butter(12,750/(fs/2),'low')` và `mDem = filter(b,a,yFM_bp)`. Nếu giữ tên `fc` trong khung đề, dòng `fc = 750` áp dụng từ phần lọc trở đi; sóng mang đã được tính với 5.000 Hz.

Đoạn thực thi bên dưới giữ nguyên lời gọi `butter` và `filter` của giáo trình. Sau lọc, tính trung bình trên cả dãy, trừ trung bình rồi chia cho cực đại dương. Chỉ lấy đoạn từ mẫu 4.500 đến 5.000 để vẽ theo khung đề. #link("https://www.mathworks.com/help/signal/ref/butter.html")[Trợ giúp thiết kế lọc Butterworth của MathWorks].

#block(breakable: true)[
```matlab
% Câu 4 phần giải điều chế FM, nối sau đoạn trên
yFM_dh = gradient(yFM,ts);
yFM_bp = yFM_dh.^2;
fLoc = 750;
Wn = fLoc/(fs/2);
[b,a] = butter(12,Wn,'low');
mDem = filter(b,a,yFM_bp);
mDem = mDem - mean(mDem);
mDem = mDem./max(mDem);

idx = 4500:5000;
fThu = figure;
s = {mt, xct, yFM, mDem};
n = {'Thông tin', 'Sóng mang', 'Tín hiệu FM', 'Tín hiệu thu'};
for j = 1:4
    subplot(4,1,j)
    plot(1000*t(idx),s{j}(idx),'k','LineWidth',1.2); grid on
    title(n{j},'Color','k'); xlabel('Thời gian (ms)'); ylabel('V')
end
```
]

Khoảng mẫu 4.500–5.000 ứng với 89,98–99,98 ms vì mẫu thứ nhất tại $t=0$. Chu kỳ tín hiệu thu vẫn khoảng 2 ms. Phép lấy trung bình và chia theo cực đại dùng toàn bộ đoạn 0–0,1 s theo giáo trình, nên phần hiển thị cuối có thể còn lệch mức hoặc có biên độ hơi khác 1 V do ảnh hưởng quá độ và đáp ứng bộ lọc.

#am-figure("fm-code-rx-lecture.png", [Kết quả chạy đoạn MATLAB của Câu 4 phần giải điều chế, với `butter` và `filter` theo khung đề. Bốn vệt dùng chung đoạn thời gian cuối.])

== Kiểm tra nhanh phép tính FM trên Casio fx-580VN X

+ Vào `MENU`, chọn *Tính toán*. Với độ lệch của mô hình, bấm `5000 − 1000 =` và `5000 + 1000 =` để lấy 4.000 Hz và 6.000 Hz. Với câu viết mã, thay 1000 bằng 2000 để nhận 3.000 Hz và 7.000 Hz.
+ Bấm `1 ÷ 50000 × 10^6 =` để nhận $20$ µs. Phép $1/f$ có kết quả SI theo giây; nhân $10^6$ để hiển thị bằng µs. Bấm `1 ÷ 500 × 10^3 =` để thấy chu kỳ thông tin 2 ms.
+ Bấm `750 ÷ ( 50000 ÷ 2 ) =`. Nếu máy hiện $3/100$, dùng *S$⇔$D* để đọc $0","03$. Giá trị này điền vào lời gọi `butter`; trường `Fc` theo Hz trong Simulink vẫn nhập 750.
+ Khi kiểm tra $f_i$ tại $t=0","5$ ms, cài *Radian* và nhập `5000 + 1000 × sin( 2 × π × 500 × 0.0005 ) =`. Kết quả là 6.000 Hz. Thế 0.0015 s để kiểm tra 4.000 Hz. Ghi cả công thức và phép thế số vào bài thi.


== Kiểm tra nhanh khi kết quả FM chưa đúng

#am-table(
  (1fr, 1.75fr),
  [*Biểu hiện trên Scope hoặc phổ*], [*Việc cần làm trước khi gọi giảng viên*],
  [Sóng thông tin sai chu kỳ hoặc phổ thông tin sai vị trí], [Kiểm tra trường rad/s của Sine Wave và mốc thời gian. Tần số 500 Hz tương ứng chu kỳ 2 ms.],
  [Hai tín hiệu trên Scope có tần số giống nhau ở mọi thời điểm], [Kiểm tra dây vào FM và `Frequency deviation`. Đo số đỉnh ở hai đoạn quanh đỉnh dương và đỉnh âm của thông tin.],
  [Scope1 sau giải điều chế là đường ngang], [Xem đầu ra từng khâu: sau đạo hàm, sau bình phương, sau Sample and Hold. Kiểm tra xung tới cổng kích, mức xung, `Phase delay`, bước bộ giải, và thời gian lấy mẫu sau Rate Transition.],
  [Nguồn và tín hiệu thu cùng tần số nhưng khác pha và biên độ], [So chu kỳ trên đoạn xác lập, đo độ trễ theo mốc trục thời gian rồi kiểm tra bộ lọc và hệ số chia. Nếu tâm tín hiệu lệch khỏi 0 V, đo lại mức DC sau lọc.],
  [Vạch 1.000 Hz còn cao hơn mức mong đợi], [Đo đáp ứng hai điểm 500 và 1.000 Hz, xác nhận `Fs = 50000 Hz` và `Fc = 750 Hz`. Thử cấu hình lọc của bài và ghi lại bậc lọc đã chạy.],
  caption: [Các bước đọc lại tham số khi mô hình FM sai dạng],
)
