#import "phieu-loi-giai.typ": duong-tin-hieu, nguon-bit-thu, nhac-de
#import "config.typ": tab, tbl
#import "hinh-ly-thuyet.typ": nrz, ve-song-dai-qua

= Lời giải bộ đề luyện <dap-an>

== L01. AM hai dải biên và dải biên đơn <giai-l01>
#nhac-de("01")

=== Câu 1. Dựng mạch DSB-FC và bố trí Scope

*Bước 1. Đặt ba nguồn.* Mở mô hình trống. Nhấp đúp vào nền, gõ `Sine Wave` và chọn khối nguồn trong thư viện Simulink. Thêm đủ ba bản, xếp từ trên xuống theo bảng. Trong cả ba khối, chọn `Sine type = Time based`, `Time (t) = Use simulation time`, `Bias = 0`, `Phase (rad) = pi/2`, `Sample time = 1/60000`. Pha $pi/2$ cho dạng cosin của đề. [17]

#tbl(tab((1.36fr,1.8fr,.89fr,1.42fr),
  table.header([Nhãn trên sơ đồ], [Vai trò], [Amplitude (V)], [Frequency (rad/sec)]),
  [`Sine Wave`], [Nguồn tín hiệu tin], [`2`], [`2*pi*300`],
  [`Sine Wave1`], [Nguồn sóng mang phát], [`1`], [`2*pi*6000`],
  [`Sine Wave2`], [Nguồn sóng mang thu, còn gọi là dao động nội], [`1`], [`2*pi*6000`],
), [Ba bản của cùng khối Sine Wave trong L01. Đọc tham số theo từng dòng.])

*Bước 2. Dựng phía phát.* Thêm nguồn hằng `Constant` dưới nguồn tin, nhập `Constant value = 4`. Thêm bộ cộng `Add` có `List of signs = ++`, nối ngõ ra `Sine Wave` vào cổng 1 và ngõ ra `Constant` vào cổng 2. Thêm bộ nhân `Product` hai ngõ, nối `Add` vào cổng 1, `Sine Wave1` vào cổng 2. Ngõ ra `Product` là tín hiệu AM phát.

*Bước 3. Dựng phía thu.* Thêm bản thứ hai của bộ nhân `Product` và đặt nhãn `Product1`. Nối dây AM từ `Product` vào cổng vào số 1 của `Product1`. Nối ngõ ra của `Sine Wave2` vào cổng vào số 2 bên dưới để cấp dao động nội. Đặt `Digital Filter Design` ngay sau `Product1` và nối hai khối.

*Sơ đồ nối dây phía phát và thu.* Mỗi dòng dưới đây bắt đầu bằng *ngõ ra* và kết thúc ở *ngõ vào*. Khi nối thêm Scope, kéo nhánh từ dây sẵn có.

```simulink
Sine Wave (tin) → Add/1
Constant (4 V) → Add/2
Add → Product/1
Sine Wave1 (sóng mang phát) → Product/2
Product (AM phát) → Product1/1
Sine Wave2 (dao động nội) → Product1/2
Product1 → Digital Filter Design → Subtract/1 (+)
Constant1 (2 V) → Subtract/2 (−)
Subtract → Gain (2)
```

#figure(image("figures/am-l01-simulink-model.png", width: 100%),
  caption: [Sơ đồ L01 đã chạy trên MATLAB Simulink R2025b. Từ ba nguồn sin lần theo hai bộ nhân, bộ lọc số, bộ trừ và bộ nhân hệ số. Các dây trên cùng đi vào sáu cổng Scope.])

*Bước 4. Nhập bộ lọc thu.* Nhấp đúp `Digital Filter Design` để mở *Filter Designer*. Chọn `Lowpass` trong `Response Type`, rồi chọn `FIR` và `Window` trong `Design Method`. Chọn `Specify order` và nhập `30`. Ở tùy chọn cửa sổ chọn `Hamming` và bật `Scale Passband`. Trong mục tần số chọn `Hz`, nhập `Fs = 60000`, `Fc = 450` và bấm `Design Filter`. Tần số cắt chuẩn hóa theo Nyquist là $450/30000=0","015$. [18]

*Bước 5. Bỏ mức DC và khôi phục biên độ.* Thêm bộ trừ `Subtract` với hai cổng `+` và `−`. Nối ngõ ra lọc số vào cổng dương trên. Thêm `Constant` thứ hai, đặt nhãn `Constant1`, nhập `Constant value = 2` và nối vào cổng âm dưới. Nối đầu ra `Subtract` đến bộ nhân hệ số `Gain`, nhập `Gain = 2`.

*Bước 6. Cấu hình bộ giải toàn mô hình.* Bấm `Ctrl+E` trong cửa sổ sơ đồ để mở `Model Settings`, sau đó chọn `Solver`. Điền giá trị trong bảng, bấm `Apply` rồi `OK`. Lúc này thời gian mẫu đã được khai báo trong từng `Sine Wave`. Bước cố định điều khiển nhịp chạy toàn mô hình. [20]

#tbl(tab((2.25fr,1.58fr),
  table.header([Trường trong Model Settings › Solver], [Giá trị cho L01]),
  [`Start time` và `Stop time`], [`0` và `0.05` s],
  [`Type`], [`Fixed-step`],
  [`Solver`], [`discrete (no continuous states)`],
  [`Fixed-step size (fundamental sample time)`], [`1/60000` s, khoảng $16","67$ µs],
), [Thiết lập toàn mô hình cho lần chạy 50 ms])

*Bước 7. Nối cửa sổ dạng sóng.* Thêm `Scope` rồi đặt `Number of input ports = 6` trong cài đặt cửa sổ. Chọn bố cục sáu hàng một cột. Bắt đầu từ cổng trên cùng và lần lượt kéo sáu nhánh như bảng. Cổng 5 lấy từ dây nối ngõ lọc số đến cổng dương của `Subtract`. Cổng 6 lấy sau `Gain` để so với tin gốc. [21]

#tbl(tab((.57fr,1.63fr,1.85fr),
  table.header([Cổng], [Rẽ dây từ ngõ ra], [Vệt cần nhận ra]),
  [1], [`Sine Wave`], [Tin 300 Hz, từ khoảng −2 đến +2 V.],
  [2], [`Sine Wave1`], [Sóng mang 6 kHz, từ khoảng −1 đến +1 V.],
  [3], [`Product`], [AM phát, đường bao trên có đỉnh 6 V và đáy 2 V.],
  [4], [`Product1`], [Tích thu chứa thành phần chậm và dao động nhanh.],
  [5], [`Digital Filter Design`], [Tín hiệu sau lọc, dao động khoảng 1–3 V.],
  [6], [`Gain`], [Tin khôi phục, dao động quanh 0 V với biên độ gần 2 V.],
), [Thứ tự từ trên xuống của sáu vệt Scope trong L01])

*Bước 8. Kiểm tra sau khi bấm Run.* Mở `Scope` và chọn `Autoscale`. Dùng đoạn 0–10 ms để so ba chu kỳ của vệt 1 và 6. Trong bản chạy kiểm tra, sau 3 ms vệt 5 nằm khoảng 1,016–2,995 V và vệt 6 nằm khoảng −1,969 đến +1,991 V. Độ trễ của FIR bậc 30 vào khoảng 0,25 ms. Điểm đầu gần −4 V trên vệt 6 là quá độ khi ngõ lọc còn gần 0 V, sau đó `Subtract` trừ 2 và `Gain` nhân 2.

Nếu vệt 2 lên khoảng ±2 V và vệt 6 lệch lên khoảng 0–8 V, đặt lại `Amplitude = 1` ở `Sine Wave1`. Kiểm tra `Sine Wave2` cũng có biên độ 1 V, còn `Sine Wave` tạo tin giữ 2 V. Vệt 5 phải dao động quanh 2 V trong phần xác lập. Nếu nó đã dao động quanh 0 V, chuyển dây cổng 5 về ngõ lọc trước `Subtract`.

#figure(image("figures/am-l01-simulink-vet.png", width: 100%),
  caption: [Sáu tín hiệu ghi tại các dây của mô hình L01 trên MATLAB Simulink R2025b. Cửa sổ 0–10 ms làm rõ quá độ đầu, chu kỳ tin và phần trễ sau lọc.])

=== Câu 2. Hệ số điều chế, đường bao và phổ phát

$mu=2/4=0","5$. Đỉnh đường bao là $4+2=6$ V, đáy là $4-2=2$ V. Nhân cos rồi chuyển tích thành tổng, được
  $
    s(t)=4cos(12000 pi t)+cos(11400 pi t)+cos(12600 pi t).
  $
  Ở phổ dương có các vạch 6000, 5700 và 6300 Hz với biên độ thành phần thời gian lần lượt 4, 1, 1 V. Nếu vẽ phổ Fourier hai phía với hai vạch cho mỗi cos, mỗi vạch có một nửa hệ số cos.

=== Câu 3. Tín hiệu sau nhân thu

Nhân từng hạng với $cos(12000 pi t)$ và khai triển
  $
    z(t) &= 2 + cos(600 pi t) + 2cos(24000 pi t) \
         &quad + 1/2 cos(23400 pi t) + 1/2 cos(24600 pi t).
  $
  Bộ lọc giữ DC và 300 Hz, suy giảm các thành phần 11 700, 12 000 và 12 300 Hz. Trừ DC rồi nhân 2 để được $2cos(600 pi t)$ lý tưởng. Trên Scope kiểm tra thêm trễ của bộ lọc.

=== Câu 4. Chuyển sang SSB biên trên

+ Sao chép sơ đồ vừa chạy để giữ bản DSB-FC. Gỡ bộ cộng `Add` và nguồn hằng `Constant` ở phía phát, nối trực tiếp `Sine Wave` vào cổng 1 của `Product`. Giữ `Sine Wave1` ở cổng 2. Tích $2cos(2pi times 300t)cos(2pi times 6000t)$ có hai thành phần ở 5.700 và 6.300 Hz, mỗi thành phần có biên độ 1 V.
+ Ngắt dây `Product` → `Product1/1`. Chèn một `Digital Filter Design` với nhãn *Chọn biên*. Nối `Product` vào cổng vào của khối, nối ngõ đã lọc vào cổng 1 của `Product1`. Để giữ biên trên, mở *Filter Designer* và chọn `Highpass`, `FIR`, `Window`, `Hamming`, `Specify order = 400`, `Scale Passband`, đơn vị `Hz`, `Fs = 60000`, `Fc = 6000`. Nhấn `Design Filter`. Kiểm tra vạch 6.300 Hz còn rõ và vạch 5.700 Hz suy giảm.
+ Giữ `Sine Wave2` ở cổng 2 `Product1`. Lọc thu vẫn dùng `Digital Filter Design` thông thấp bậc 30, `Fs = 60000`, `Fc = 450`. Ngay sau nhân thu, hai tần số là $6300-6000=300$ Hz và $6300+6000=12300$ Hz trong trường hợp chọn biên lý tưởng. Bỏ `Subtract` và `Constant1`. Nối thẳng lọc thu vào `Gain`, chọn hệ số 4 để tin khôi phục gần 2 V đỉnh vì thành phần 300 Hz trước Gain có biên độ lý tưởng 0,5 V.
+ Thêm bốn bộ phân tích phổ (`Spectrum Analyzer`) và nối lần lượt ở ngõ ra `Product`, lọc *Chọn biên*, `Product1` và lọc thu. Phổ dương lý tưởng theo thứ tự là hai vạch 5.700 và 6.300 Hz, một vạch 6.300 Hz, hai vạch 300 và 12.300 Hz, rồi một vạch 300 Hz. Giữ cấu hình bộ giải của Câu 1. Nối lại Scope cổng 5 vào ngõ lọc thu, cổng 6 vào `Gain`. Vẽ so với tín hiệu tin sau đoạn quá độ, lưu ý trễ của cả bộ lọc chọn biên lẫn bộ lọc thu.

#pagebreak(weak: true)
== L02. FM và giải điều chế <giai-l02>
#nhac-de("02")

=== Câu 1. Dựng phía phát

+ Đặt hai `Sine Wave` kiểu `Time based`, biên độ 1 V, Bias 0 và `Sample time = 1/40000` s. Nguồn tin có pha 0, tần số góc `2*pi*400`. Nguồn đối chiếu sóng mang có pha `pi/2` để ra cos, tần số góc `2*pi*4000`.
+ Nối riêng ngõ nguồn tin vào `FM Modulator Passband`. Nhập `Carrier frequency (Hz) = 4000`, `Initial phase (rad) = 0`, `Frequency deviation (Hz) = 800` vì tin đỉnh 1 V. Sóng mang đối chiếu đi thẳng đến Scope.
+ Nối `Scope/1` từ tin, /2 từ sóng mang, /3 từ ngõ FM. Dùng `Fixed-step`, solver rời rạc bước `1/40000` s, dừng `0.1` s. Phóng 0–10 ms để xem bốn chu kỳ thông tin.

=== Câu 2. Tích phân, pha và tần số tức thời

Giá trị tích phân từ 0 đến $t$ là $(1-cos(800 pi t))/(800 pi)$. Thay vào góc và tính
  $
    y_"FM"(t)=cos[8000 pi t+2(1-cos(800 pi t))], \
    f_i(t)=4000+800sin(800 pi t) " Hz".
  $
  Do đó $Delta f=800$ Hz, chỉ số $beta=800/400=2$, tần số tức thời từ 3200 đến 4800 Hz. Hai vạch kề nhau cách $400$ Hz. Biên độ đỉnh FM bằng 1 V.

Để kiểm tra tích phân trên fx-580VN X tại một phần tư chu kỳ tin, chọn *Radian*, *MathI/MathO* và chế độ *Tính toán*. Bấm phím mẫu $integral$, nhập $sin(800 pi x)$ vào ô hàm. Gõ $x$ bằng *ALPHA* và phím có chữ $x$ màu đỏ. Dùng mũi tên chọn ô cận dưới rồi nhập 0, chọn ô cận trên rồi nhập `1÷1600`. Bấm *=*, thấy xấp xỉ $3","97887 times 10^(-4)$ V·s. Khi viết tự luận, giữ cận trên là biến $t$.

#pagebreak(weak: true)
=== Câu 3. Hoàn thành khung MATLAB của Bài 3

Khai báo véc-tơ thời gian gồm cả hai đầu. Mỗi bước cập nhật tích phân từ 0 đến mẫu đang tính bằng `trapz(to,mtt)`. Ở phần thu, chuẩn hóa tần số cắt theo Nyquist để được $W_n=600/(40000/2)=0","03$. Đoạn mã dưới đây dùng cùng thứ tự phép tính của giáo trình.

```matlab
ts = 1/40000;
fs = 1/ts;
t = 0:ts:0.1;
fm = 400;
fc = 4000;
kf = 800;
mt = sin(2*pi*fm*t);
xct = cos(2*pi*fc*t);
yFM = zeros(size(t));
yFM(1) = 1;
for i = 2:numel(t)
    to = t(1:i);
    mtt = mt(1:i);
    TP = trapz(to,mtt);
    yFM(i) = cos(2*pi*fc*t(i)+2*pi*kf*TP);
end
yFM_dh = gradient(yFM,ts);
yFM_bp = yFM_dh.^2;
[b,a] = butter(12,600/(fs/2),'low');
mDem = filter(b,a,yFM_bp);
mDem = mDem - mean(mDem);
mDem = mDem./max(mDem);
```

#pagebreak(weak: true)
=== Câu 4. Đọc và vẽ bốn vệt

Lần chạy tạo 4.001 mẫu. Sóng mang và FM đạt đỉnh 1 V, đầu ra chỉnh mức có đỉnh dương bằng 1 trên toàn dãy. Đọc chu kỳ cơ bản $2","5$ ms của tin và bản khôi phục trong đoạn xác lập. So hai đỉnh tương ứng để nhận xét trễ lọc và sai lệch biên độ. Vùng FM có nét dày nhất gần đỉnh dương của tin và thưa nhất gần đỉnh âm. Đặt trục $t$ theo ms, trục điện áp theo V khi vẽ.

#figure(image("figures/l02-four-traces.png", width: 100%),
  caption: [Bốn vệt của L02 do MATLAB R2025b tạo bằng chương trình ở Câu 3. Cửa sổ 80–90 ms chứa bốn chu kỳ thông tin.])

#pagebreak(weak: true)
== L03. TDM hai luồng chia 2:1 <giai-l03>
#nhac-de("03")

=== Câu 1. Nhịp và kết nối

+ Từ $f_F=32$ kHz, vì luồng 1 có hai mẫu và luồng 2 có một mẫu mỗi khung, $f_(s,1)=64$ kHz và $f_(s,2)=32$ kHz. Cả hai vượt ngưỡng Nyquist của từng nguồn. $T_F=31","25$ µs, $T_K=T_F/3=10","41667$ µs. Hai xung giữ mẫu phát có chu kỳ $15","625$ và $31","25$ µs.
+ Đặt hai `Sine Wave` kiểu `Time based`, biên độ 1 V, pha và Bias 0, tần số `2*pi*2000` và `2*pi*4000` rad/s. Cả hai nguồn đặt `Sample time = 1/768000`. Nối hai nguồn vào cổng dữ liệu 1 của hai `Sample and Hold` phát. Thêm hai khối giữ mẫu thu. Cả bốn khối chọn sườn lên, điều kiện đầu 0, bỏ Latch.
+ Trong `Switch`, chọn `u2 >= Threshold`, ngưỡng 0,5. Nối ngõ phát 4 kHz vào cổng 1, xung chọn vào cổng 2, ngõ phát 2 kHz vào cổng 3. Nối dây ra vào hai cổng dữ liệu của các khối giữ thu. Mỗi ngõ thu đi qua một `Analog Filter Design` theo Câu 4.
+ Dùng `Fixed-step ode4` bước $T_F/24=1/768000$ s, dừng `0.004` s. Nối `Scope/1` từ giữ mẫu 2 kHz, /2 từ giữ mẫu 4 kHz, /3 từ xung chọn và /4 từ Switch. Hai Scope thu có cổng 1 từ nguồn gốc tương ứng, cổng 2 từ đầu ra lọc.

=== Câu 2. Lắp năm xung

Thêm năm `Pulse Generator` dạng `Sample based`, biên độ 1, chu kỳ mẫu $1/768000$ s. Điền chu kỳ, rộng và trễ theo số bước trong bảng. Bốn xung giữ mẫu nối cổng 2 của từng khối được ghi theo tên hàng. Xung Chọn nối cổng giữa của Switch.
  #tbl(tab((1.8fr,1fr,1fr,1fr),
    table.header([Khối xung], [Chu kỳ], [Rộng], [Trễ]),
    [Phát 2 kHz], [12], [6], [0],
    [Phát 4 kHz], [24], [12], [0],
    [Chọn 4 kHz], [24], [8], [8],
    [Thu 2 kHz], [12], [2], [6],
    [Thu 4 kHz], [24], [2], [12],
  ), [Xung TDM cho đề L03])

=== Câu 3. Hai khung đầu

Dây ghép lấy $x_1[2m],x_2[m],x_1[2m+1]$ trong khung $m$. Với pha 0, $x_1[n]=sin(n pi/16)$ V và $x_2[n]=sin(n pi/4)$ V. Khung đầu cho $0,0,0","1951$ V. Khung hai cho $0","3827,0","7071,0","5556$ V. Chia trục $t$ theo các mốc $0$, $10","4167$, $20","8333$, $31","25$, $41","6667$, $52","0833$ và $62","5$ µs, rồi giữ phẳng từng mức trong một khe. Trên fx-580VN X, vào *Table* với đơn vị radian, nhập lần lượt `sin(π×x÷16)` và `sin(π×x÷4)`, dùng Start 0, End 3, Step 1.

=== Câu 4. Hai bộ lọc khôi phục

Trong hai `Analog Filter Design`, chọn Butterworth thông thấp bậc 5. Nhánh 2 kHz đặt $f_"cắt"=3$ kHz và nhánh 4 kHz đặt $f_"cắt"=6$ kHz. Nhập lần lượt `2*pi*3000` và `2*pi*6000` rad/s. Các ảnh gần nhất nằm ở $64-2=62$ kHz và $32-4=28$ kHz. Hai tần số biên đã chọn nằm trên tần số tin, xa các ảnh gần.

#pagebreak(weak: true)
== L04. PCM–TDM ba luồng <giai-l04>
#nhac-de("04")

=== Câu 1. Lắp ba nhánh và một tuyến ghép

+ Tạo ba `Sine Wave` kiểu `Time based`, tần số góc `2*pi*3000`, `2*pi*2000`, `2*pi*1000`. Giữ biên độ 1, pha và Bias 0, `Sample time = 0`. Mỗi nguồn đi vào cổng 1 của một `Sample and Hold` lấy sườn lên, điều kiện đầu 0 và bỏ Latch. Một `Pulse Generator` chung, kiểu `Time based`, biên độ 1, chu kỳ `1/10000` s, độ rộng 50% và trễ 0 s, rẽ vào cổng kích số 2 của cả ba khối.
+ Sau mỗi khối giữ mẫu, nối `Rate Transition` với `Output port sample time = 1/10000` s, rồi `Uniform Encoder` với `Peak = 1`, `Bits = 6`, `Unsigned integer`. Nối `Integer to Bit Converter` phía sau, chọn 6 bit không dấu, `MSB first`. Ba ngõ vec-tơ đi lần lượt đến `Vector Concatenate/1`, /2, /3. Chọn `Mode = Vector`, 3 cổng vào.

#duong-tin-hieu([Vector Concatenate #linebreak() 18 bit], [Unbuffer #linebreak() Dây tổng], [Buffer #linebreak() 18 bit], [Multiport Selector #linebreak() 3 ngõ])

+ Trên tuyến giữa, nối như sơ đồ. Đặt `Buffer overlap = 0`, giá trị đầu 0. Trong `Multiport Selector`, chọn `Rows` và điền `{1:6,7:12,13:18}`. Nối từng cổng ra đến một `Bit to Integer Converter` 6 bit, MSB trước, không dấu, kiểu ra `uint8`. Nối mỗi bộ đổi với một `Uniform Decoder`, Peak 1, 6 bit, Saturate, double, rồi một `Analog Filter Design` thông thấp Butterworth bậc 5, biên `2*pi*3500` rad/s.
+ Rẽ mỗi từ bit qua một `Unbuffer` riêng. `Scope` tổng có 5 cổng từ xung, ba đường bit riêng theo thứ tự 1–2–3, và dây tổng. Ba Scope thu đều có hai cổng từ nguồn gốc và đầu ra bộ lọc đúng luồng. Cắm `Probe` ở sau Unbuffer chung, bật `Sample time`. Chạy `Fixed-step ode4` bước `1/1440000` s, dừng `0.02` s.

=== Câu 2. Tốc độ và chu kỳ

$T_s=1/10000=100$ µs. $2^n=64$ nên $n=6$, $Delta=2/64=0","03125$ V. Mỗi luồng $R_b=6 times 10000=60000$ bit/s. Dây chung mang $18 times 10000=180000$ bit/s, mỗi bit $5","55556$ µs. Một khe dài $100/3=33","3333$ µs.

=== Câu 3. Tạo và đọc khung

Từ dây tổng đọc `101001 001111 110100`, tức `101001001111110100`. Các lần bắt đầu khe là $0$, $33","3333$ và $66","6667$ µs tính từ đầu khung. Hết khe ba ở $100$ µs. Chia đúng 6 bit một lần để được ba từ như đề.

=== Câu 4. Khoanh vùng sai sót

Thay nguồn tin kiểm tra từng nhánh một, đọc sáu vị trí tương ứng trước giải lượng tử. Nếu hai tần số bị đổi chỗ, kiểm tra thứ tự cổng ghép và phạm vi chỉ số ở Multiport Selector. Nếu thứ tự đúng nhưng điện áp sai, đối chiếu Peak, bước lượng tử, biểu diễn có/không dấu và thứ tự MSB ở hai đầu.

#pagebreak(weak: true)
== L05. OOK và BPSK <giai-l05>
#nhac-de("05")

=== Câu 1. Lắp OOK với nguồn 1010

+ #nguon-bit-thu("[1 0 1 0]", "1/1000")
+ Thêm hai `Sine Wave` kiểu Time based, cùng biên độ 1 V, Bias 0, pha 0, `Frequency (rad/sec) = 2*pi*10000`, `Sample time = 1/100000` s. Thêm hai `Product`. Nối bit nguồn vào Product phát/1, sin phát vào /2. Nối Product phát vào Product thu/1, sin thu vào /2.
+ Sau Product thu, đặt `Digital Filter Design` thông thấp FIR Equiripple bậc tối thiểu. Đặt `Fs = 100000`, `Fpass = 1500`, `Fstop = 6000` Hz, `Apass = 1` dB và `Astop = 50` dB. Bấm `Design Filter`. Nối lọc vào `Relay`, ngưỡng bật 0,3, tắt 0,2, giá trị ra 1/0. Nối Relay vào `Zero-Order Hold`. Hai khối cuối có `Sample time = 1/1000` s.
+ Dùng `Fixed-step` rời rạc bước `1/100000` s và dừng `0.02` s. Nối Scope thu theo thứ tự nguồn, Product phát, Product thu, lọc, Relay, giữ mẫu. Phóng 0–4 ms để đọc dãy 1010. Các khoảng 0–1 ms và 2–3 ms có sóng mang.

=== Câu 2. Hai mức sau nhân và sau lọc

$b(t) sin^2(20000 pi t)=(b(t)/2)[1-cos(40000 pi t)]$. Tần số cao 20 kHz bị suy giảm sau lọc. Mức lý tưởng trước Relay là 0,5 cho bit 1 và 0 cho bit 0. Trong mỗi bit có $10000 times 0","001=10$ chu kỳ sóng mang.

=== Câu 3. Thay nhánh phát và thu để có BPSK

+ Nối nguồn vào `BPSK Modulator Baseband` đặt pha `pi`. Nối qua `Complex to Real-Imag`, chọn `Output = Real`, vào cổng 1 Product phát. Giữ hai sóng mang và hai Product của Câu 1. Tại thu, nối Product thu qua `Integrate and Dump` cỡ 100 mẫu, offset 0, bỏ xuất trung gian. Nối tổng sang `Real-Imag to Complex`, chọn ngõ vào Real và phần ảo 0, rồi đến `BPSK Demodulator Baseband`, pha `pi`, quyết định cứng.
+ Đặt mức $d=2b-1$. Bit 1 cho $+sin(20000 pi t)$, bit 0 cho pha $pi$ tức $-sin(20000 pi t)$. Nhân thu đúng pha cho $d sin^2(20000 pi t)$. Tích lũy $N=100000/1000=100$ mẫu/bit cho lý tưởng $+50$ và $-50$. Dấu dương quyết định 1, dấu âm quyết định 0. Quan sát bit gốc, sau nhân thu, sau tích lũy và bit quyết định.

=== Câu 4. Băng thông và mép phổ

Cả hai có $R_s=1$ kbaud, $W_"gốc"=(1+0","5) times 1000/2=750$ Hz. Mép dải dương 9,25 và 10,75 kHz, cho $W_"qua"=1","5$ kHz.

#pagebreak(weak: true)
== L06. BFSK, tích lũy và băng thông <giai-l06>
#nhac-de("06")

=== Câu 1. Dựng hai nhánh phát và hai nhánh thu

+ #nguon-bit-thu("[1 0 1 0]", "1/2000")
+ Thêm bốn `Sine Wave` time based, biên độ 1 V, Bias và pha 0, nhịp `1/240000` s. Đặt tần số theo thứ tự phát bit 1, phát bit 0, thu bit 1, thu bit 0 là `2*pi*12000`, `2*pi*18000`, `2*pi*12000`, `2*pi*18000` rad/s. Đặt bốn `Product` tương ứng. Cổng 2 mỗi Product nhận đúng sóng sin của nhánh.
+ Nối bit nguồn vào Product phát bit 1/1 và `Add1/1`. Nối `Constant = -1` vào Add1/2. Chọn dấu Add1 là `++`, nối ra `Gain = -1`, rồi vào Product phát bit 0/1. Hai đầu ra phát vào `Add2` dấu `++`; ngõ ra Add2 rẽ tới cổng 1 của cả hai Product thu.
+ Nối từng Product thu vào một `Integrate and Dump`, cỡ 120 mẫu, offset 0, bỏ xuất trung gian. Nối tổng 12 kHz vào `Add3/1`, tổng 18 kHz vào /2, đặt `List of signs = +-`. Nối Add3 vào `Relay` bật 1, tắt 0, đầu ra 1/0, rồi vào `Zero-Order Hold`. Hai khối cuối cùng đặt `Sample time = 1/2000` s.
+ Đặt solver rời rạc bước `1/240000` s, dừng `0.02` s. `Scope1` lấy bit nguồn, hai Product phát và Add2. `Scope2` lấy hai tổng thu, hiệu Add3 và hai Product thu. `Scope3` lấy nguồn, sau Relay và sau giữ mẫu.

=== Câu 2. Chu kỳ và tích lũy

Trong $0","5$ ms, sóng 12 và 18 kHz có 6 và 9 chu kỳ. Tích chéo có cos ở 6 và 30 kHz, lần lượt 3 và 15 chu kỳ trong một cửa sổ, nên tổng bằng 0. Tích cùng tần số cho tổng $120/2=60$. Bit 1 cho $(60,0)$, hiệu $+60$. Bit 0 cho $(0,60)$, hiệu $-60$.

=== Câu 3. Băng thông

Tâm $f_"giữa"=(12+18)/2=15$ kHz. $Delta f=(18-12)/2=3$ kHz. $W_"gốc"=1","5 times 2000/2=1","5$ kHz. Hai mép ngoài cùng là $12-1","5=10","5$ kHz và $18+1","5=19","5$ kHz. $W_"qua"=19","5-10","5=9$ kHz.

=== Câu 4. Phác hai khoảng bit

Từ 0 đến $0","5$ ms vẽ 6 chu kỳ, kế đó từ $0","5$ đến $1$ ms vẽ 9 chu kỳ. Cả hai có các mốc tung $-1,0,+1$ V. Hai vệt bit kế tiếp lặp nhịp 6 rồi 9 chu kỳ.

#figure(ve-song-dai-qua(
  (([Bit 1 · 12 kHz], 6, 1, 0deg), ([Bit 0 · 18 kHz], 9, 1, 0deg)),
  ([0], [0,5], [1]),
), caption: [Hai khoảng bit đầu của tín hiệu BFSK trong L06])

#pagebreak(weak: true)
== L07. QPSK và BER <giai-l07>
#nhac-de("07")

=== Câu 1. Dựng QPSK dải qua

+ Tạo `Bernoulli Binary Generator` có xác suất bit 0 bằng 0,5, `Sample time = 1/4000` s, `Samples per frame = 2`, kiểu double. Như vậy $T_b=0","25$ ms, $R_s=2000$ baud và $T_"sym"=0","5$ ms. Nối sang `QPSK Modulator Baseband`, chọn `Input type = Bit`, `Constellation ordering = Gray`, `Phase offset (rad) = pi/4`.
+ Nối ngõ phức sang `Complex to Real-Imag`, chọn hai ngõ Real và Imag. Ngõ Real vào Product phát I/1, ngõ Imag vào Product phát Q/1. Tạo bốn `Sine Wave` kiểu Time based, tần số `2*pi*20000` rad/s, biên độ 1, Bias 0, nhịp `1/200000` s. Thứ tự pha của phát I, phát Q, thu I, thu Q là `0, pi/2, 0, pi/2`. Nối từng sin vào cổng 2 của Product cùng nhánh. Ghép hai Product phát vào `Add` dấu `++`.
+ Đưa Add đến cổng 1 của cả hai Product thu. Mỗi Product thu đi vào một `Integrate and Dump` với $N=(0","5 times 10^(-3))/(5 times 10^(-6))=100$, offset 0, bỏ xuất trung gian. Nối tổng nhánh I vào cổng thực, nhánh Q vào cổng ảo của `Real-Imag to Complex`. Nối tiếp `QPSK Demodulator Baseband`, chọn `Output type = Bit`, Gray, pha `pi/4` và `Hard decision`.
+ Tạo `Scope1` có bốn cổng từ khung nguồn, I, Q, Add. Đưa nguồn và ngõ ra bộ giải điều biến qua hai `Unbuffer` riêng, nối tới `Scope2` hai cổng. Thêm Scope xem hai tổng tích lũy nếu cần đối chiếu I/Q. Dùng solver rời rạc bước `1/200000` s, dừng `0.05` s. Căn hai vệt bit với trễ một ký hiệu, tức hai bit, rồi mới so từng cặp.

=== Câu 2. Băng thông và hai mép dương

$W_"gốc"=1","5 times 2000/2=1500$ Hz. Hai mép tần số dương $20 plus.minus 1","5$ kHz là $18","5$ và $21","5$ kHz. $W_"qua"=3$ kHz.

=== Câu 3. Cấu hình phép đo BER dải gốc

+ Dùng nguồn có `Samples per frame = 200`, giữ `Sample time = 1/4000` s. Nối `QPSK Modulator Baseband` → `AWGN Channel` → `QPSK Demodulator Baseband`. Giữ cùng pha, Gray, bit và quyết định cứng như Câu 1. Kênh nhận ký hiệu phức chuẩn hóa công suất 1 W, 2 bit/ký hiệu, một mẫu/ký hiệu. Khi bật `Specify symbol duration in seconds`, nhập `Symbol period (s) = 0.0005`.
+ Sau hai `Unbuffer`, nối bit nguồn tới `Error Rate Calculation/Tx`, bit quyết định tới /Rx. Hai đường dải gốc cùng nhịp, đặt `Receive delay = 0` sau phép thử sạch. Chọn `Entire frame`, `Output data = Port`, nối ngõ ra tới `Display` để đọc BER, số lỗi và số bit. Dùng bước rời rạc `1/4000` s khi hai Unbuffer xuất nối tiếp.
+ Với $E_s\/N_0=5$ dB, bấm trên fx-580VN X `5−10×log(2)` rồi *=*, được $1","9897$ dB cho $E_b\/N_0$. Nếu chạy ở chế độ Eb/No, nhập các mức so sánh vào đúng ô Eb/No.

=== Câu 4. Tính từ hai lần đo

$18/12000=1","5 times 10^(-3)$ tại 4 dB. $3/12000=2","5 times 10^(-4)$ tại 6 dB. Trong hai lần đo này, tăng 2 dB làm BER đo được giảm 6 lần. Giữ số bit đo đi kèm khi trình bày.

#pagebreak(weak: true)
== L08. Huffman với $P(1)=0","25$ <giai-l08>
#nhac-de("08")

=== Câu 1. Cây mã bậc 2

$P(0)=0","75$. Các nhóm `00 01 10 11` có xác suất $0","5625$, $0","1875$, $0","1875$, $0","0625$. Ghép `01` với `11` được $0","25$, ghép với `10` được $0","4375$, ghép với `00` được 1. Dùng bảng `0, 100, 11, 101` theo thứ tự nhóm trên. Các nhánh đọc từ gốc đến lá.

=== Câu 2. Cây mã bậc 3

Theo thứ tự nhãn `[1 2 3 5 4 6 7 8]`, xác suất là $0","421875$, $3$ giá trị $0","140625$, $3$ giá trị $0","046875$ và $0","015625$. Ghép `111` với `011` ra $0","0625$, `101` với `110` ra $0","09375$. Ghép hai nút mới ra $0","15625$. Ghép `100` với `010` ra $0","28125$, ghép `001` với nút $0","15625$ ra $0","296875$. Ghép hai nhóm này ra $0","578125$, rồi ghép với `000` để được 1. Một bảng hợp lệ theo thứ tự nhãn nêu trên là `0, 110, 101, 100, 11110, 11101, 11100, 11111`.

=== Câu 3. Mã hóa và giải mã

Với bậc 2 nhóm `01 00 01 00 00`, nhận `100 0 100 0 0`, tức `100010000`. Bậc 3 đệm đúng 2 bit 0, nhóm `010 001 000 000`, nhận `101 110 0 0`, tức `10111000` theo bảng tay. Đọc tiền tố cho các nhóm, ghép lại rồi cắt về 10 bit. Cả hai chuỗi đều khôi phục `0100010000`. Bảng MATLAB cho mã bậc 3 `01001111` do cách gán nhánh, cùng chiều dài và cùng dữ liệu giải mã.

=== Câu 4. Chỉ tiêu và kiểm tra bằng MATLAB

Entropy một bit $-0","75log_2 0","75-0","25log_2 0","25=0","8112781$ bit. Hai bậc có $H_2=1","6225562$ và $H_3=2","4338344$ bit/khối. Tính
  $
    macron(L)_2 &= 0","5625+3 times 0","1875+2 times 0","1875+3 times 0","0625=1","6875, \
    macron(L)_3 &= 0","421875+3 times 3 times 0","140625 \
                 &quad +5 times (3 times 0","046875+0","015625)=2","46875.
  $
Tương ứng $0","84375$ và $0","8229167$ bit mã/bit nguồn, hiệu suất $96","1515%$ và $98","5857%$. Bấm `(-)(0.75×log(0.75)+0.25×log(0.25))÷log(2)` trên Casio để kiểm tra $H_1$. Khi gõ MATLAB, dùng các hàm của Bài 6 theo thứ tự dưới đây.

```matlab
x = [0 1 0 0 0 1 0 0 0 0];
p = 0.25;
q = 1-p;
for m = 2:3
    n = numel(x);
    xp = reshape([x zeros(1,mod(-n,m))],m,[]).';
    sig = bi2de(xp,'left-msb').'+1;
    if m == 2
        symbols = [1 2 3 4];
        prob = [q^2 q*p p*q p^2];
    else
        symbols = [1 2 3 5 4 6 7 8];
        prob = [q^3 q^2*p q^2*p q^2*p q*p^2 q*p^2 q*p^2 p^3];
    end
    [dict,L] = huffmandict(symbols,prob);
    hcode = huffmanenco(sig,dict);
    received = huffmandeco(hcode,dict);
    xh = reshape(de2bi(received-1,m,'left-msb').',1,[]);
    disp(hcode)
    disp([L, isequal(x,xh(1:n))])
end
```

Hai dòng kết quả độ dài trung bình và đối chiếu lần lượt là `[1.6875 1]` và `[2.46875 1]`. Số 1 xác nhận khôi phục đúng từng bit sau khi bỏ đệm.

#pagebreak(weak: true)
== L09. Mã khối và sửa lỗi <giai-l09>
#nhac-de("09")

=== Câu 1. Mạch phát, kênh BSC và giải mã

+ Đặt `Bernoulli Binary Generator`, xác suất 0 bằng 0,5, `Sample time = 1/1000` s, một mẫu/khung và kiểu double. Nối nguồn qua `Buffer` cỡ 3, chồng lấp 0, giá trị đầu 0, rồi vào `Binary Linear Encoder`. Nhập ma trận `[[1 1 0; 0 1 1; 1 0 1] eye(3)]`.
+ Nối bộ mã qua `Unbuffer`, rồi vào `Binary Symmetric Channel`. Chọn `Error probability = 0.01`, bật `Output error vector`. Cổng ra 1 của BSC sang `Buffer` cỡ 6, chồng lấp 0. Cổng ra 2 đi thẳng vào `Scope/3`. Sau Buffer nối `Binary Linear Decoder`, nhập cùng ma trận, `Decoding table = 0`, rồi nối một Unbuffer để đọc bit tin thu.
+ Nối `Scope/1` từ bit nguồn, /2 từ Unbuffer phát, /3 từ cổng lỗi BSC, /4 từ cổng dữ liệu BSC, /5 từ Unbuffer thu. Bit nguồn và bit thu nối vào `Find Delay/sRef` và `sDel`, đồng thời nối vào `Error Rate Calculation/Tx` và `Rx`. Đưa ngõ ra mỗi bộ đo vào một `Display`; nhập `Receive delay` sau khi kiểm tra trễ 6 mẫu tin bằng lượt thử sạch.
+ $T_b=1/1000=1$ ms. Mỗi khung dài $3T_b=3$ ms, mỗi bit mã dài $3/6=0","5$ ms, do đó tốc độ mã 2.000 bit/s. Dùng solver rời rạc cố định bước `1/2000` s và chạy khoảng 1 s để tìm khung có lỗi. Khối BSC lật ngẫu nhiên theo xác suất. Đối chiếu các mẫu lỗi cố định ở Câu 2–4 bằng phép tính hoặc chọn đúng khung có mẫu lỗi đó trên Scope.

=== Câu 2. Từ mã, ma trận kiểm tra và lỗi đơn

$U=110100⊕101001=011101$. Ba hàng của $H=[I_3|P^T]$ lần lượt là `100101`, `010110`, `001011`. Lỗi bit 5 cho $e=000010$, $r=011111$. Tính ba hàng trên Casio bằng `0+1+1`, `1+1+1`, `1+1+1` rồi lấy dư khi chia 2 để được $s=011$. Lật bit 5 nhận lại `011101`, lấy ba bit cuối `101`.

=== Câu 3. Lỗi kép

$e=110000$ cho $r=101101$. Đặc trưng là $100⊕010=110$, giống lỗi đơn bit 4. Bộ giải mã lật bit 4, nhận `101001` và tin thu `001`. Đây là một từ mã hợp lệ khác, nên kết quả giải mã sai bit tin đầu.

=== Câu 4. Năm vệt của một từ bị lỗi

Nếu mẫu tin bắt đầu ở 0 ms, vẽ `101` ở 0–3 ms, mã `011101` ở 3–6 ms và mẫu lỗi `000010` cùng khoảng 3–6 ms, xung lỗi cao ở 5–5,5 ms. Dữ liệu qua BSC là `011111` cùng các khe. Tin giải mã `101` xuất hiện từ 6 đến 9 ms với chu kỳ 1 ms. Để xác định mốc thực khi triển khai lại, đọc từ Scope và căn theo bộ đệm.

#tbl(tab((1.6fr, 1fr, 1fr, 1fr),
  table.header([Vệt và nhịp bit], [0–3 ms], [3–6 ms], [6–9 ms]),
  [Tin · 1 ms], [101], [–], [–],
  [Mã phát · 0,5 ms], [–], [011101], [–],
  [Xung lỗi · 0,5 ms], [–], [000010], [–],
  [Mã nhận · 0,5 ms], [–], [011111], [–],
  [Tin thu · 1 ms], [–], [–], [101],
), [Năm vệt quy về một trục 0–9 ms. Dấu gạch chỉ đoạn ngoài từ đang xét.])

#pagebreak(weak: true)
== L10. Mã chập và BER <giai-l10>
#nhac-de("10")

=== Câu 1. Lắp đường nối tiếp và Viterbi

+ Đặt $T_b=1/20=0","05$ s. Trong `Repeating Sequence` nhập `Time values = (0:6)/20`, `Output values = [1 0 0 1 1 0 1]`. Nối sang `Rate Transition` chu kỳ ra `1/20` s, rồi `Convolutional Encoder` dùng `poly2trellis(3,[7 5])`, `Continuous`, trạng thái đầu 0 và không puncturing.
+ Nối bộ mã qua `Unbuffer` để trải hai bit. Dùng `Buffer` cỡ 2, chồng lấp 0 và giá trị đầu 0 để ghép lại trước `Viterbi Decoder`. Nhập cùng trellis, `Hard decision`, `Traceback depth = 10`, chế độ liên tục. Nối `Scope/1` từ Rate Transition, /2 từ Unbuffer, /3 từ Viterbi.
+ Đặt `Fixed-step` rời rạc bước `1/40` s, tắt tách tác vụ theo nhịp, dừng `0.9` s. Sáu bit đầu nằm trong $[0;0","3)$ s. Trễ của đường nối tiếp, gom lại và truy hồi là 11 mẫu tin trong cấu hình này. Bit thu đầu tiên cần đối chiếu nằm ở khoảng $11 times 0","05=0","55$ s, sau cửa sổ phát sáu bit đầu. Căn bằng `Find Delay` khi chạy đủ dài rồi mới so hai dãy.

=== Câu 2. Trạng thái, dãy mã và hai vệt

Gọi hai trạng thái trước là $a,b$. Với đa thức $111_2$ và $101_2$, tính $v_1=u⊕a⊕b$, $v_2=u⊕b$ rồi cập nhật $(a,b)$ thành $(u,a)$. Ví dụ tại bước 2, $u=0$ và $(a,b)=(1,0)$ nên $(v_1,v_2)=(1,0)$.

#tbl(tab((.7fr, .7fr, 1fr, .85fr, 1fr),
  table.header([Bước], [Tin], [Trước], [Mã], [Sau]),
  [1], [1], [00], [11], [10],
  [2], [0], [10], [10], [01],
  [3], [0], [01], [11], [00],
  [4], [1], [00], [11], [10],
  [5], [1], [10], [01], [11],
  [6], [0], [11], [01], [01],
), [Sáu bước mã hóa của L10])

Luồng tin `100110` cho mã *`111011110101`*. Tốc độ mã $20/(1/2)=40$ bit/s, $T_"mã"=0","025$ s. Vẽ theo mốc $0","05$ s của từng bit tin rồi chia đôi mỗi ô ở đường mã.

#let l10times-a = ((0,[0]),(1,[0,05]),(2,[0,10]),(3,[0,15]),(4,[0,20]),(5,[0,25]),(6,[0,30]))
#let l10times-b = ((0,[0]),(2,[0,05]),(4,[0,10]),(6,[0,15]),(8,[0,20]),(10,[0,25]),(12,[0,30]))
#figure(stack(
  nrz((1,0,0,1,1,0), [Mức bit tin], ticks:l10times-a),
  nrz((1,1,1,0,1,1,1,1,0,1,0,1), [Mức bit mã], ticks:l10times-b),
  spacing: 6pt,
), caption: [Hai vệt tự luận của đề L10 tại tốc độ tin 20 bit/s])

=== Câu 3. Hai tuyến đo BER

+ Dùng `Bernoulli Binary Generator`, `Probability of a zero = 0.5`, `Sample time = 1/20` s, một mẫu/khung, kiểu double. Rẽ cùng nguồn qua hai tuyến. Tuyến có mã nối `Convolutional Encoder`, `BPSK Modulator Baseband`, `AWGN Channel`, `BPSK Demodulator Baseband`, `Viterbi Decoder` theo thứ tự. Chuyển thẳng vector mã hai bit giữa các khối. Tuyến không mã dùng cặp BPSK và một AWGN ở giữa. Đặt pha 0 và quyết định cứng cho các cặp BPSK, giữ trellis và độ sâu truy hồi như Câu 1.
+ Hai AWGN đặt chế độ Eb/No, một bit/ký hiệu, một mẫu/ký hiệu, công suất 1 W. Đặt cùng mốc dB theo giả thiết đề. Nối nguồn vào cổng Tx của hai `Error Rate Calculation`. Cổng Rx tuyến có mã lấy từ Viterbi với trễ 10 mẫu tin khi truyền vector trực tiếp. Cổng Rx tuyến không mã lấy từ BPSK Demodulator Baseband, trễ 0. Chọn `Output data = Port`, đấu mỗi ngõ ra tới một Display. Căn trễ với lượt kênh sạch rồi mới mở nhiễu.
+ Từ số đếm đề cho, BER có mã là $7/9990 approx 7","0070 times 10^(-4)$, BER không mã là $125/10000=1","25 times 10^(-2)$. Mã sửa sai giảm lỗi trong lượt này và phát sinh trễ truy hồi. Ở cùng tốc độ tin, mỗi bit tin cho hai bit mã nên nhánh có mã dùng gấp đôi số ký hiệu BPSK. Ghi rõ điều kiện đặt Eb/No tại kênh.

#include "14-loi-giai-analog.typ"
#include "15-loi-giai-pcm.typ"
#include "16-loi-giai-digital.typ"
#include "17-loi-giai-ma-hoa.typ"
#include "24-loi-giai-bo-sung.typ"
