#import "config.typ": tab, tbl
#import "ten-khoi.typ": doi-chieu-khoi

== Điều chế số dải qua. Nguồn, sóng mang và quyết định <lap-so>

=== Nguồn và bộ đo dùng lại cho bốn sơ đồ

#doi-chieu-khoi("Bernoulli Binary Generator", ([Nguồn sóng mang phát và dao động nội ở thu], "Sine Wave"), "Find Delay", "Error Rate Calculation", "Integrate and Dump", "Relay", "Zero-Order Hold")

+ Kéo `Bernoulli Binary Generator`. Với OOK, BFSK và BPSK, đặt `Probability of a zero = 0.5`, `Sample time = 1/1000`, `Samples per frame = 1` và `Output data type = double`. Với QPSK, đổi thành `Sample time = 1/2000` và `Samples per frame = 2`. Khi đề cho chuỗi cố định, kiểm tra ánh xạ với chính chuỗi đó. Dùng nguồn Bernoulli khi đo thống kê.
+ Mọi `Sine Wave` của Bài 5 dùng kiểu `Time based`, biên độ 1, `Bias = 0`, `Sample time = 1/100000`. Điền tần số góc và pha theo bảng. Tạo mỗi sóng mang bằng một khối riêng để có thể quan sát hoặc thay pha độc lập. Dùng solver `Fixed-step` rời rạc, bước `1/100000` s, chạy thử đến `0.1` s.
+ Dây phát nối vào `Find Delay/sRef` và `Error Rate Calculation/Tx`. Dây thu nối vào `Find Delay/sDel` và `Error Rate Calculation/Rx`. Nối đầu ra mỗi bộ đo vào một `Display` riêng. Đặt `Correlation window length (samples) = 200` trong Find Delay. Trong Error Rate Calculation, để `Computation mode = Entire frame`, `Output data = Port`, `Computation delay = 0`. Chạy đường sạch để đo `Receive delay` trước khi bật nhiễu.
+ Với `Integrate and Dump`, điền `Integration period (number of samples)` theo số mẫu trên bit hoặc ký hiệu, `Offset (number of samples) = 0`, bỏ `Output intermediate values` để đọc một tổng mỗi khoảng. Với `Relay`, điền hai ngưỡng theo từng mạch, `Output when on = 1`, `Output when off = 0`. `Sample time` ở Relay và `Zero-Order Hold` tiếp theo đều bằng chu kỳ bit.

#tbl(
  tab(
    (1fr, 2.25fr, 1.55fr, 1.4fr),
    table.header([Mạch], [Từng `Sine Wave`, theo thứ tự kéo], [Tích lũy], [Trễ tham khảo]),
    [OOK],
    [Phát và thu: cả hai `2*pi*10000`, pha 0.],
    [Lọc thông thấp, Relay.],
    [1 bit, chưa tạo dạng xung.],
    [BFSK],
    [Phát 10 kHz, phát 15 kHz, thu 10 kHz, thu 15 kHz. Pha 0.],
    [100 mẫu/bit trên mỗi nhánh.],
    [1 bit.],
    [BPSK],
    [Phát và thu: cả hai `2*pi*10000`, pha 0.],
    [100 mẫu/bit.],
    [1 bit.],
    [QPSK],
    [Phát I, phát Q, thu I, thu Q. Cả bốn 10 kHz. Pha `0, pi/2, 0, pi/2`.],
    [100 mẫu/ký hiệu trên mỗi nhánh.],
    [2 bit, bằng 1 ký hiệu.],
  ),
  [Cấu hình sóng mang và nhịp quyết định của các mạch dải qua Bài 5],
)

=== OOK theo Hình 5.5 <lap-ook>

#doi-chieu-khoi("Product", "Digital Filter Design", "Relay", "Zero-Order Hold", "Scope")

+ Kéo hai `Product`. Nối nguồn Bernoulli vào cổng 1 Product phát, `Sine Wave` phát vào cổng 2. Nối Product phát vào cổng 1 Product thu, `Sine Wave` thu vào cổng 2. Nếu đề có nhiễu, chèn kênh giữa hai Product.
+ Nối Product thu vào `Digital Filter Design`. Chọn `Lowpass`, `FIR`, `Equiripple`, bậc tối thiểu, đơn vị Hz. Nhập `Fs = 100000`, `Fpass = 1500`, `Fstop = 6000`, `Apass = 1` dB và `Astop = 50` dB. Nhấn `Design Filter`. Nối lọc vào `Relay` có ngưỡng bật 0,3, tắt 0,2, rồi nối `Zero-Order Hold`. Cả Relay và Zero-Order Hold dùng `1/1000` s.
+ `Scope1` nhận nguồn bit, sóng mang phát, Product phát. `Scope2` nhận nguồn bit, Product phát, Product thu, lọc, Relay, Zero-Order Hold theo thứ tự sáu cổng. Hai `Spectrum Analyzer` nhận bit nguồn và Product phát. Đấu bộ đo theo hướng dẫn chung, dùng ngõ cuối Zero-Order Hold cho dây thu.

Khoảng bit 0 nằm tại 0 V ở ngõ phát. Hai mức lý tưởng sau lọc là 0 và 0,5. Kiểm tra các mốc khe cách nhau 1 ms. Xem phép khai triển và hình từng vệt ở @digital-ook.

Nếu Simulink báo lỗi chuyển dữ liệu ở ngõ vào Relay, đặt `Rate Transition` giữa lọc và Relay, cho `Output port sample time = 1/1000` s theo nhịp bit. Đưa ngõ ra Rate Transition đến Relay và giữ dây quan sát ở đầu ra lọc nếu đề yêu cầu. Chạy kênh sạch rồi đo lại trễ trước khi ghi BER.

=== BFSK theo Hình 5.7 <lap-bfsk>

#doi-chieu-khoi("Sine Wave", "Constant", "Add", "Gain", "Product", "Integrate and Dump", "Relay")

+ Dựng nhánh bit 1 bằng `Product1`. Nối bit nguồn vào cổng 1, `Sine Wave1` với `2*pi*10000` vào cổng 2. Dựng nhánh bit 0 bằng `Constant` giá trị `-1`, `Add1` dấu `++`, `Gain` giá trị `-1`, `Product2` và `Sine Wave2` có `2*pi*15000`. Nối nguồn bit đến Add1/1, Constant đến Add1/2, Add1 đến Gain, Gain đến Product2/1 và sóng mang 15 kHz đến Product2/2.
+ Từ Product1 và Product2 nối hai cổng của `Add2` dấu `++`. Đầu ra Add2 rẽ đến cổng 1 của hai `Product` thu. Nối `Sine Wave3` 10 kHz vào cổng 2 Product thu thứ nhất, `Sine Wave4` 15 kHz vào cổng 2 Product thu thứ hai. Trường hợp qua kênh, chèn AWGN trước điểm rẽ.
+ Nối mỗi Product thu vào một `Integrate and Dump` cỡ 100 mẫu. Dùng `Add3` dấu `+-`. Nối tổng nhánh 10 kHz vào cổng 1, tổng nhánh 15 kHz vào cổng 2. Sau Add3, nối `Relay` bật 1, tắt 0, rồi `Zero-Order Hold`. Cả hai đặt `1/1000` s. Lấy bit thu sau Zero-Order Hold cho bộ đo.
+ `Scope1` nhận nguồn, Product1, Product2, Add2. `Scope2` nhận tổng 10 kHz, tổng 15 kHz, Add3, Product thu 10 kHz, Product thu 15 kHz. `Scope3` nhận nguồn, Relay, Zero-Order Hold. Hai `Spectrum Analyzer` lấy bit nguồn và ngõ Add2 ở Hình 5.7. Trên dây Add3, kiểm tra hai mức ±50 với kênh sạch. Trình bày quy tắc quyết định và phổ theo @digital-bfsk.

```simulink
Bit nguồn → Product1/1; Sin 10 kHz → Product1/2
Bit nguồn → Add1/1; Constant -1 → Add1/2; Add1 → Gain -1 → Product2/1
Sin 15 kHz → Product2/2; Product1 và Product2 → Add2
Add2 → hai Product thu → hai Integrate and Dump → Add3 (+−)
Add3 → Relay → Zero-Order Hold → Rx
```

=== BPSK theo Hình 5.9 <lap-bpsk>

#doi-chieu-khoi("BPSK Modulator Baseband", "Complex to Real-Imag", "Product", "Integrate and Dump", "Real-Imag to Complex", "BPSK Demodulator Baseband")

+ Kéo `BPSK Modulator Baseband`, nối nguồn Bernoulli vào cổng vào. Đặt `Phase offset (rad) = 0` theo sơ đồ thực hành. Nối bộ điều biến vào `Complex to Real-Imag`, chọn `Output = Real`. Nối phần thực vào cổng 1 Product phát, sóng mang phát vào cổng 2.
+ Nối Product phát vào Product thu/1, sóng mang thu vào Product thu/2. Nối Product thu qua `Integrate and Dump` có cỡ 100, lệch 0. Nối ra `Real-Imag to Complex`, chọn `Input = Real` và đặt phần ảo 0. Đưa số phức sang `BPSK Demodulator Baseband`, chọn `Decision type = Hard decision` và `Phase offset (rad) = 0`.
+ `Scope1` lấy phần thực dải gốc, sóng mang, Product phát. `Scope2` lấy bit nguồn, Product thu, tích lũy và bit quyết định. Dây thu đo lỗi lấy trực tiếp sau bộ giải điều biến. Kiểm tra mức tích lũy ±50. Nếu đề quy định bit 1 tương ứng hệ số dương, đặt pha `pi` ở cả hai khối BPSK và giữ pha sóng mang thu đồng bộ với phát.

=== QPSK theo Hình 5.11 <lap-qpsk>

#doi-chieu-khoi("QPSK Modulator Baseband", "Complex to Real-Imag", "Sine Wave", "Product", "Integrate and Dump", "Real-Imag to Complex", "QPSK Demodulator Baseband")

+ Dùng nguồn hai bit/khung. Kéo `QPSK Modulator Baseband`, chọn `Input type = Bit`, `Constellation ordering = Gray`, `Phase offset (rad) = pi/4`. Nối đầu ra vào `Complex to Real-Imag`, chọn `Output = Real and imag`. Cổng trên đưa $I$ đến Product phát I/1, cổng dưới đưa $Q$ đến Product phát Q/1. Nối `Sine Wave1` pha 0 vào Product phát I/2, `Sine Wave2` pha `pi/2` vào Product phát Q/2. Nối hai tích vào `Add` dấu `++`.
+ Nối Add rẽ đến cổng 1 của cả hai Product thu. Nối `Sine Wave3` pha 0 vào Product thu I/2 và `Sine Wave4` pha `pi/2` vào Product thu Q/2. Sau từng Product thu nối một `Integrate and Dump`, nhập 100 và 0 ở hai ô số mẫu. Mỗi nhánh tích lũy trên 1 ms, tức hai bit tin.
+ Nối tổng I vào cổng thực và tổng Q vào cổng ảo của `Real-Imag to Complex`. Chọn `Input = Real and imag`. Nối ngõ phức với `QPSK Demodulator Baseband` đặt `Output type = Bit`, `Decision type = Hard decision`, `Constellation ordering = Gray`, `Phase offset (rad) = pi/4`.
+ `Scope1` nhận nguồn theo cặp bit, $I$, $Q$, dải qua sau Add. Hai `Unbuffer` trải nguồn và đầu ra bộ giải điều biến, nối hai đường nối tiếp vào `Scope2`. Theo Hình 5.11, hai đầu bộ đo có thể lấy trực tiếp khung 2 bit trước phát và sau thu. `Receive delay = 2` tính theo *số bit* của khung. Nếu đo sau hai Unbuffer, căn theo hai dây nối tiếp cùng nhịp và kiểm tra lại.

Với chuỗi thử `00 01 11 10`, chòm sao lần lượt nằm ở bốn góc phần tư I, II, III và IV. Ghi cặp dấu của hai tổng theo thứ tự I rồi Q. Nếu các cặp bit bị đảo, kiểm tra dây thực và ảo. Bảng ánh xạ và công thức ở @digital-qpsk.

== Đo băng thông bằng lọc tạo dạng xung <lap-pho-so>

#doi-chieu-khoi("Raised Cosine Transmit Filter", "Raised Cosine Receive Filter", "Unbuffer", "Spectrum Analyzer")

+ Kéo `Raised Cosine Transmit Filter`. Đặt `Filter shape = Square root`, `Filter span in symbols = 10`, `Rolloff factor = 1`, `Output samples per symbol = 10`, `Linear amplitude filter gain = 1`, `Input processing = Columns as channels (frame based)`, `Rate options = Allow multirate processing`. Với $R_s=1000$ baud, dải gốc sau tạo dạng xung có nhịp mẫu 10 kHz. Nếu ngõ ra còn ở dạng khung, dùng `Unbuffer` để trải mẫu trước bộ nhân.
+ *OOK.* Chèn lọc phát giữa Bernoulli và Product phát/1. `Spectrum Analyzer1` lấy sau lọc phát, `Spectrum Analyzer2` sau Product phát. Với sơ đồ Hình 5.6, chèn `Raised Cosine Receive Filter` giữa `Digital Filter Design` và `Relay`. Khối thu chọn `Square root`, span 10, cùng roll-off, `Input samples per symbol = 10`, `Decimation factor = 10`, `Decimation offset = 3`, gain 1. Dùng cấu hình khung và tùy chọn đa tốc độ như lọc phát. Đo lại trễ sau khi đổi bộ lọc.
+ *BFSK.* Chèn lọc phát giữa nguồn bit và Product1/1. Chèn bản sao thứ hai giữa `Gain = -1` và Product2/1. Hai lọc cùng thông số. Lấy phổ dải gốc sau một nhánh lọc và phổ dải qua sau `Add2`.
+ *BPSK.* Nối `BPSK Modulator Baseband` → lọc phát → `Complex to Real-Imag` chọn Real → Product phát/1. Cổng 2 vẫn nhận sóng mang. Gắn hai máy phân tích phổ sau ngõ thực và Product phát.
+ *QPSK.* Nối `QPSK Modulator Baseband` → lọc phát → `Complex to Real-Imag` → hai Product phát → `Add`. Nối máy phân tích dải gốc vào ngõ phức của lọc phát, ưu tiên phổ hai phía. Nối máy phân tích dải qua tại Add. Nếu cần tạo mẫu cùng nhịp 100 kHz trên hai nhánh thì đặt `Output samples per symbol = 100` và thêm mỗi nhánh I, Q một Unbuffer khi khối trả khung. Dùng 10 theo cấu hình phần OOK nếu đề yêu cầu giữ đúng bộ tham số giáo trình.
+ Chạy với $r=1$ rồi $r=0","5$, sửa đồng thời mọi lọc liên quan của mạch. Với $R_s=1$ kbaud, chạy khoảng 2 s và dùng cửa sổ phổ đủ dài để phân giải hai mép. Băng thông danh định là 2 và 1,5 kHz cho OOK/BPSK/QPSK, 7 và 6,5 kHz cho BFSK. Xem @digital-bang-thong để tính từng mép.

== Đo BER. Vị trí kênh, chu kỳ ký hiệu và bộ đếm <lap-ber-so>

#doi-chieu-khoi("AWGN Channel", "Find Delay", "Error Rate Calculation", "Constellation Diagram", "Display")

+ *BPSK hoặc QPSK dải gốc.* Nối `Bernoulli Binary Generator` → bộ điều biến → `AWGN Channel` → bộ giải điều biến. Đặt pha, ánh xạ và quyết định cứng như phiếu BPSK/QPSK. Đổi nguồn thành `Samples per frame = 200`. BPSK giữ `Sample time = 1/1000` và QPSK giữ `1/2000`. Một khung có 200 ký hiệu BPSK hoặc 100 ký hiệu QPSK. Solver rời rạc bước lần lượt 1 ms và 0,5 ms.
+ Rẽ đầu ra bộ điều biến và đầu ra AWGN đến hai `Constellation Diagram`. BPSK so khung nguồn trực tiếp với khung bit thu qua Tx/Rx. QPSK trong Hình 5.14 đưa cả hai dãy qua hai `Unbuffer` trước Tx/Rx. Hai đường cùng định thời có `Receive delay = 0`.
+ *OOK hoặc BFSK dải qua.* Giữ nhịp 100 kHz của @lap-so. OOK đặt kênh sau Product phát và trước Product thu/1. BFSK đặt kênh sau Add2 rồi rẽ chung ngõ kênh tới cả hai Product thu/1. Đo trễ trên đường sạch trước khi chèn kênh. Kết quả thực hành dùng trễ 1 bit cho hai mạch gốc.
+ Trong AWGN, chọn `Mode = Signal to noise ratio (Eb/No)`, nhập mức của đề. Bật `Specify symbol duration in seconds`, điền `Symbol period (s) = 1/1000` cho cả bốn cấu hình gốc. `Number of bits per symbol = 2` với QPSK và 1 với các loại còn lại. Ô `Input signal power, referenced to 1 ohm (watts)` nhận 1 cho BPSK và QPSK dải gốc, 0,25 cho OOK dải qua và 0,5 cho BFSK dải qua khi nguồn cân bằng và sóng mang 1 V. Tính lại công suất tại dây vào kênh nếu biên độ hoặc xác suất bit thay đổi.
+ Chạy hữu hạn để xác nhận `Display` đã nhận ba số theo thứ tự BER, số lỗi và số bit so sánh. Khi đề đòi đủ 100 lỗi, bật `Stop simulation` trong bộ đếm, nhập `Target number of errors = 100`. Nhập giới hạn số bit và thời gian được cho. Nếu cần chạy cho đến tiêu chí đếm lỗi, có thể đặt `Maximum number of symbols = inf` và `Stop time = inf` sau lần chạy thử hữu hạn. Ghi số đếm thực, kể cả khi khung cuối làm số lỗi vượt 100.
