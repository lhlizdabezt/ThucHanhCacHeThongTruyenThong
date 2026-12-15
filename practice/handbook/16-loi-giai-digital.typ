#import "phieu-loi-giai.typ": nguon-bit-thu, nhac-de
#import "config.typ": ink, tab

#import "hinh-ly-thuyet.typ": ve-song-dai-qua

#pagebreak(weak: true)
== L19. OOK, giải điều chế và căn trễ thu <giai-l19>
#nhac-de("19")

=== Câu 1 · Mô hình và các điểm kiểm tra

+ Đặt `Bernoulli Binary Generator` với `Probability of zero = 0.5`, `Samples per frame = 1` và `Sample time = 1/2000` s. Dựng mô hình rời rạc bước cố định $1/160000$ s. Đoạn `0110` trong đề dùng để tính và vẽ. Khi nguồn phát ngẫu nhiên, đọc dãy thực tế ở vệt nguồn để so với ngõ ra.
+ Đặt hai `Sine Wave` dạng theo thời gian, cùng `Amplitude = 1`, `Frequency (rad/sec) = 2*pi*16000`, Bias và pha 0, `Sample time = 1/160000` s. Thêm hai `Product` hai cổng. Bit nguồn và sin phát đi vào cổng 1 và 2 của Product phát. Ngõ OOK của Product phát đi vào Product thu/1, sin thu vào Product thu/2.
+ Sau bộ nhân thu đặt `Digital Filter Design` loại thông thấp. Một cấu hình phù hợp là FIR equiripple, tần số lấy mẫu 160 kHz, mép thông 3 kHz, mép chắn 12 kHz, độ gợn 1 dB và suy hao dải chắn 50 dB. Mép thông giữ vùng thấp của dữ liệu, còn thành phần quanh $2f_c=32$ kHz nằm sâu trong dải chắn.
+ Nối qua `Relay` bật ở 0,3, tắt ở 0,2, mức ra tương ứng 1 và 0. Đặt chu kỳ cập nhật của `Relay` và `Zero-Order Hold` bằng $1/2000$ s. Giá trị ra của `Zero-Order Hold` được giữ suốt một bit. Sáu ngõ Scope thu lần lượt là bit nguồn, OOK, sau bộ nhân thu, sau thông thấp, sau Relay và sau giữ mẫu. Nối bit nguồn đến `Tx` và `sRef`, bit sau giữ mẫu đến `Rx` và `sDel`. Đưa ngõ đếm lỗi và ngõ đo trễ ra hai `Display` riêng. Sơ đồ gốc ở @digital-ook và Hình 5.5 của [8].
+ #nguon-bit-thu("[0 1 1 0]", "1/2000")

=== Câu 2 · Nhịp bit và dạng sóng

Chu kỳ bit và số chu kỳ sóng mang trong một bit là
$
  T_b = 1/2000 " s" = 0","5 " ms", quad
  N_c = f_c T_b = 16000/2000 = 8.
$
Đặt $b(t)$ bằng 0 hoặc 1 trong từng khoảng bit. Tín hiệu phát và tín hiệu sau nhân thu lần lượt là
$
  s(t) &= b(t) sin(2 pi times 16000 t), \
  v(t) &= b(t) sin^2(2 pi times 16000 t) \
       &= b(t)/2 - b(t)/2 cos(2 pi times 32000 t).
$
Sau thông thấp, mức xác lập tiến đến 0 trong bit 0 và 0,5 trong bit 1. Các sườn sau lọc chuyển mức trong một khoảng ngắn nên ngưỡng Relay cần nằm giữa hai vùng đã xác lập. Đoạn `0110` có hai bit 1 liền nhau, cho một đoạn sóng mang liên tục dài 1 ms với 16 chu kỳ. Hai khoảng ở hai đầu bằng 0.

#figure(ve-song-dai-qua(
  (([0], 8, 0, 0deg), ([1], 8, 1, 0deg), ([1], 8, 1, 0deg), ([0], 8, 0, 0deg)),
  ([0], [0,5], [1], [1,5], [2]), samples: 80,
), caption: [Dạng tín hiệu OOK tính từ đoạn bit 0110 của L19. Các vạch đứng cách nhau một chu kỳ bit.])

#pagebreak(weak: true)
=== Câu 3 · Băng thông danh định

OOK mang một bit trên mỗi ký hiệu, nên $R_s=2000$ baud. Dùng hệ số roll-off 0,25 theo đề, ta được
$
  W_"gốc" &= (1+0","25) times 2000/2 = 1250 " Hz", \
  W_"qua" &= 2 W_"gốc" = 2500 " Hz", \
  f_"thấp" &= 16000-1250 = 14750 " Hz", \
  f_"cao" &= 16000+1250 = 17250 " Hz".
$
Nếu khảo sát trên mô hình, đặt `Rolloff factor = 0.25` trong bộ lọc tạo dạng xung phát và thu. Đặt máy phân tích phổ dải gốc sau lọc phát, máy phân tích dải qua sau bộ nhân phát. Mép 14,75 và 17,25 kHz là các mép danh định của cụm phổ dương.

=== Câu 4 · Sửa phép đếm lỗi

Số liệu giả định trong đề cho $500/1000=0","5=50%$. `Find Delay` báo 1 mẫu bit, tương ứng 0,5 ms. Đổi `Receive delay` từ `0` thành `1`. Chạy lại và so bit nguồn với bit sau `Zero-Order Hold` trên cùng Scope. Trong lượt không nhiễu, khi các quyết định thu khớp bit phát sau căn trễ thì bộ đếm báo 0 lỗi. `Find Delay` đo số mẫu của chuỗi bit đi vào khối, nên giá trị nhập là 1 tại bộ đếm bit.

*Casio fx-580VN X.* Chọn `MENU` → `Tính toán`. Nhập lần lượt `1÷2000`, `16000÷2000`, `(1+0.25)×2000÷2` và `500÷1000`. Bấm `=` sau mỗi biểu thức. Đổi kết quả thời gian sang ms và tỉ lệ sang phần trăm như hướng dẫn ở @casio.

#pagebreak(weak: true)
== L20. BFSK, tích lũy theo hai tần số <giai-l20>
#nhac-de("20")

=== Câu 1 · Mô hình và nhịp quyết định

+ Đặt `Bernoulli Binary Generator` với xác suất 0 bằng 0,5, một bit mỗi khung và `Sample time = 1/500` s. Nối nguồn đến Product phát 9 kHz/1 và `Add1/1`. Nối `Constant = -1` đến Add1/2, đặt dấu `++`. Nối Add1 qua `Gain = -1` đến Product phát 14 kHz/1. Nối sin phát vào cổng 2 của mỗi Product tương ứng. Hai Product đi vào `Add2` dấu `++`.
+ Ở thu, dùng một sóng tham chiếu đúng 9 kHz và một sóng đúng 14 kHz. Cả bốn khối sin dùng biên độ 1 V, pha 0 và `Sample time = 1/140000` s. Với khối có tần số tính theo rad/s, nhập `2*pi*9000` ở nhánh 9 kHz và `2*pi*14000` ở nhánh 14 kHz. Đặt bước cơ sở mô phỏng rời rạc bằng $1/140000$ s.
+ Nối Add2 rẽ vào cổng 1 của cả hai Product thu. Nối từng sin tham chiếu thu vào cổng 2 của đúng Product. Chu kỳ bit là $T_b=1/500=2$ ms, nên mỗi cửa sổ có $N=f_s T_b=140000/500=280$ mẫu. Nối mỗi Product thu qua một `Integrate and Dump` cỡ 280 mẫu, offset 0, bỏ xuất trung gian. Nối tổng $S_9$ đến cổng 1 và $S_14$ đến cổng 2 của `Add3` dấu `+-`. Nối Add3 qua `Relay` (bật 1, tắt 0, mức 1/0) rồi tới `Zero-Order Hold`. Hai khối cuối đặt `Sample time = 1/500` s.
+ `Scope1` xem bit nguồn, nhánh phát 9 kHz, nhánh phát 14 kHz và Add2. `Scope2` xem hai tổng thu, hiệu và hai tín hiệu sau nhân. `Scope3` so bit nguồn, quyết định sau Relay và bit sau giữ mẫu. Nối nguồn và bit thu sau giữ mẫu vào `Find Delay/sRef`, `sDel` và `Error Rate Calculation/Tx`, `Rx` theo cùng thứ tự. Nối Display vào từng đầu ra. Chọn thời gian chạy 0,05 s rồi phóng khoảng vài bit.
+ #nguon-bit-thu("[1 0 0 1]", "1/500")

=== Câu 2 · Hai giá trị tích lũy

Trong $2$ ms có $9000 times 0","002=18$ chu kỳ ở nhánh bit 1 và $14000 times 0","002=28$ chu kỳ ở nhánh bit 0. Tích chéo của hai sóng là
$
  sin(2 pi times 9000 t) sin(2 pi times 14000 t)
  = 1/2 [cos(2 pi times 5000 t)-cos(2 pi times 23000 t)].
$
Trong cửa sổ 2 ms, hai thành phần của tích chéo có lần lượt 10 và 46 chu kỳ. Lấy đều 280 mẫu trên cửa sổ cho tổng của từng thành phần bằng 0. Tích cùng tần số là $sin^2(2 pi f t)$, có phần trung bình $1/2$ trên số chu kỳ nguyên. Tổng nhánh trùng tần là $280/2=140$.

#figure(tab((1fr, 1fr, 1fr, 1.2fr, 1fr),
  table.header([Bit phát], [$S_9$], [$S_14$], [$d=S_9-S_14$], [Bit thu]),
  [1], [140], [0], [$+140$], [1],
  [0], [0], [140], [$-140$], [0],
), kind: table, caption: [Tổng tích lũy lý tưởng của hai nhánh BFSK trong L20.])

#figure(ve-song-dai-qua(
  (([1 · 9 kHz], 18, 1, 0deg), ([0 · 14 kHz], 28, 1, 0deg)),
  ([0], [2], [4]), samples: 280,
), caption: [Hai khoảng bit đầu của L20. Mức biên độ giữ như nhau khi đổi tần số.])

#pagebreak(weak: true)
=== Câu 3 · Độ lệch tần và băng thông

Khoảng cách giữa hai sóng mang là 5 kHz. Tần số giữa bằng $(9+14)/2=11","5$ kHz, độ lệch mỗi nhánh là $Delta f = (14-9)/2=2","5$ kHz. Với $R_s=500$ baud và $r=0","5$,
$
  W_"gốc" &= (1+0","5) times 500/2 = 375 " Hz", \
  f_"thấp, ngoài" &= 9000-375=8625 " Hz", \
  f_"cao, ngoài" &= 14000+375=14375 " Hz", \
  W_"qua" &= 14375-8625 = 5750 " Hz".
$
Tính theo công thức giáo trình cho cùng kết quả $W_"qua"= (1+0","5) times 500 + 2 times 2500 = 5750$ Hz. Trong mô hình đo phổ theo Hình 5.8, đặt hai lọc tạo dạng xung giống nhau trên nhánh $b$ và $1-b$, dùng một máy phân tích sau lọc phát và một máy sau bộ cộng dải qua.

=== Câu 4 · Đổi đúng dấu hiệu quyết định

Với số liệu giả định 1.000 lỗi trên 1.000 bit, BER đang bằng 1. Khi tính $S_14-S_9$, bit 1 cho hiệu $-140$ và bit 0 cho $+140$, nên Relay gán ngược nhãn. Nối lại để khối trừ ra $S_9-S_14$. Theo bảng lý tưởng, cả hai giá trị bit được quyết định đúng. Sau khi căn trễ, BER của lượt không nhiễu lý tưởng bằng 0.

*Casio fx-580VN X.* Trong `Tính toán`, nhập `140000÷500`, `(14000−9000)÷2`, `(1+0.5)×500÷2` rồi `(14000+375)−(9000−375)`. Đọc lần lượt 280 mẫu, 2.500 Hz, 375 Hz và 5.750 Hz. Xem @casio về cách nhập dấu ngoặc và tách các kết quả theo đơn vị.

#pagebreak(weak: true)
== L21. BPSK, ánh xạ pha và quyết định cứng <giai-l21>
#nhac-de("21")

=== Câu 1 · Ghi bộ thông số và kéo mạch

+ Đặt `Bernoulli Binary Generator` với `Probability of a zero = 0.5`, `Sample time = 1/1500` s và một bit mỗi khung. Nối nguồn đến `BPSK Modulator Baseband`, chọn `Phase offset (rad) = 0`. Ánh xạ là $0 arrow.r +1$ và $1 arrow.r -1$. Nối bộ điều biến tới `Complex to Real-Imag`, chọn `Output = Real`, rồi nối ngõ thực tới Product phát/1.
+ Cả hai `Sine Wave` dùng `Amplitude = 1`, `Frequency (rad/sec) = 2*pi*18000`, pha và Bias 0, `Sample time = 1/180000` s. Nối sin phát vào Product phát/2. Nối Product phát vào Product thu/1 và sin thu vào Product thu/2. Dùng bước cơ sở rời rạc $1/180000$ s.
+ Đưa tích thu đến `Integrate and Dump`. BPSK có một bit mỗi ký hiệu, nên $R_s=1500$ baud. Đặt $N=180000/1500=120$ mẫu, offset 0 và chỉ xuất tổng cuối cửa sổ. Qua `Real-Imag to Complex` với ngõ thực và phần ảo cố định 0. Đặt `BPSK Demodulator Baseband` ở `Hard decision`, pha 0.
+ Trên `Scope1` nối ký hiệu dải gốc, sóng mang và tín hiệu sau bộ nhân phát. Trên `Scope2` nối bit phát, sau bộ nhân thu, sau tích lũy và bit thu. Dùng `Find Delay` để đọc độ trễ và đặt `Receive delay` trước khi đếm lỗi. Theo cấu hình tích lũy từng bit, kiểm tra trễ một bit trên hai dãy. Sơ đồ tham chiếu ở @digital-bpsk và Hình 5.9 của [8].
+ #nguon-bit-thu("[1 0 1 1 0]", "1/1500")

=== Câu 2 · Biểu thức theo bit và dạng sóng

Đặt $a(t)=1-2b(t)$. Với $T_b=1/1500$ s, số chu kỳ sóng mang mỗi bit là $18000/1500=12$. Biểu thức dải qua và sau nhân thu là
$
  s(t) &= a(t) sin(2 pi times 18000 t), \
  v(t) &= a(t) sin^2(2 pi times 18000 t) \
       &= a(t)/2 [1-cos(2 pi times 36000 t)].
$
Thành phần 36 kHz có 24 chu kỳ trong một bit nên tổng cos trên 120 mẫu bằng 0. Khối `Integrate and Dump` cho $120a/2=60a$. Với `10110`, đọc lần lượt $(-60,+60,-60,-60,+60)$. Vẽ ngõ tích lũy sau một cửa sổ bit. Hai bit đầu ở dải qua có pha $pi$ và 0 so với sin chuẩn.

#figure(ve-song-dai-qua(
  (([1 · pha $pi$], 12, 1, 180deg), ([0 · pha 0], 12, 1, 0deg)),
  ([0], [$2/3$], [$4/3$]), samples: 120,
), caption: [Hai khoảng bit đầu của L21 theo ánh xạ BPSK trong Simulink. Hai đoạn có cùng tần số và ngược pha.])

=== Câu 3 · Băng thông

Với $R_s=1500$ baud và $r=0","6$, ta tính
$
  W_"gốc" &= (1+0","6) times 1500/2 = 1200 " Hz", \
  W_"qua" &= 2 times 1200 = 2400 " Hz", \
  f_"thấp" &= 18000-1200 = 16800 " Hz", \
  f_"cao" &= 18000+1200 = 19200 " Hz".
$
Để đo bằng `Spectrum Analyzer` theo [8], chèn `Raised Cosine Transmit Filter` sau bộ điều chế dải gốc, roll-off 0,6. Đo dải gốc ở ngõ thực sau lọc và dải qua ở ngõ ra `Product` phát.

=== Câu 4 · Cấu hình pha thu bị sai

Khi pha phát bằng 0 và pha thu là $pi$, hai miền nhãn đổi chỗ, dãy quyết định thành `01001`. Đặt `Phase offset (rad) = 0` ở `BPSK Demodulator Baseband` để thu lại `10110`. Nếu đề dùng quy ước của Hình 5.3 [8], đặt cùng pha $pi$ ở hai đầu.

*Casio fx-580VN X.* Trong `Tính toán`, nhập `180000÷1500` để tìm 120 mẫu, rồi `Ans÷2` để kiểm tra độ lớn 60 của tổng. Nhập `(1+0.6)×1500÷2` cho 1.200 Hz, sau đó tính $18000-1200$ và $18000+1200$ như ở @casio.

#pagebreak(weak: true)
== L22. QPSK, hai nhánh thu và phép đo BER <giai-l22>
#nhac-de("22")

=== Câu 1 · Mô hình và nhịp ký hiệu

+ Đặt nguồn Bernoulli với xác suất 0 bằng 0,5, `Sample time = 1/6000` s và `Samples per frame = 2`. Mỗi khung hai bit tạo một ký hiệu. Vì vậy $T_b=1/6000$ s, $R_s=6000/2=3000$ baud, $T_s=1/3000$ s. Tại `QPSK Modulator Baseband` chọn đầu vào bit, Gray và `Phase offset (rad) = pi/4`.
+ Nối QPSK phát vào `Complex to Real-Imag` có hai ngõ ra. Nối $I$ vào Product phát I/1, $Q$ vào Product phát Q/1. Đặt bốn `Sine Wave` cùng biên độ 1 V, tần số `2*pi*24000` rad/s, Bias 0, chu kỳ mẫu `1/240000` s. Nhập pha `0, pi/2, 0, pi/2` theo thứ tự phát I, phát Q, thu I, thu Q. Nối mỗi sin vào cổng 2 của Product cùng tên. Nối hai tích phát vào `Add` dấu `++`, rồi rẽ đầu ra Add vào cổng 1 của cả hai Product thu.
+ Dùng bước rời rạc $1/240000$ s. Nối từng Product thu đến một `Integrate and Dump`, nhập $N=f_s/R_s=240000/3000=80$ mẫu, offset 0 và bỏ xuất trung gian. Nối tổng I và tổng Q vào cổng thực và cổng ảo của `Real-Imag to Complex`. Nối ngõ phức sang `QPSK Demodulator Baseband`, chọn đầu ra bit, Gray, pha `pi/4` và `Hard decision`.
+ Đưa vào `Scope1` khung bit, $I$, $Q$ và dải qua. Dùng hai `Unbuffer` để xem bit phát và bit thu nối tiếp ở `Scope2`. Nếu cần xác nhận dấu hai tổng, nối ngõ tích lũy vào Scope bổ sung. Kiểm tra bằng `Find Delay`: một ký hiệu trễ tương ứng hai bit. Xem @digital-qpsk và Hình 5.11 của [8].
+ #nguon-bit-thu("[0 0 1 0 1 1 0 1]", "1/6000", group: true)

=== Câu 2 · Chòm sao và hai vệt đầu

Tín hiệu dải qua là $s(t)=I sin(2 pi times 24000 t)+Q cos(2 pi times 24000 t)$. Trong $1/3000$ s có $24000/3000=8$ chu kỳ sóng mang. Hai thành phần chéo khi nhân lại với sóng thu cộng bằng 0 trên cửa sổ. Thành phần bình phương trên mỗi nhánh có trung bình $1/2$, nên tổng hai nhánh là $S_I=40I$ và $S_Q=40Q$. Mỗi thành phần lý tưởng có độ lớn $40/sqrt(2)=20 sqrt(2)$.

#figure(tab((1fr, 1fr, 1fr, 1fr, 1.4fr),
  table.header([Cặp bit], [Dấu $I$], [Dấu $Q$], [Góc pha], [Dấu $(S_I,S_Q)$]),
  [00], [$+$], [$+$], [$pi/4$], [$(+,+)$],
  [10], [$+$], [$-$], [$7 pi/4$], [$(+,-)$],
  [11], [$-$], [$-$], [$5 pi/4$], [$(-,-)$],
  [01], [$-$], [$+$], [$3 pi/4$], [$(-,+)$],
), kind: table, caption: [Bốn ký hiệu Gray và dấu các tổng quyết định trong L22.])

Hai ký hiệu đầu được mô tả bằng sin pha $pi/4$ và sin pha $7pi/4$ theo thứ tự. Ranh giới ở $1/3$ ms, kết thúc ký hiệu thứ hai ở $2/3$ ms.

#figure(ve-song-dai-qua(
  (([00 · pha $pi/4$], 8, 1, 45deg), ([10 · pha $7pi/4$], 8, 1, 315deg)),
  ([0], [$1/3$], [$2/3$]), samples: 80,
), caption: [Hai ký hiệu đầu của L22 theo sóng sin làm mốc. Sườn chuyển pha nằm tại ranh giới ký hiệu.])

=== Câu 3 · Phân biệt cửa sổ bit và ký hiệu

Nếu tính theo $T_b$, bạn đó đặt $240000/6000=40$ mẫu. Cửa sổ 40 mẫu kết thúc sau nửa ký hiệu QPSK, khiến mỗi nhánh xuất hai tổng trong một ký hiệu. Bộ giải điều chế có thể quyết định lặp hai lần cho cùng một cặp bit và nhịp bit thu bị sai. Đặt cả hai nhánh về 80 mẫu, xem lại hai dãy ở Scope sau Unbuffer rồi mới chốt trễ.

=== Câu 4 · AWGN và số liệu BER giả định

Trong mô hình dải gốc theo Hình 5.14 của [8], đặt nguồn 200 bit mỗi khung nếu dùng cấu hình khảo sát của bài giảng. Kênh nhận ký hiệu phức chuẩn hóa, nên đặt công suất vào 1 W (tham chiếu trên $1 Omega$), hai bit/ký hiệu và chu kỳ ký hiệu $T_s=1/3000$ s. Nối hai luồng bit đã trải khung vào bộ đếm theo thứ tự phát, thu. Xem @digital-ber nếu cần cấu hình phép đếm dừng.

Vì $E_s=2 E_b$, cùng một mức nhiễu ứng với
$
  (E_s\/N_0)_"dB" = 6 + 10 log_10(2) approx 9","0103 " dB".
$
Chia số lỗi cho số bit ở từng lượt, được
$
  "BER"_6 &= 96/40000=2","4 times 10^(-3)=0","24%, \
  "BER"_8 &= 8/40000=2 times 10^(-4)=0","02%.
$
Với số liệu đề cho, tăng $E_b\/N_0$ thêm 2 dB làm BER đo được giảm 12 lần. Cả hai số liệu đều có cùng mẫu số 40.000 bit đã đối chiếu.

*Casio fx-580VN X.* Trong `Tính toán`, nhập `240000÷(6000÷2)` để kiểm tra 80 mẫu, `6+10×log(2)` để đổi sang khoảng 9,0103 dB, rồi `96÷40000` và `8÷40000`. Bấm `=` sau từng biểu thức, đổi sang thập phân và nhân 100 nếu cần ghi theo phần trăm. Xem @casio về thao tác logarit và phím đổi dạng hiển thị.
