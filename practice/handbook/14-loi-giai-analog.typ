#import "phieu-loi-giai.typ": nhac-de
#import "config.typ": ink, blue, tab, tbl

#let al-spectrum(points, span, top-value, name) = layout(size => {
  let x0 = 51pt
  let w = size.width - 76pt
  let y0 = 78pt
  let h = 43pt
  let stroke = 0.6pt + ink
  box(width: size.width, height: 104pt)[
    #set text(10.5pt)
    #set par(first-line-indent: 0pt, justify: false)
    #place(top + left, strong(name))
    #place(top + left, dy: 19pt, [Biên độ đỉnh (V)])
    #place(top + left, dx: x0, dy: y0 - h - 2pt, line(end: (0pt,h+2pt),stroke:stroke))
    #place(top + left, dx: x0, dy: y0, line(length:w,stroke:stroke))
    #place(top + left, dx: x0 - 12pt, dy: y0+3pt, [0])
    #place(top + right, dy: y0+12pt, [$f$ (kHz)])
    #for (f, a, f-label, a-label) in points {
      let x = x0 + w * (f/span)
      let rise = h * (a/top-value)
      place(top + left, dx: x, dy: y0 - rise, line(end: (0pt,rise), stroke: 1.3pt + blue))
      place(top + left, dx: x - 17pt, dy: y0 - rise - 13pt, box(width: 34pt, align(center, a-label)))
      place(top + left, dx: x - 19pt, dy: y0+5pt, box(width: 38pt, align(center, f-label)))
    }
  ]
})

#let l14-fi = layout(size => {
  let x0 = 55pt
  let w = size.width - 82pt
  let y-middle = 56pt
  let a = 28pt
  let pen = 0.6pt + ink
  box(width: size.width, height: 120pt)[
    #set text(10.5pt)
    #set par(first-line-indent: 0pt, justify: false)
    #place(top + left, [$f_i$ (kHz)])
    #place(top + left, dx: x0, dy: 16pt, line(end: (0pt,78pt),stroke:pen))
    #place(top + left, dx: x0, dy: 94pt, line(length:w,stroke:pen))
    #place(top + right, dy: 109pt, [$t$ (ms)])
    #for (mark, mark-label) in ((-1,[6,5]),(0,[8]),(1,[9,5])) {
      let y = y-middle - a*mark
      place(top + left, dx: x0 - 35pt, dy:y - 5pt, box(width:28pt,align(right,mark-label)))
      place(top + left, dx: x0, dy:y, line(length:w,stroke:(paint:luma(65%),thickness:.48pt,dash:"dashed")))
    }
    #for (j,l) in ((0,[0]),(1,[0,4]),(2,[0,8]),(3,[1,2]),(4,[1,6])) {
      let x = x0 + w*(j/4)
      place(top + left, dx: x, dy:91pt, line(end:(0pt,6pt),stroke:pen))
      place(top + left, dx: x - 17pt, dy:99pt, box(width:34pt,align(center,l)))
    }
    #for j in range(64) {
      let x = x0+w*(j/64)
      let y = y-middle - a*calc.sin(360deg*j/64)
      let dy = -a*(calc.sin(360deg*(j+1)/64)-calc.sin(360deg*j/64))
      place(top + left,dx:x,dy:y,line(end:(w/64,dy),stroke:1.35pt+blue))
    }
  ]
})

#pagebreak(weak: true)
== L11. Thu kết hợp AM DSB-SC <giai-l11>
#nhac-de("11")

*Câu 1 (5 điểm).* Thêm ba `Sine Wave` kiểu `Time based` theo @l11-nguon. Đặt cùng chu kỳ $T_s=1/90000$ s, `Bias = 0`. Dùng solver `Fixed-step`, `discrete`, bước $T_s$, `Stop time = 0.10` s. Thêm hai `Product` hai cổng. Nối tin và sóng mang phát vào Product1/1 và /2. Nối ngõ Product1 vào Product2/1, dao động nội vào /2. Nối Product2 vào `Digital Filter Design`, chọn `Lowpass`, `FIR: Window Hamming`, `Filter order = 30`, `Fs = 90000`, `Fc = 1500`, bật `Scale Passband` và bấm `Design Filter`. [5, Hình 2.2]

#tbl(tab(
  (1.12fr, 1fr, 1.35fr, .83fr),
  [*Nguồn*], [*Biên độ (V)*], [*Tần số góc (rad/s)*], [*Pha (rad)*],
  [Tin], [2], [$1500 pi$], [0],
  [Sóng mang], [1,5], [$18000 pi$], [0],
  [Dao động nội], [1], [$18000 pi$], [0],
), [Nguồn sin của mô hình DSB-SC ở L11.]) <l11-nguon>

Nối ba vệt của Scope phía phát lần lượt với nguồn tin, sóng mang và tín hiệu phát. Scope phía thu có vệt sau nhân, sau lọc và có thể lặp lại vệt tin để so biên độ. Nối ba bộ phân tích phổ ở sau `Product1`, sau `Product2` và sau lọc. Quan sát 0–6 ms trên Scope để thấy hơn bốn chu kỳ thông tin. Biên độ tín hiệu phát co về 0 mỗi lần nguồn tin qua 0. Tín hiệu thu có chu kỳ xấp xỉ 1,333 ms và có trễ. Với cấu hình FIR này, kiểm tra đáp ứng ở 750 Hz cho độ lớn khoảng 0,9553. Thành phần 750 Hz ở ngõ lọc khoảng 1,43 V đỉnh.

*Câu 2 (2 điểm).* Dùng tích hai hàm sin. Tần số phía thấp là $9000-750=8250$ Hz, phía cao là $9000+750=9750$ Hz. Hệ số mỗi biên theo độ lớn là $(2 times 1","5)/2=1","5$ V. Thay hệ số, tần số và dấu:

$
  s(t)=1","5cos(16500 pi t)-1","5cos(19500 pi t).
$

Dấu trừ của biên trên tương ứng với lệch pha $pi$ rad của thành phần cos đó. Vẽ hai vạch dương 8,25 và 9,75 kHz theo độ lớn. Sóng mang 9 kHz bị triệt.

#figure(
  al-spectrum(((8.25,1.5,[8,25],[1,5]),(9.75,1.5,[9,75],[1,5])),12,1.9,[Sau Product1]),
  caption: [Phổ biên độ một phía của tín hiệu phát L11. Chiều cao vạch là biên độ đỉnh của thành phần thời gian.],
)

*Câu 3 (2 điểm).* Với dao động nội đồng pha, đặt $u(t)=s(t)sin(18000 pi t)$. Dùng $sin^2 a=(1-cos(2a))/2$ rồi tách tích $sin a cos b$. Kết quả là

$
  u(t)&=3sin(1500 pi t)sin^2(18000 pi t) \
      &=1","5sin(1500 pi t)+0","75sin(34500 pi t)-0","75sin(37500 pi t).
$

Lọc giữ thành phần 750 Hz, suy giảm các ảnh tại $18000-750=17250$ Hz và $18000+750=18750$ Hz. Theo lọc lý tưởng, ngõ ra là $1","5sin(1500 pi t)$ V. Nhân thêm gain $2/1","5=4/3$ để khôi phục biên độ 2 V. Khi đối chiếu Scope, có thể căn chỉnh theo biên độ đã đo ở 750 Hz. Trên Casio, vào *Tính toán*, nhấn `2 ÷ 1.5 =` để lấy $4/3$, rồi bấm phím đổi phân số/thập phân nếu cần hệ số thập phân 1,3333.

*Câu 4 (1 điểm).* Tăng pha LO lên $pi/2$ biến LO thành $cos(18000 pi t)$. Phép nhân cho $u(t)=1","5sin(1500 pi t)sin(36000 pi t)$, chỉ có vạch 17,25 kHz và 18,75 kHz. Sau lọc, thành phần 750 Hz lý tưởng bằng 0. Đưa `Phase` của LO về 0 hoặc tách cùng nguồn sóng mang sang nhánh thu và đặt `Gain = 1/1.5` trên nhánh LO để sóng nội có biên độ 1 V.

#pagebreak(weak: true)
== L12. AM SSB chọn biên trên <giai-l12>
#nhac-de("12")

*Câu 1 (5 điểm).* Theo Hình 2.3 [5], đặt ba `Sine Wave` kiểu `Time based`, pha $pi/2$, `Bias = 0` để tạo cos, đồng thời đặt `Sample time = 1/120000` s. Nguồn tin có biên độ 2 V, `Frequency = 2*pi*1250` rad/s. Sóng mang và dao động nội có biên độ 1 V, `Frequency = 2*pi*12000` rad/s. Dùng solver rời rạc bước $1/120000$ s. Chạy thử 0,10 s để tách rõ hai biên. Hai tần số bên là $f_("-")=12000-1250=10750$ Hz và $f_("+")=12000+1250=13250$ Hz, nên chọn tần số cắt nằm giữa, $f_("cắt phát")=12000$ Hz.

#tbl(tab(
  (1.05fr,1.68fr,1fr),
  [*Khâu*], [*Cấu hình*], [*Đo phổ*],
  [Nhân phát], [`Product1/1` nhận tin, /2 nhận sóng mang phát.], [`Spectrum Analyzer1`],
  [Chọn USB], [`Digital Filter Design` nhận ngõ Product1. Chọn Highpass, FIR Hamming, bậc 200, $F_s=120$ kHz, $F_c=12$ kHz.], [`Spectrum Analyzer2`],
  [Nhân thu], [`Product2/1` nhận ngõ lọc USB, /2 nhận dao động nội.], [`Spectrum Analyzer3`],
  [Lọc thu], [`Digital Filter Design` thứ hai nhận ngõ Product2. Chọn Lowpass, FIR Hamming, bậc 30, $F_s=120$ kHz, $F_c=2","5$ kHz.], [`Spectrum Analyzer4`],
), [Thứ tự khối và vị trí đo phổ theo mô hình chọn biên trên.])

Nhấn `Design Filter` ở cả hai bộ lọc, dùng tùy chọn `Scale Passband`. Nối hai nhánh so sánh nguồn và tín hiệu thu vào Scope. Tại `Spectrum Analyzer2`, kiểm tra vạch 13,25 kHz trội so với vạch 10,75 kHz. Đáp ứng của bộ lọc phát đã chọn tại hai tần số này lần lượt xấp xỉ 1,002 và 0,00167. Scope thu cho chu kỳ 0,8 ms và lệch thời gian so với nguồn. Biên độ thu thực tế còn chịu độ lợi tại 1,25 kHz của lọc thu.

*Câu 2 (2 điểm).* Dùng $cos a cos b=[cos(a-b)+cos(a+b)]/2$. Hệ số nguồn 2 nhân biên độ sóng mang 1 rồi chia đôi cho từng biên. Vì vậy

$
  s_("SC")(t) &= cos(21500 pi t)+cos(26500 pi t), \
  s_("USB")(t)&= cos(26500 pi t) " V".
$

Giá trị lý tưởng của mỗi vạch trước lọc là 1 V đỉnh. Sau lọc chọn biên, giữ vạch 13,25 kHz trong trường hợp lý tưởng. Vạch 10,75 kHz trên màn hình có thể còn một phần nhỏ do đáp ứng hữu hạn của lọc.

#figure(
  stack(
    dir: ttb,
    al-spectrum(((10.75,1,[10,75],[1]),(13.25,1,[13,25],[1])),16,1.25,[Trước lọc chọn biên]),
    al-spectrum(((13.25,1,[13,25],[1]),),16,1.25,[Sau lọc chọn biên trên, lý tưởng]),
  ),
  caption: [Hai phổ biên độ một phía của L12 có cùng thang tần số.],
)

*Câu 3 (2 điểm).* Khi nhân USB với $cos(24000 pi t)$, thành phần hiệu là $13250-12000=1250$ Hz và thành phần tổng là $13250+12000=25250$ Hz. Ta được

$ u(t)=0","5cos(2500 pi t)+0","5cos(50500 pi t). $

Lọc thu giữ 1,25 kHz có biên độ 0,5 V đỉnh theo lý tưởng. Gain phục hồi là $2/0","5=4$. Nếu căn cho mô hình hữu hạn, trước tiên đo biên độ đỉnh của tín hiệu đã qua lọc trên phần xác lập.

*Câu 4 (1 điểm).* Đổi `Digital Filter Design1` thành `Lowpass`. Giữ $12$ kHz làm tần số cắt và giữ bậc 200 cho ví dụ này. Vạch phát được giữ là 10,75 kHz. Phép nhân với dao động nội tạo ảnh cao tần tại $10750+12000=22750$ Hz. Thành phần 1,25 kHz được giữ ở ngõ thu. Trên Casio, tại *Tính toán* bấm `12000 + 1250 =` rồi `Ans + 12000 =` cho 13.250 Hz và 25.250 Hz của USB. Với LSB bấm `12000 − 1250 =` rồi `Ans + 12000 =` để có 10.750 Hz và 22.750 Hz.

#pagebreak(weak: true)
== L13. AM DSB-SC qua kênh AWGN <giai-l13>
#nhac-de("13")

*Câu 1 (5 điểm).* Thêm ba `Sine Wave` kiểu `Time based` theo Hình 2.4 [5]. Đặt Bias và pha 0, `Sample time = 1/60000` s. Nguồn tin biên độ 2 V, tần số `2*pi*400`. Sóng mang phát và dao động nội cùng biên độ 1 V, `2*pi*6000` rad/s. Nối tin và sóng mang phát vào `Product1/1` và /2. Nối `Product1` → `AWGN Channel` → `Product2/1`, nối dao động nội vào `Product2/2`. Kênh đặt `Mode = Variance`, `Noise variance source = Parameter`, `Noise variance = 0.20`. Nối Product2 đến `Digital Filter Design`, chọn Lowpass FIR Hamming, bậc 30, `Fs = 60000`, `Fc = 600` Hz, nhấn `Design Filter`. Dùng solver rời rạc bước `1/60000` s.

#tbl(tab(
  (1fr,1.5fr,1.35fr),
  [*Nhánh đo*], [*Nguồn của nhánh*], [*Chuỗi khối đo*],
  [`Display1`], [Sau `Product1`, ngay trước AWGN.], [`Math Function: magnitude^2` → `Mean` → `Display1`.],
  [`Display2`], [Sau AWGN, trước `Product2`.], [`Math Function: magnitude^2` → `Mean` → `Display2`.],
), [Hai nhánh đo trên mạch L13. Mỗi khối Mean bật Running mean cho luồng mẫu vô hướng.])

Đưa tin, sóng mang và tín hiệu trước nhiễu vào Scope phía phát. Scope phía thu so tin gốc với ngõ lọc. Nếu đo phổ ở bốn điểm như Hình 2.4, nối trước AWGN, sau AWGN, sau nhân thu và sau lọc. Chạy khoảng 0,2 s hoặc đủ dài để công suất trung bình ổn định, sau đó phóng vùng vài chu kỳ tin để quan sát tín hiệu thu.

*Câu 2 (2 điểm).* Từ tích $2sin(800 pi t)sin(12000 pi t)$, tín hiệu phát là

$ s(t)=cos(11200 pi t)-cos(12800 pi t) " V". $

Hai vạch dương ở 5,6 và 6,4 kHz, mỗi thành phần có biên độ đỉnh 1 V. Khi tính trung bình trên số nguyên chu kỳ chung, tích chéo trung bình bằng 0, bình phương mỗi thành phần trung bình bằng $1^2/2$. Do đó

$
  P_s &= 1^2/2 + 1^2/2 = 1 " V²", quad P_n = 0","20 " V²", \
  "SNR" &= P_s/P_n=5, \
  "SNR"_("dB") &= 10 log_10(5) approx 6","99 " dB".
$

Công suất bình phương trung bình của AWGN bằng phương sai vì nhiễu trung bình bằng 0. Nếu đề quy ước tải 1 Ω, hai trị số công suất tương ứng là 1 W và 0,20 W.

*Câu 3 (2 điểm).* `Display1` đo riêng tín hiệu sạch, khoảng 1,000 V². `Display2` đo tín hiệu cộng nhiễu, khoảng 1,196 V², gần kỳ vọng $1+0","20=1","20$ V². Làm phép trừ cho ước lượng trên đoạn mẫu hữu hạn. Thế các số đo:

$
  hat(P)_n &= 1","196-1","000=0","196 " V²", \
  hat("SNR") &= 1/0","196 approx 5","102, \
  hat("SNR")_("dB") &=10 log_10(1/0","196) approx 7","08 " dB".
$

Trên Casio, vào *Tính toán*, bấm `1.196 − 1 =`, tiếp tục `10 × log(1 ÷ Ans) =`. Giữ đủ chữ số trước khi làm tròn sang dB. Phổ đầu vào kênh có hai vạch tại 5,6 kHz và 6,4 kHz. Sau lọc thu, vạch thông tin 400 Hz nằm trên nền nhiễu băng gốc. Trên Scope có thể thấy chu kỳ khoảng 2,5 ms và sóng thu gợn nhiễu. Kết quả 7,08 dB tính cho ngõ ra kênh, trước thu đồng bộ.

*Câu 4 (1 điểm).* Khi cả hai nhánh cùng lấy sau kênh, hai Display gần như bằng nhau và phép trừ cho kết quả gần 0. Kiểm tra xem hai điểm đo có bị nối trùng hay không. Rẽ nhánh `Display1` lại ngay đầu ra `Product1`, giữ nhánh `Display2` tại đầu ra AWGN. Nếu cần đo trực tiếp chuỗi nhiễu, đặt `Sum` dấu `+-` lấy `sau kênh − trước kênh`, rồi tính trung bình bình phương của hiệu.

#pagebreak(weak: true)
== L14. FM với nguồn 2 V và thu đường bao <giai-l14>
#nhac-de("14")

*Câu 1 (5 điểm).* Theo Hình 3.1 và Hình 3.2 [6], nhập nguồn `Sine Wave` biên độ 2 V, `Bias = 0`, `Phase = 0`, `Frequency = 2*pi*625` rad/s, `Sample time = 1/80000` s. Rẽ nhánh lấy $m(t)$ cho Scope trước bộ chuẩn hóa. Nối nhánh phát qua `Gain = 0.5` vào `FM Modulator Passband`. Nhập `Carrier frequency = 8000 Hz`, `Initial phase = 0 rad` và `Frequency deviation = 1500 Hz`. Khi tín hiệu vào khối có đỉnh 1 V, độ lệch cực đại chính bằng 1.500 Hz.

Dùng chuỗi thu `Derivative` → `Math Function` chọn `square` → `Sample and Hold/1` → `Rate Transition` → `Digital Filter Design` → `Subtract/1` → `Divide/1`. Nối `Pulse Generator` vào cổng kích 2 của Sample and Hold. Đặt sườn lên, điều kiện đầu 0 và bỏ Latch. Xung kiểu `Time based`, biên độ 1, chu kỳ $T_s=1/80000$ s, tức 12,5 µs, rộng 50%, trễ 0. Đặt `Fixed-step ode4` bước 6,25 µs, dừng 0,08 s. Khi dùng sai phân lùi cho tín hiệu rời rạc, thay khối Derivative tại đúng vị trí bằng `Discrete Transfer Fcn`, tử `[1 -1]*80000`, mẫu `[1 0]`, trạng thái đầu 0, nhịp `1/80000` s. Rate Transition đặt chu kỳ ngõ ra $1/80000$ s.

Trong Digital Filter Design chọn thông thấp FIR, `Window = Hamming`, bậc 520, $F_s=80$ kHz, $F_c=900$ Hz, rồi bấm `Design Filter`. Đáp ứng tại 625 và 1.250 Hz lần lượt khoảng 1,002 và 0,00185. Đặt hai `Constant`. Hằng DC nối vào cổng âm của Subtract, hằng chỉnh biên độ vào cổng mẫu của Divide. Chạy thử và đọc $z_"max",z_"min"$ tại ngõ lọc trong đoạn xác lập. Nhập $(z_"max"+z_"min")/2$ vào Constant DC và $(z_"max"-z_"min")/4$ vào Constant chỉnh mức để đầu ra gần 2 V đỉnh. Scope cổng 1 nhận tin trước Gain, cổng 2 nhận FM, cổng 3 nhận ngõ Divide. Tín hiệu FM có biên độ đỉnh khoảng 1 V. Tín hiệu thu có tần số cơ bản 625 Hz và chu kỳ 1,6 ms. Các đỉnh tín hiệu thu xuất hiện trễ hơn đỉnh tin. Nối thêm hai Spectrum Analyzer ngay trước và sau FIR nếu cần kiểm tra vạch 1.250 Hz.

*Câu 2 (2 điểm).* Với đỉnh thông tin $V_m=2$ V, $Delta f=k_f V_m=1500$ Hz. Cận tích phân từ 0 đến $t$ quyết định pha lúc bắt đầu. Thế các thông số của đề:

$
  integral_0^t m(tau) dif tau &= 2/(1250 pi) [1-cos(1250 pi t)], \
  theta(t) &= 2 pi dot 8000t+2 pi dot 750 dot 2/(1250 pi)[1-cos(1250 pi t)] \
     &= 16000 pi t+2","4[1-cos(1250 pi t)], \
  y_("FM")(t) &= cos[16000 pi t+2","4(1-cos(1250 pi t))] " V", \
  f_i(t) &= 8000+1500sin(1250 pi t) " Hz".
$

Suy ra $f_("min")=6500$ Hz và $f_("max")=9500$ Hz. Trong một chu kỳ, tần số đi qua 8 kHz tại 0 ms, 0,8 ms và 1,6 ms. Tại 0,4 ms, tần số bằng 9,5 kHz, tại 1,2 ms bằng 6,5 kHz. Các vạch liên tiếp của phổ FM cách nhau 625 Hz.

#figure(l14-fi, caption: [Tần số tức thời của L14 theo biểu thức đã thế số. Trên Scope, khoảng cách giữa các đỉnh sóng FM là ngắn nhất gần mốc 0,4 ms.])

#pagebreak(weak: true)
*Câu 3 (2 điểm).* Đạo hàm tín hiệu FM có đường bao tỷ lệ với $omega_c+2 pi k_f m(t)$. Viết $sin^2 theta=[1-cos(2theta)]/2$ sau khi bình phương. Hạng chứa $cos(2theta)$ nằm ở cụm cao tần. Khai triển phần thấp theo phương trình (6) của Bài 3:

$
  z_("thấp")^2(t)
  &= C_0 + A_1 sin(1250 pi t) - A_2 cos(2500 pi t), \
  C_0 &= 130250000 pi^2, \
  A_1 &= 48000000 pi^2, quad A_2 = 2250000 pi^2.
$

Các hệ số trên tính theo V²/s². Lọc thông thấp 900 Hz giữ DC và 625 Hz, suy giảm 1.250 Hz và cụm cao tần. Sau lọc trừ DC, rồi chia hệ số lý tưởng $A_1/V_m=24000000 pi^2$ để khôi phục 2 V đỉnh. Tại mô hình sai phân, lấy hệ số theo phép đo sau lọc. Trong khung chương trình của Bài 3, phần thu dùng Butterworth bậc 12, `'low'`, và

$ W_n=900/(80000/2)=0","0225. $

Dòng thiết kế của khung là `[b,a] = butter(12,0.0225,'low')`, sau đó `mDem = filter(b,a,yFM_bp)`. Ở phần phát, dùng tin biên độ 2 V và `kf = 750` trực tiếp theo tích phân, với `ts = 1/80000` và `t = 0:ts:0.08`. Dãy có 6.401 mẫu, một chu kỳ tin gồm 128 mẫu. Sau khi trừ trung bình, chia cho cực đại sẽ đưa đỉnh dương toàn dãy về 1. Nhân thêm 2 nếu đề yêu cầu ngõ ra khôi phục biên độ 2 V. Đối chiếu chu kỳ 1,6 ms trên mô hình lọc FIR trước khi nhận xét chất lượng tín hiệu thu.

*Câu 4 (1 điểm).* Sau `Gain = 0.5`, tin có đỉnh 1 V. Nếu nhập 750 Hz vào trường độ lệch, tần số tức thời sẽ là $8000+750sin(1250 pi t)$ Hz, có cực trị 7.250 Hz và 8.750 Hz. Đổi tham số `Frequency deviation (Hz)` thành 1500. Bấm Casio `2 × 750 =` để có độ lệch. Tính `8000 − 1500 =` và `8000 + 1500 =` để kiểm tra giới hạn đúng. Với tần số cắt, bấm `900 ÷ ( 80000 ÷ 2 ) =` rồi dùng phím đổi phân số/thập phân nếu máy hiện phân số.
