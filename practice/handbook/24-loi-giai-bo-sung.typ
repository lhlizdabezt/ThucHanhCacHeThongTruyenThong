#import "phieu-loi-giai.typ": nhac-de
#import "config.typ": tab, tbl
#import "hinh-ly-thuyet.typ": conv-taps, nrz, ve-song-dai-qua

#pagebreak(weak: true)
#pagebreak(weak: true)
== L27. OOK qua AWGN với nguồn lệch xác suất <giai-l27>
#nhac-de("27")

=== Câu 1. Cấu hình, đấu dây và chạy

+ Làm theo @lap-ook. Trong `Bernoulli Binary Generator` nhập `Probability of a zero = 0.75`, `Sample time = 1/1000`, `Samples per frame = 1`, đầu ra double. Hai `Sine Wave` đều dùng biên độ 1, pha và Bias bằng 0, `Frequency (rad/sec) = 2*pi*10000`, `Sample time = 1/100000`. Nguồn bit vào Product phát/1, sin phát vào Product phát/2.
+ Nối Product phát → `AWGN Channel` → Product thu/1. Nối sin thu → Product thu/2. AWGN dùng `Mode = Signal to noise ratio (Eb/No)`, `Number of bits per symbol = 1`, `Input signal power = 0.125` W và `Symbol period (s) = 0.001` sau khi bật `Specify symbol duration in seconds`. Giữ đường phát sạch để lấy tín hiệu chuẩn cho Scope2/2. Dùng cổng sau kênh cho nhánh thu.
+ Nối Product thu → `Digital Filter Design` (FIR Equiripple, `Fs = 100000` Hz, `Fpass = 1500` Hz, `Fstop = 6000` Hz, `Apass = 1` dB, `Astop = 50` dB) → `Relay` (bật 0,3, tắt 0,2, ra 1/0) → `Zero-Order Hold`. Hai khối cuối đặt `Sample time = 0.001` s. `Scope2` nhận nguồn, Product phát, Product thu, lọc, Relay và giữ mẫu.
+ Dùng solver cố định rời rạc bước 10 µs. Đấu nguồn và ngõ Zero-Order Hold vào Tx/Rx rồi vào Find Delay như @lap-so. Chạy đường sạch để kiểm tra trễ 1 bit trước. Thay mức AWGN lần lượt 4 và 8 dB. Nối `Error Rate Calculation` với Display qua cổng `Port`. Tắt ngưỡng dừng theo lỗi nếu đề yêu cầu cửa sổ cố định, cùng thời gian chạy và cách loại mẫu đầu ở hai lượt.

=== Câu 2. Công suất và tín hiệu sau bộ nhân

Vì bit 1 chiếm $1-0","75=0","25$ số bit và mỗi bit có đúng 10 chu kỳ mang, công suất chuẩn hóa của sin khi bật là $1^2/(2 times 1)=0","5$ W. Khi bit 0, công suất bằng 0. Suy ra

$
  P_"vào kênh" & = 0","25 times 0","5 + 0","75 times 0 = 0","125 " W", \
           T_b & = 1/1000 = 1 " ms", quad N=100000/1000=100 " mẫu/bit".
$

Với $b(t)$ giữ ở từng khe, nhân đúng pha ở thu cho
$
  b(t) sin^2(20000 pi t)=b(t)/2-b(t)/2 cos(40000 pi t).
$
Lọc suy giảm thành phần 20 kHz và cho phần băng gốc gần $b/2$. Khi vùng mức cao đạt 0,5 vượt 0,3, Relay bật. Vùng 0 V thấp hơn 0,2 làm Relay tắt.

=== Câu 3–4. Vệt quan sát, căn trễ và hai giá trị BER

#let l27-ticks = ((0, [0]), (1, [1]), (2, [2]), (3, [3]), (4, [4]))
#figure(
  stack(
    nrz((1, 0, 0, 1), [Bit phát], ticks: l27-ticks, unit: [ms], show-slots: true),
    ve-song-dai-qua(
      (([Bit 1], 10, 1, 0deg), ([Bit 0], 10, 0, 0deg), ([Bit 0], 10, 0, 0deg), ([Bit 1], 10, 1, 0deg)),
      ([0], [1], [2], [3], [4]),
    ),
    nrz(
      (1, 0, 0, 1),
      [Sau lọc lý tưởng (V)],
      ticks: l27-ticks,
      unit: [ms],
      show-slots: true,
      levels: ([0], [0,5]),
      show-values: false,
    ),
  ),
  caption: [Bit phát, tín hiệu OOK và mức sau lọc của L27 với cùng các mốc thời gian],
)

Vẽ đúng 10 chu kỳ sin biên độ 1 V từ 0 đến 1 ms và từ 3 đến 4 ms. Giữa 1 và 3 ms vẽ đường ngang 0 V. Vệt sau lọc lý tưởng đi qua các mức `0,5; 0; 0; 0,5` V. Trên hình thực tế, đánh dấu chỗ vượt ngưỡng 0,3 và 0,2 sau quá độ. Trước đếm lỗi, bộ đo phải ghép bit nguồn thứ $i$ với bit thu của cùng khe. Nếu lệch khe, hai bit của hai lần phát khác nhau có thể bị đếm là một lỗi.

Với số liệu tự luận, $303/2000=0","1515=15","15%$, còn $112/2000=0","056=5","6%$. Chênh lệch là 9,55 điểm phần trăm. Trên fx-580VN X, nhập `303 ÷ 2000 =`, bấm *S$⇔$D* để đọc thập phân, sau đó `Ans × 100 =`. Lặp lại với 112. Số đếm trong đề lấy từ MATLAB Simulink R2025b với seed nguồn 67, seed AWGN 42, thời gian dừng 2 s và trễ 1 bit.

#pagebreak(weak: true)
== L28. BFSK đổi thứ tự tần số và đo BER <giai-l28>
#nhac-de("28")

=== Câu 1. Dựng ngõ phát và thu theo nhãn bit

+ Dùng @lap-bfsk, đặt `Bernoulli Binary Generator` chu kỳ `1/2000` s, xác suất 0 bằng 0,5 và một mẫu/khung. Nhánh trực tiếp từ nguồn mang bit 1, vào Product1/1. `Constant = -1` vào Add1/2 cùng nguồn vào Add1/1, sau Add1 dùng `Gain = -1` trước Product2/1 để có $1-b$. Ở Product1/2 dùng `Sine Wave1` tần số `2*pi*18000`. Ở Product2/2 dùng `Sine Wave2` tần số `2*pi*12000`. Bốn nguồn sin đều biên độ 1, pha và Bias bằng 0, `Sample time = 1/240000` s.
+ Hai Product phát đi vào Add2/1 và Add2/2, `List of signs = ++`. Lắp `AWGN Channel` từ Add2 đến điểm rẽ chung của Product thu/1. Tạo `Sine Wave3` tần số 18 kHz nối Product thu bit 1/2 và `Sine Wave4` tần số 12 kHz nối Product thu bit 0/2. AWGN chọn Eb/No, bit/ký hiệu bằng 1, thời gian ký hiệu `1/2000` s, công suất 0,5 W.
+ Sau mỗi Product thu là `Integrate and Dump` cỡ 120, offset 0, bỏ xuất trung gian. Đấu tổng 18 kHz vào cổng dương của Add3, tổng 12 kHz vào cổng âm. Đấu `Relay` ngưỡng bật 1, tắt 0, mức 1/0, rồi `Zero-Order Hold`. Cả hai cùng chu kỳ 0,5 ms. Solver rời rạc bước `1/240000` s. Scope theo @lap-bfsk, đổi nhãn nhánh 1 thành 18 kHz và nhánh 0 thành 12 kHz, giữ thứ tự. Đo trễ sạch rồi so bit sau giữ mẫu.

=== Câu 2. Tích lũy và vẽ

$
      T_b & =1/2000=0","5 " ms", quad N=240000/2000=120, \
  f_1 T_b & =9 " chu kỳ", quad f_0 T_b=6 " chu kỳ".
$

Tích cùng tần số cho $sin^2$ có thành phần trung bình 1/2 nên tổng 120 mẫu bằng 60. Tích chéo cho hai cos tại $18-12=6$ và $18+12=30$ kHz. Chúng đi hết 3 và 15 chu kỳ trong 0,5 ms, nên tổng chéo bằng 0. Dùng bảng để vẽ hai vệt tích lũy theo khe ở mô hình lý tưởng. Với Scope thực, các tổng xuất sau khi đủ mẫu nên cần dời theo mốc đo.

#tbl(
  tab(
    (1.2fr, .7fr, .9fr, .9fr, 1fr),
    table.header([Khoảng (ms)], [Bit], [Tổng 18 kHz], [Tổng 12 kHz], [Hiệu]),
    [0 đến 0,5],
    [1],
    [60],
    [0],
    [60],
    [0,5 đến 1],
    [0],
    [0],
    [60],
    [−60],
    [1 đến 1,5],
    [1],
    [60],
    [0],
    [60],
    [1,5 đến 2],
    [0],
    [0],
    [60],
    [−60],
  ),
  [Các mức cùng một cửa sổ tích lũy của BFSK L28],
)

#let l28-ticks = ((0, [0]), (1, [0,5]), (2, [1,0]), (3, [1,5]), (4, [2,0]))
#figure(
  stack(
    nrz((1, 0, 1, 0), [Bit phát], ticks: l28-ticks, unit: [ms], show-slots: true),
    nrz(
      (1, 0, 1, 0),
      [Tổng nhánh 18 kHz],
      ticks: l28-ticks,
      unit: [ms],
      show-slots: true,
      levels: ([0], [60]),
      show-values: false,
    ),
    nrz(
      (0, 1, 0, 1),
      [Tổng nhánh 12 kHz],
      ticks: l28-ticks,
      unit: [ms],
      show-slots: true,
      levels: ([0], [60]),
      show-values: false,
    ),
  ),
  caption: [Giá trị tích lũy gán theo khe phát của L28. Trên Scope thực, dịch theo trễ đã đo.],
)

=== Câu 3–4. Băng thông, công suất và số lỗi

$
       W_"gốc" & = (1+0","5) times 2000/2=1500 " Hz", \
  f_"mép dưới" & =12000-1500=10500 " Hz", \
  f_"mép trên" & =18000+1500=19500 " Hz", \
       W_"qua" & =19500-10500=9000 " Hz".
$

Một sóng mang luôn hoạt động, nên $P_s=1^2/(2 times 1)=0","5$ W. Trên máy tính, nhập `(1 + 0.5) × 2000 + (18000 − 12000) =` để kiểm tra 9.000 Hz. Hai BER tự luận là $199/2000=0","0995$ và $35/2000=0","0175$, đo khi chạy 1 s, seed nguồn 67, seed AWGN 42 và trễ 1 bit. Nếu đổi dấu cổng trừ, hiệu $+60$ của bit 1 thành $-60$ và hiệu $-60$ của bit 0 thành $+60$. Sau khi căn trễ, hai vệt bit ở kênh sạch đảo nhau. Kiểm tra nhánh theo bit mà nó đại diện trước khi chỉnh ngưỡng.

#pagebreak(weak: true)
== L29. PCM–TDM ba luồng có kích thước khác nhau <giai-l29>
#nhac-de("29")

=== Câu 1. Lắp phát, tách và khôi phục

+ Tạo ba `Sine Wave` kiểu thời gian có tần số góc lần lượt `2*pi*1000`, `2*pi*2000`, `2*pi*3000`, biên độ 1, Bias 0, pha 0, `Sample time = 0`. Từng nguồn vào cổng dữ liệu `Sample and Hold/1`. Một `Pulse Generator` loại `Time based` đi vào cả ba cổng kích, biên độ 1, chu kỳ `1/8000` s, rộng 50%, trễ 0. Ba khối giữ mẫu lấy sườn lên với giá trị đầu 0. Ba `Rate Transition` sau giữ mẫu cùng nhịp ra `1/8000` s.
+ Trên các luồng 1, 2 và 3, dùng `Uniform Encoder` và `Integer to Bit Converter` theo thứ tự 4, 5, 8 bit. Peak 1, không dấu, MSB trước. Nối luồng 2 → `Vector Concatenate/1`, luồng 3 → cổng 2, luồng 1 → cổng 3. Chọn `Mode = Vector`, 3 cổng. Nối đầu ra vào `Unbuffer` dùng chung, rồi `Buffer` 17 phần tử, chồng lấp 0.
+ Nối `Buffer` vào `Multiport Selector`, chọn Rows, điền `{1:5,6:13,14:17}`. Cổng ra 1 (luồng 2) → bộ đổi bit 5 và giải lượng tử 5. Cổng ra 2 (luồng 3) → bộ đổi bit 8 và giải lượng tử 8. Cổng ra 3 (luồng 1) → bộ đổi bit 4 và giải lượng tử 4. Tất cả `Bit to Integer Converter` chọn không dấu, MSB trước và kiểu ra `uint8`. `Uniform Decoder` đặt Peak 1, Saturate, double. Mỗi nhánh nối qua `Analog Filter Design` thông thấp Butterworth bậc 5, `2*pi*3500` rad/s.
+ Dùng solver `ode4` bước `1/1088000` s nếu chỉ trải nối tiếp đường tổng. Cắm `Scope` tổng nhận xung, từng vector từ mã và dây sau Unbuffer. Dùng ba `Scope` hai cổng để đối chiếu từng nguồn với đầu ra lọc tương ứng. Cắm `Probe` tại dây nối tiếp tổng. Chạy 0,02 s, đọc một khung đầy đủ sau khởi tạo. Thao tác ghép và tách tham khảo @lap-pcm-tdm.

=== Câu 2–3. Tốc độ và khung tại mẫu thứ hai

$
                        T_F & = 1/8000 = 125 " µs", \
  (R_(b,1),R_(b,2),R_(b,3)) & = (4,5,8) times 8000 \
                            & = (32000,40000,64000) " bit/s", \
                    R_"TDM" & = 17 times 8000 = 136000 " bit/s", \
                    T_"bit" & = 1/136000 approx 7","35294 " µs".
$

Theo thứ tự 2–3–1, hai mốc đổi khe là $5 T_"bit" approx 36","76471$ µs và $(5+8) T_"bit" approx 95","58824$ µs. Khung kết thúc tại 125 µs. Thay $t=1/8000$ vào ba sin được $sin(pi/4)$, $sin(pi/2)$ và $sin(3pi/4)$. Dùng $Delta=2/L$ để xác định khoảng.

#tbl(
  tab(
    (.67fr, 1.15fr, 1.14fr, 1.63fr, .80fr),
    table.header([Luồng], [Mẫu (V)], [Bước $Delta$ (V)], [Khoảng hoặc giới hạn], [Từ mã]),
    [1],
    [0,70711],
    [0,125],
    [$0","625 <= x < 0","75$, $q=13$],
    [1101],
    [2],
    [1],
    [0,0625],
    [Mức sát biên trên, $q=31$],
    [11111],
    [3],
    [0,70711],
    [0,0078125],
    [$0","703125 <= x < 0","7109375$, $q=218$],
    [11011010],
  ),
  [Mã không dấu tính từ khoảng lượng tử trong đề L29],
)

Khung trên dây là *`11111 11011010 1101`*. Khi bấm Casio, chọn Radian và tính `sin(π ÷ 4) =`. Tính `(Ans + 1) ÷ (2 ÷ 256) =` để đọc khoảng 218,5097. Mẫu ở giữa biên khoảng 218 và 219, dùng mã 218. Vào Base-N, nhập 218 trong DEC rồi chuyển BIN, đọc tám bit.

#figure(
  nrz(
    (1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 0, 1, 0, 1, 1, 0, 1),
    [Khe 2–3–1, từ trái sang phải],
    ticks: ((0, [0]), (5, [36,765]), (13, [95,588]), (17, [125])),
    unit: [µs],
    show-slots: true,
  ),
  caption: [Một khung nối tiếp `11111110110101101` của đề L29, tính từ mốc đầu khung],
)

#pagebreak(weak: true)
=== Câu 4. Tìm vị trí dây bị đổi

Ngay sau Unbuffer chung, Probe đọc $7","35294$ µs/bit. Sau Buffer, ngõ ra đổi mỗi 125 µs/khung. Nếu thứ tự tần số sau lọc bị đổi, kiểm tra thứ tự cổng vào Vector Concatenate và ánh xạ các cổng ra Multiport Selector tới ba nhánh giải lượng tử. Dùng ba từ biết trước để kiểm tra độc lập cả hai nhóm kết nối.

#figure(image("figures/l29-routing-demo.png", width: 100%),
  caption: [Kiểm tra riêng ghép và tách khung L29 trên MATLAB Simulink. Ba Constant cấp từ mã ở mẫu thứ hai. Từ trái sang phải, bốn khối giữa là Vector Concatenate, Unbuffer, Buffer và Multiport Selector. Ba Display đọc theo thứ tự luồng 2–3–1.])

#pagebreak(weak: true)
== L30. Mã chập ba ngõ ra và bit đuôi <giai-l30>
#nhac-de("30")

=== Câu 1. Sơ đồ và thiết lập nguồn

Nếu trạng thái trước dịch là $(a,b,c)$, mắc $u,a,c$ vào cổng XOR thứ nhất, $u,b$ vào cổng XOR thứ hai và lấy trực tiếp $a$ làm ngõ ra thứ ba. Sau khi đọc mọi ngõ, trạng thái chuyển sang $(u,a,b)$. Viết hệ số đầy đủ từ bậc 0 đến bậc 3 được `1101`, `1010`, `0100`. Trên fx-580VN X, vào Base-N, chọn BIN bằng phím log rồi nhập từng số và nhấn *=*. Nhấn ln để chuyển sang OCT, đọc 15, 12 và 4.

#figure(conv-taps, caption: [Đường lấy nhánh của ba đa thức sinh trong đề L30])

+ Kéo `Repeating Sequence`. Điền `Time values = (0:8)/12` và `Output values = [0 1 1 0 1 0 0 0 0]`. Số cuối chốt mốc bắt đầu lượt kế. Nối qua `Rate Transition` có nhịp ra `1/12` s. Sau Rate Transition, đặt thêm `Relay` với cả hai ngưỡng bằng 0,5, đầu ra 1 và 0, `Sample time = 1/12` s. Tắt phát hiện giao điểm 0. Relay quyết định lại mức nhị phân vì nội suy của Repeating Sequence có thể trả giá trị rất gần 1 hoặc 0 ở mốc có sai số làm tròn. Nối ngõ Relay đến Encoder và cổng 1 Scope.
+ Ở `Convolutional Encoder`, chọn `Trellis structure = poly2trellis(4,[15 12 4])`, liên tục, trạng thái đầu 0 và đủ ba ngõ mã. Nối vector 3 bit tới `Unbuffer` rồi nối dây bit ra cổng 2 Scope. Solver rời rạc bước `1/36` s. Đặt `Stop time = 8/12` s và đọc trong nửa khoảng mở bên phải $[0;8/12)$.

=== Câu 2. Từng bước cập nhật trạng thái

#tbl(
  tab(
    (.67fr, .84fr, 1.07fr, 1.1fr, 1.07fr),
    table.header([Bước], [Bit vào], [Trước dịch], [Ba bit mã], [Sau dịch]),
    [1],
    [0],
    [000],
    [000],
    [000],
    [2],
    [1],
    [000],
    [110],
    [100],
    [3],
    [1],
    [100],
    [011],
    [110],
    [4],
    [0],
    [110],
    [111],
    [011],
    [5],
    [1],
    [011],
    [000],
    [101],
    [6],
    [0 đuôi],
    [101],
    [001],
    [010],
    [7],
    [0 đuôi],
    [010],
    [010],
    [001],
    [8],
    [0 đuôi],
    [001],
    [100],
    [000],
  ),
  [Trạng thái bộ mã qua năm bit tin và ba bit đuôi của L30],
)

Ví dụ tại bước 5, $u=1$ và $(a,b,c)=(0,1,1)$, nên $v_1=1⊕0⊕1=0$, $v_2=1⊕1=0$, $v_3=0$. Trạng thái mới là `101`. Phần tin sinh *`000 110 011 111 000`* và phần đuôi sinh *`001 010 100`*. Trên dây nối tiếp, MATLAB Simulink đọc được 24 bit *`000110011111000001010100`*.

=== Câu 3–4. Dạng sóng và kiểm tra thu

Tốc độ mã bằng $12/(1/3)=36$ bit/s. Chu kỳ bit tin là $1/12$ s và bit mã là $1/36$ s. Thời gian phát cả đoạn bằng $8/12=24/36=2/3$ s. Bit đuôi bắt đầu tại $5/12$ s, tương ứng sau 15 bit mã.

#figure(
  stack(
    nrz(
      (0, 1, 1, 0, 1, 0, 0, 0),
      [Tin và ba bit đuôi],
      ticks: ((0, [0]), (2, [0,167]), (4, [0,333]), (5, [0,417]), (6, [0,500]), (8, [0,667])),
      show-slots: true,
    ),
    nrz(
      (0, 0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0),
      [Dòng mã],
      ticks: ((0, [0]), (6, [0,167]), (12, [0,333]), (15, [0,417]), (18, [0,500]), (24, [0,667])),
      show-slots: true,
    ),
    spacing: 6pt,
  ),
  caption: [Hai vệt L30, với các nhãn thời gian làm tròn đến 1 ms],
)

Khi thêm thu, nối `Unbuffer` → `Buffer` cỡ 3, chồng lấp 0 → `Viterbi Decoder`, cùng `poly2trellis(4,[15 12 4])`, quyết định cứng, liên tục, traceback 10. Nối `Find Delay` giữa bit tin sau Relay và bit giải mã. Nhịp bit tin là $1/12$ s nên nếu cấu hình đo được 11 mẫu thì trễ $11/12 approx 0","9167$ s. Chạy qua thời điểm này và qua phần tin cần đối chiếu, rồi đặt giá trị đã đo vào `Receive delay`. Khi vẽ phần mã, vẫn đánh dấu mốc đuôi $5/12$ s ở phía phát.

#metadata(none) <giai-l30-cuoi>
