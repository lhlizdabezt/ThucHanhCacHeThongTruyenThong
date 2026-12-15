#import "config.typ": tab, tbl
#import "ten-khoi.typ": doi-chieu-khoi

= Sổ tay dựng mô hình trong MATLAB Simulink R2025b <lap-mo-hinh>

Đọc từ trái sang phải theo thứ tự phát, đường truyền và thu. Các tên trong ô xám như `Sine Wave` là từ khóa tiếng Anh để tìm đúng khối. Tên có thêm số hoặc chức năng, như *Sin tin* và *Nhân thu*, là nhãn đặt sau khi kéo khối. Các phiếu dùng cùng một quy ước về cổng và đơn vị.

== Thao tác trên một mô hình trống <lap-bat-dau>

+ Trong MATLAB, mở *Simulink* → *Blank Model*. Nhấn đúp vùng trống, gõ đúng tên khối rồi nhấn `Enter`. Với `Sine Wave`, `Pulse Generator`, `Constant` và `Product`, chọn khối thuộc thư viện *Simulink*. Với `Sample and Hold`, `Buffer` và `Digital Filter Design`, chọn khối của *DSP System Toolbox*. Với bộ điều biến, kênh và bộ mã, chọn khối của *Communications Toolbox*.
+ Kéo nguồn sang trái, đặt các khối xử lý chính theo hàng ngang và đặt các khối clock bên dưới cổng kích. Đổi tên từng bản sao bằng cách bấm vào nhãn để dễ đối chiếu. Từ tam giác ngõ ra, kéo dây sang cổng vào cần nối. Để rẽ nhánh, giữ `Ctrl` khi kéo từ dây đã có đến cổng vào mới. Bấm đúp dây để đặt tên tín hiệu.
+ Đọc cổng từ trên xuống dưới. Với `Add` và `Product`, hướng dẫn dùng cổng 1 trên, cổng 2 dưới. Với `Switch`, cổng 1 và 3 mang dữ liệu, cổng 2 ở giữa mang xung chọn. Với `Sample and Hold`, cổng 1 nhận dữ liệu, cổng 2 nhận xung. Với `Error Rate Calculation`, cổng `Tx` nhận dãy phát, `Rx` nhận dãy thu. Với `Scope`, thêm một cổng vào cho mỗi dây cần quan sát và chọn bố cục nhiều ô khi cần vẽ riêng từng vệt.
+ Nhấp đúp từng khối, nhập các giá trị trong bảng rồi chọn `Apply` hoặc `OK`. Trong ô tham số Simulink dùng dấu chấm thập phân. Để giữ nhịp lấy mẫu chính xác, nhập dạng phân số như `1/50000`. Cùng một tần số, `Frequency (rad/sec)` nhận `2*pi*f`, còn trường ghi `(Hz)` nhận trực tiếp $f$.
+ Mở `Model Settings` bằng `Ctrl+E`, thẻ `Solver`. Đặt `Type = Fixed-step`, điền độ dài toàn lần chạy ở `Stop time` và nhập bước vào `Fixed-step size (fundamental sample time)`. Với mô hình toàn rời rạc, chọn `Solver = discrete (no continuous states)`. Với `Analog Filter Design` hoặc xung phụ thuộc thời gian và có nhánh liên tục, dùng cấu hình `ode4` đã ghi trong phiếu tương ứng. Chọn bước cố định sao cho mỗi chu kỳ rời rạc bằng số nguyên bước và đủ nhỏ để phân giải xung. Với sơ đồ có `Unbuffer` chạy nhịp nhanh, kiểm tra cả chu kỳ bit trên dây nối tiếp. Khi dùng chế độ một tác vụ như mô hình Đề mẫu 2, bỏ chọn `Treat each discrete rate as a separate task` trong phần tùy chọn solver. [16], [20]
+ Chọn `Ctrl+D` để cập nhật sơ đồ. Bật hiển thị chú giải thời gian mẫu trong thẻ `Debug` nếu cần phân biệt các nhịp. Chạy đoạn ngắn bằng `Run`. Mở `Scope`, dùng `Autoscale` rồi phóng vùng yêu cầu bằng chuột. Sau khi đối chiếu số cổng và số mẫu, đặt thời gian chạy cuối và lưu mô hình theo tên trên đề.

Khi đề yêu cầu ghi phổ, để máy phân tích tự nhận tần số mẫu từ đầu vào hoặc nhập đúng giá trị của tín hiệu tại dây đó. Đo phổ dải gốc và dải qua trên hai điểm riêng khi nhịp mẫu khác nhau. Cùng một Scope có thể nhận cả đường rời rạc và liên tục, nhưng mốc so sánh là mốc thời gian chung. Tên, đơn vị và thứ tự vệt trong câu trả lời phải khớp với dây đã đấu.

== AM. Hai nguồn phát, một dao động nội và đường thu <lap-am>

=== Lắp mạch cơ sở của Hình 2.1 và Hình 2.2

#doi-chieu-khoi(([Nguồn tin, sóng mang phát và dao động nội ở thu], "Sine Wave"), "Constant", "Add", "Product", "Digital Filter Design", "Scope")

+ Kéo ba `Sine Wave`. Đặt bản thứ nhất làm *Sin tin*, bản thứ hai làm *Sóng mang phát*, bản thứ ba làm *Sóng mang thu*. Cả ba chọn `Sine type = Time based`, `Time (t) = Use simulation time`, `Bias = 0`. Với bài cho sóng cos, nhập `Phase (rad) = pi/2` cho nguồn tương ứng. Với yêu cầu thu đồng bộ, bản thứ ba giữ cùng tần số và pha với bản thứ hai.
+ Đối với DSB-FC, kéo một `Constant` và một `Add` có `List of signs = ++`. Nối *Sin tin* vào cổng 1 của Add và Constant vào cổng 2. Nối `Add/1` vào cổng 1 của `Product` thứ nhất. Với DSB-SC, nối thẳng *Sin tin* vào cổng 1 của Product thứ nhất. Nối *Sóng mang phát* vào cổng 2 trong cả hai trường hợp.
+ Kéo `Product` thứ hai và `Digital Filter Design` gọi là *Lọc thu*. Nối ngõ ra `Product` phát đến cổng 1 của `Product` thu. Nối ngõ ra `Sine Wave` tạo dao động nội (*Sóng mang thu*) đến cổng 2 bên dưới của `Product` thu. Nối ngõ ra `Product` thu vào *Lọc thu*. Ở cửa sổ *Filter Designer*, chọn `Lowpass`, `FIR`, `Window`, `Hamming`, `Specify order`, `Scale Passband`, đơn vị `Hz`. Nhập bậc, `Fs`, `Fc` rồi nhấn `Design Filter`. Dùng bảng dưới để nhập bộ thông số của đúng hình.

#tbl(
  tab(
    (1.05fr, 1.5fr, 1.42fr, 1.46fr, 1.38fr),
    table.header([Sơ đồ], [Sin tin], [Sóng mang phát và thu], [Nhịp chung], [Lọc thu]),
    [DSB-FC],
    [1 V, `2*pi*200`, pha 0. Constant `5`.],
    [1 V, `2*pi*5000`, pha 0.],
    [`1/50000` s. Dừng `0.05` s.],
    [Bậc 30, `Fs=50000`, `Fc=300`.],
    [DSB-SC],
    [1 V, `2*pi*1000`, pha 0.],
    [1 V, `2*pi*10000`, pha 0.],
    [`1/100000` s. Dừng `0.05` s.],
    [Bậc 30, `Fs=100000`, `Fc=2000`.],
    [SSB],
    [Cùng nguồn như DSB-SC.],
    [Cùng tần số và pha như DSB-SC.],
    [`1/100000` s. Dừng `0.05` s.],
    [Bậc 30, `Fs=100000`, `Fc=2000`.],
    [DSB-SC qua AWGN],
    [1 V, `2*pi*200`, pha 0.],
    [1 V, `2*pi*5000`, pha 0.],
    [`1/50000` s. Đo công suất `10` s.],
    [Bậc 30, `Fs=50000`, `Fc=300`.],
  ),
  [Thông số gốc cho ba nguồn sin và bộ lọc thu của Bài 2],
)

+ Đấu `Scope1` bằng 3 cổng, theo thứ tự *Sin tin*, *Sóng mang phát*, *Product phát*. Đấu `Scope2` bằng 2 cổng, *Sin tin* và *Lọc thu*. Kéo ba `Spectrum Analyzer`, mỗi máy một cổng, nối lần lượt vào *Product phát*, *Product thu* và *Lọc thu*. Khi câu hỏi cần quan sát sau trừ DC hoặc sau nhân bù, mở thêm cổng cho dây sau hiệu chỉnh.
+ Chọn solver rời rạc bước chính bằng chu kỳ mẫu của bảng. Khi bài yêu cầu căn biên độ DSB-FC, nối *Lọc thu* vào cổng dương của `Sum` đặt `+-`. Nối một `Constant` mang giá trị DC cần trừ vào cổng âm. Nối `Sum` sang `Gain` có hệ số 2 trong phép tính lý tưởng. Quan sát `Gain` cùng tín hiệu tin và căn lại biên độ theo đáp ứng lọc thực tế khi đề yêu cầu.

```simulink
Sin tin → Add/1 (DSB-FC); Constant → Add/2; Add → Product phát/1
Sin tin → Product phát/1 (DSB-SC)
Sóng mang phát → Product phát/2
Product phát → Product thu/1; Sóng mang thu → Product thu/2
Product thu → Digital Filter Design → Scope2/2
```

Kiểm tra theo đúng thứ tự phép nhân. DSB-FC có ba vạch dương 4,8; 5 và 5,2 kHz, sau lọc giữ DC và 200 Hz. DSB-SC ở 10 kHz có hai vạch 9 và 11 kHz, sau lọc giữ 1 kHz. Các biểu thức và hình tương ứng nằm ở @rev-am.

=== SSB. Chèn bộ lọc phát theo Hình 2.3

#doi-chieu-khoi(([Lọc chọn biên ở phát và lọc thông thấp ở thu], "Digital Filter Design"), "Product", "Spectrum Analyzer")

+ Dùng cấu hình DSB-SC. Ngắt dây từ Product phát sang Product thu. Kéo thêm một `Digital Filter Design`, gọi là *Chọn biên*. Nối Product phát vào *Chọn biên*, rồi nối đầu ra bộ lọc này sang cổng 1 của Product thu. Đường sóng mang thu vẫn vào cổng 2.
+ Ở *Chọn biên*, đặt FIR Hamming bậc 200, `Fs = 100000` Hz, `Fc = 10000` Hz. Chọn `Lowpass` để giữ 9 kHz như Bài 2. Với bài luyện yêu cầu USB, dùng `Highpass` để giữ 11 kHz. Xác nhận bậc và mép lọc trên đáp ứng, nhấn `Design Filter`. Lọc thu vẫn là thông thấp bậc 30, biên 2 kHz.
+ Đặt `Scope1` có 4 ngõ: tin, sóng mang, trước chọn biên và sau chọn biên. Nối bốn `Spectrum Analyzer` lần lượt ngay sau Product phát, Chọn biên, Product thu, Lọc thu. `Scope2` giữ cặp nguồn–thu. Khi giữ LSB, bốn màn hình lần lượt cho 9 và 11 kHz, 9 kHz, 1 và 19 kHz, rồi 1 kHz. Khi giữ USB, thay 9 bằng 11 tại điểm thứ hai và thay 19 bằng 21 tại điểm thứ ba.

=== AM qua nhiễu. Chèn kênh và đo công suất

#doi-chieu-khoi("AWGN Channel", "Math Function", "Mean", "Display", "Spectrum Analyzer")

+ Dùng cấu hình DSB-SC có tần số tin 200 Hz theo bảng. Kéo `AWGN Channel` giữa Product phát và cổng 1 Product thu. Cổng 2 Product thu vẫn nhận dao động nội. Chọn `Mode = Variance`, `Noise variance source = Parameter`, `Noise variance = 1`.
+ Kéo hai `Math Function` và chọn `Function = magnitude^2`. Nhánh trên nhận ngõ ra Product phát, nhánh dưới nhận ngõ ra AWGN. Nối từng nhánh qua một `Mean`, bật `Running mean`, rồi qua `Display`. Khi cần đo nhiễu riêng, thêm `Sum` với dấu `+-`, vào 1 từ AWGN, vào 2 từ Product phát, đưa hiệu qua một nhánh bình phương–trung bình tương tự.
+ Đấu máy phân tích phổ thứ tư để nhìn tín hiệu ngay sau kênh. Bốn điểm đo theo thứ tự trước kênh, sau kênh, sau nhân thu, sau lọc. Khi chạy đủ lâu, hai Display trước và sau kênh xấp xỉ 0,25 và 1,25 V². Đọc (và ghi) SNR đầu vào theo công suất tín hiệu chia công suất nhiễu suy ra ở @rev-am.

== FM. Nối bộ điều biến và khôi phục theo Hình 3.1–3.2 <lap-fm>

#doi-chieu-khoi("Sine Wave", "FM Modulator Passband", "Derivative", "Discrete Transfer Fcn", "Math Function", "Pulse Generator", "Sample and Hold", "Digital Filter Design", "Subtract", "Divide")

+ Kéo `Sine Wave` làm tín hiệu tin, chọn `Time based`, biên độ `1`, độ lệch và pha `0`, `Frequency (rad/sec) = 2*pi*500`, `Sample time = 1/50000`. Kéo `FM Modulator Passband`, nối `Sine Wave/1` vào cổng vào duy nhất. Nhập `Carrier frequency (Hz) = 5000`, `Initial phase (rad) = 0` và `Frequency deviation (Hz) = 1000`. Nếu câu yêu cầu quan sát sóng mang, thêm một `Sine Wave` có biên độ 1, `2*pi*5000` và pha `pi/2`, chỉ nối đến cổng quan sát.
+ Nối nguồn tin và FM lần lượt vào cổng 1 và 2 của `Scope`. Rẽ hai dây đến hai `Spectrum Analyzer` riêng. Chạy khâu phát với solver rời rạc bước `1/50000` s, dừng `0.1` s, xem 0–10 ms. Khi tin đạt đỉnh dương ở 0,5 ms, FM có tần số tức thời 6 kHz. Đỉnh âm ở 1,5 ms cho 4 kHz. Trên phổ, các vạch lân cận cách 0,5 kHz.
+ Để dựng khâu thu đúng Hình 3.2, thêm `Derivative` sau đầu ra FM, rồi `Math Function` với `Function = square`. Nối ngõ ra bình phương vào cổng dữ liệu (1) của `Sample and Hold`, đặt `Trigger type = Rising edge`, `Initial condition = 0`, bỏ `Latch (buffer) input`. Thêm `Pulse Generator` bên dưới và nối ngõ ra vào cổng kích (2). Chọn `Time based`, biên độ 1, `Period (secs) = 1/50000`, `Pulse Width (% of period) = 50`, trễ 0 s.
+ Với ngõ FM rời rạc, mô hình đã kiểm tra dùng `Discrete Transfer Fcn` để thực hiện phép đạo hàm sai phân ở đúng nhịp của FM. Đặt `Numerator = [1 -1]*50000`, `Denominator = [1 0]`, `Initial states = 0`, `Sample time = 1/50000`. Cắm vào đúng vị trí của `Derivative`, giữa FM và Math Function. Đây là phép lấy hiệu mẫu hiện tại với mẫu liền trước rồi chia cho chu kỳ mẫu. Khi đề yêu cầu khối `Derivative` cụ thể, dùng sơ đồ được yêu cầu và kiểm tra tín hiệu tại ngõ ra đạo hàm trước khi lắp tiếp.
+ Nối `Sample and Hold/1` sang `Rate Transition`. Nhập `Output port sample time = 1/50000`. Từ Rate Transition nối đến `Digital Filter Design`. Đặt `Lowpass`, `FIR: Window Hamming`, bậc 330, `Fs = 50000` và `Fc = 750` Hz. Nhấn `Design Filter`. Nối `Spectrum Analyzer2` tại ngõ lọc trước khử DC, để phân biệt vạch 0 Hz, thành phần 500 Hz và phần dư 1.000 Hz.
+ Kéo `Subtract` (hoặc `Add` với dấu `+-`), `Divide` và hai `Constant`. Nối ngõ lọc vào cổng dương của Subtract, hằng DC vào cổng âm. Nối kết quả vào cổng tử của Divide, hằng biên độ vào cổng mẫu. Với mô hình sai phân và lọc ở trên, dùng giá trị khởi đầu `4.854343e8` (DC) và `1.832735e8` (hệ số chia), rồi chỉnh theo hai đỉnh ở đoạn xác lập nếu biên độ chưa đạt 1 V. Nối `Scope1/1` từ nguồn tin, `Scope1/2` từ Divide. Rẽ đầu ra Divide tới `Spectrum Analyzer3`.
+ Ở mô hình thu, dùng bước `1e-5` s, solver `ode4`, dừng `0.2` s. Mở `Scope1`, xem một đoạn gần cuối lần chạy. Tin và tín hiệu đã khôi phục có chu kỳ 2 ms. Ghi độ lệch thời gian quan sát được và so biên độ sau căn chỉnh. Dùng @rev-fm để tính trước các thành phần DC, 500 Hz và 1.000 Hz rồi mới nhận xét.

```simulink
Sine Wave → FM Modulator Passband → đạo hàm → Math Function (square)
Math Function → Sample and Hold/1; Pulse Generator → Sample and Hold/2
Sample and Hold → Rate Transition → Digital Filter Design → Subtract/1
Constant DC → Subtract/2; Subtract → Divide/1; Constant mức → Divide/2
```
