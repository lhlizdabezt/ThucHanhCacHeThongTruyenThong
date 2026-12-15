#import "config.typ": tab, tbl
#import "ten-khoi.typ": doi-chieu-khoi

== PCM. Điện áp vào, mã nguyên và chuỗi nối tiếp <lap-pcm>

#doi-chieu-khoi("Constant", "Sine Wave", "Sample and Hold", "Zero-Order Hold", "Uniform Encoder", "Integer to Bit Converter", "Unbuffer", "Probe")

+ Kéo `Constant` nếu đầu vào là hằng. Nhập `Constant value = -0.4` cho lần đầu, thay bằng `0.3` cho lần sau. Với nguồn sin, kéo `Sine Wave`, đặt `Time based`, biên độ 1 V, `Bias = 0`, pha 0, `Frequency (rad/sec) = 2*pi*3000`, `Sample time = 0` khi dùng nguồn liên tục và solver `ode4`.
+ Kéo `Sample and Hold` và `Pulse Generator`. Nguồn hằng hoặc sin đi tới cổng dữ liệu (1), xung đi tới cổng kích (2). Đặt giữ mẫu sườn lên, điều kiện đầu `0`, bỏ `Latch (buffer) input`. Ở xung, đặt `Pulse type = Time based`, `Amplitude = 1`, `Pulse Width (% of period) = 50`, `Phase delay = 0`. Nhập chu kỳ theo dòng tương ứng trong bảng.
+ Nối giữ mẫu vào `Rate Transition` và đặt `Output port sample time` đúng bằng chu kỳ xung. Nối khối này vào `Uniform Encoder`. Đặt `Peak = 1`, `Bits` theo đề, chọn `Unsigned integer` cho không dấu hoặc `Signed integer` cho có dấu. Chỉnh `Integer to Bit Converter` kế tiếp với cùng số bit, `Treat input values as = Unsigned` hoặc `Signed` tương ứng, `Output bit order = MSB first`. Nối vào `Unbuffer`, điều kiện đầu `0`. Tại đây mỗi ngõ cập nhật là một bit.
+ Đặt một `Scope` có sáu cổng. Lần lượt rẽ vào cổng 1 nguồn, cổng 2 xung, cổng 3 sau giữ mẫu, cổng 4 sau chuyển nhịp, cổng 5 sau Uniform Encoder, cổng 6 sau Unbuffer. Dùng hai trục mức khác nhau cho cổng 5 và 6 để đọc rõ giá trị nguyên và bit. Với `Probe`, bật mục `Sample time`, tắt các mục kích thước và tín hiệu phức. Nối vào dây sau Unbuffer, đưa ngõ mẫu đến `Display` nếu đề yêu cầu ghi chu kỳ.

#tbl(
  tab(
    (1.12fr, 1.13fr, .84fr, 1.27fr, 1.25fr),
    table.header(
      [Bài thử],
      [Chu kỳ xung và chuyển nhịp],
      [Bit và dấu],
      [Bước `ode4`, thời gian dừng (s)],
      [Kết quả chính],
    ),
    [Hằng Bài 4],
    [`1/8000` s],
    [8, có hoặc không dấu],
    [`1/512000`, `0.004`],
    [125 µs/mẫu, 15,625 µs/bit.],
    [Sin Bài 4],
    [`1/64000` s],
    [5, không dấu],
    [`1/2560000`, `0.02`],
    [15,625 µs/mẫu, 3,125 µs/bit.],
    [Theo đề mới],
    [`1/fs` với $f_s$ đề cho],
    [`n` theo số mức],
    [Bước là ước của thời gian bit và nửa chu kỳ xung.],
    [Đọc Probe bằng giây trước khi đổi µs.],
  ),
  [Nhịp xây dựng và kiểm tra mô hình PCM một luồng],
)

=== Nối lại từ mã và khôi phục điện áp

#doi-chieu-khoi("Buffer", "Bit to Integer Converter", "Uniform Decoder", "Analog Filter Design", "Scope")

+ Rẽ nhánh từ `Unbuffer` sang `Buffer`. Nhập `Output buffer size = 5` khi làm Câu 6 Bài 4, hoặc bằng số bit của từ mã theo đề. Đặt `Buffer overlap = 0` và giá trị đầu `0`, giữ ngõ ra vector. Nối `Buffer` vào `Bit to Integer Converter`. Chọn `Number of bits per integer` bằng cỡ Buffer, `Input bit order = MSB first`, và chọn `Unsigned` hoặc `Signed` ở mục `After bit packing, treat resulting integer values as` cho khớp bên phát. Đặt `Output data type = Smallest integer` để đưa số nguyên vào Uniform Decoder.
+ Nối bộ đổi số nguyên vào `Uniform Decoder`, nhập lại `Peak` và `Bits` của bên phát, đặt `Overflow mode = Saturate`, `Output type = double`. Nối tiếp `Analog Filter Design`, chọn `Design method = Butterworth`, `Filter type = Lowpass`, `Filter order = 5`, tần số biên thấp `2*pi*3500` rad/s cho nguồn 3 kHz của bài.
+ Nối `Scope2` theo thứ tự bit nối tiếp, vector sau Buffer, mã nguyên, điện áp bậc thang sau Decoder, điện áp sau lọc. `Scope3/1` lấy trực tiếp từ nguồn, `Scope3/2` lấy sau lọc. Đợi hết quá độ rồi đối chiếu chu kỳ. Trong `Uniform Decoder`, mã không dấu 0 ứng với $-V_p$ và mỗi lần tăng mã lên 1 thì mức ra tăng $Delta$. Đây là mức biên dưới của khoảng lượng tử. Nếu đề hỏi mức đại diện theo nguyên lý lượng tử của Bài 4, lấy điểm giữa khoảng. #link("https://www.mathworks.com/help/dsp/ref/uniformdecoder.html")[Uniform Decoder].

```simulink
Nguồn → Sample and Hold/1; Pulse Generator → Sample and Hold/2
Sample and Hold → Rate Transition → Uniform Encoder
Uniform Encoder → Integer to Bit Converter → Unbuffer
Unbuffer → Buffer → Bit to Integer Converter → Uniform Decoder
Uniform Decoder → Analog Filter Design → Scope so sánh
```

Với phép thử không dấu −0,4 V và +0,3 V của Bài 4, cổng 5 hiển thị lần lượt 76 và 166. Cổng 6 cho các từ `01001100` và `10100110`. Đổi đồng thời hai khối phía phát sang có dấu để được −52, 38 và các từ `11001100`, `00100110`. Xem bảng tính tay ở @pcm-tdm.

== PCM–TDM. Mỗi luồng một từ, mỗi khung một lượt ghép <lap-pcm-tdm>

#doi-chieu-khoi("Vector Concatenate", "Unbuffer", "Buffer", "Multiport Selector", "Bit to Integer Converter", "Uniform Decoder", "Analog Filter Design")

+ Dựng một nhánh đến tận `Integer to Bit Converter` như @lap-pcm. Nhân bản thành hai hoặc ba nhánh. Trong Bài 4, khối phát chung `Pulse Generator` chu kỳ `1/8000`, rộng 50%, trễ 0. Rẽ cùng dây xung vào cổng kích của từng `Sample and Hold`. Các cổng dữ liệu nhận các `Sine Wave` riêng, lần lượt `2*pi*3000`, `2*pi*2000`, và `2*pi*1000` nếu có luồng ba. Giữ biên độ 1, pha 0, `Sample time = 0`. Từng `Rate Transition` đặt thời gian đầu ra đúng `1/8000` s.
+ Nối ngõ vector của mỗi `Integer to Bit Converter` trực tiếp vào cổng lần lượt của `Vector Concatenate`. Chọn `Mode = Vector` và `Number of inputs` bằng số luồng. Nối ngõ vector tổng vào `Unbuffer` chung. Khi cần xem đường PCM riêng của từng luồng, rẽ từng vector đi qua một `Unbuffer` riêng và nối vào `Scope`. Các Unbuffer riêng chỉ phục vụ quan sát.
+ Đấu dây nối tiếp tổng vào `Buffer` phía thu, đặt cỡ bằng tổng số bit trong khung, chồng lấp 0. Nối Buffer vào `Multiport Selector`, chọn `Select = Rows` và nhập ô chỉ số theo bảng. Cổng ra đầu tiên là danh sách chỉ số đầu tiên trong dấu ngoặc nhọn. Nếu thay bằng các khối `Selector`, mỗi khối nhận toàn bộ ngõ Buffer và dùng `Index mode = One-based`, `Index Option = Index vector (dialog)`, chỉ số như hàng tương ứng.
+ Với mỗi cổng ra Selector, nối qua một bộ ba `Bit to Integer Converter`, `Uniform Decoder`, `Analog Filter Design`. Trên cùng một nhánh, số bit và dấu phải khớp bên phát. Đặt `Smallest integer` ở bộ đổi bit trước khi đưa tới Decoder. Hai hoặc ba bộ lọc Bài 4 dùng Butterworth thông thấp bậc 5, `2*pi*3500` rad/s. Khi đề riêng cho từng biên, nhập biên của đúng nhánh.
+ Nối `Scope` tổng với xung lấy mẫu ở cổng 1, các PCM riêng ở cổng 2 đến cổng $M+1$, dây PCM–TDM ở cổng $M+2$. Thêm các Scope hai cổng cho cặp nguồn và tín hiệu thu của từng luồng. Rẽ dây tổng sang `Probe` để đối chiếu thời gian bit. Sử dụng `Fixed-step`, `ode4`, theo bảng. Chạy khoảng `0.04` s rồi phóng vùng nhỏ hơn để đọc đủ khe.

#tbl(
  tab(
    (1.02fr, .8fr, 2.18fr, 1.42fr),
    table.header([Số luồng × bit], [Cỡ Buffer], [Ô chỉ số `Multiport Selector`], [Bước ở 8 kHz]),
    [2 × 5],
    [10],
    [`{1:5,6:10}`],
    [`1/640000` s],
    [3 × 5],
    [15],
    [`{1:5,6:10,11:15}`],
    [`1/960000` s],
    [2 × 8],
    [16],
    [`{1:8,9:16}`],
    [`1/1536000` s],
    [3 × 8],
    [24],
    [`{1:8,9:16,17:24}`],
    [`1/1536000` s],
  ),
  [Cỡ khung, thứ tự cổng tách và bước mô phỏng cho các mô hình Bài 4],
)

Khi làm đề có số bit khác nhau, vẫn ghép vector theo thứ tự cổng đã chỉ định. Chẳng hạn nhánh A 4 bit rồi đến B 6 bit thì `Buffer = 10`, ô chỉ số `{1:4,5:10}`, bộ đổi bit của A nhận 4 và của B nhận 6. Khi đổi thứ tự 3–1–2, ngõ ra 1 của Multiport Selector phải được đưa về bộ giải mã luồng 3. Đối chiếu một khung ở ngõ Buffer, từng nhóm sau Selector và mức điện áp sau giải lượng tử trước khi đo tần số trên Scope.

== TDM ghép mẫu theo tỉ lệ 2:1. Hai đề tương đương <lap-tdm-mau>

#doi-chieu-khoi("Sine Wave", "Pulse Generator", "Sample and Hold", "Switch", "Analog Filter Design", "Scope")

Đề mẫu 1 dùng hai điện áp 3 và 6 kHz. Đề L03 dùng 2 và 4 kHz. Hai bài có cùng lịch xung tính theo số bước và khác tần số tuyệt đối.

+ Tạo hai `Sine Wave` và đặt `A=1`, `Bias=0`, pha 0. Với Đề mẫu 1, điền `Frequency (rad/sec)` lần lượt `2*pi*3000` và `2*pi*6000`, cùng `Sample time = 1/1152000`. Với L03, điền `2*pi*2000` và `2*pi*4000`, cùng `1/768000`. Hai nguồn này đi vào cổng dữ liệu (1) của hai `Sample and Hold` mang nhãn *Giữ phát 1* và *Giữ phát 2*.
+ Thêm hai `Sample and Hold` phía thu, mang nhãn *Giữ thu 1* và *Giữ thu 2*. Cả bốn khối đặt `Trigger type = Rising edge`, `Initial condition = 0` và bỏ `Latch (buffer) input`. Đặt một `Switch` giữa hai nhóm. Nối *Giữ phát 2* vào cổng trên 1, *Giữ phát 1* vào cổng dưới 3. Cài `Criteria for passing first input = u2 >= Threshold`, `Threshold = 0.5`. Dây ra Switch rẽ vào cổng dữ liệu của hai *Giữ thu*.
+ Đặt năm `Pulse Generator`. Với từng khối, chọn `Pulse type = Sample based`, `Amplitude = 1`, và `Sample time` bằng đúng bước chung của bài. Điền ba ô chu kỳ, rộng và trễ theo bảng, rồi nối mỗi xung vào cổng ghi ở cột cuối.

#tbl(
  tab(
    (1.06fr, .70fr, .68fr, .58fr, 2fr),
    table.header([Tên xung], [Chu kỳ], [Rộng], [Trễ], [Đích nối]),
    [Phát 1],
    [12],
    [6],
    [0],
    [*Giữ phát 1*, cổng 2],
    [Phát 2],
    [24],
    [12],
    [0],
    [*Giữ phát 2*, cổng 2],
    [Chọn],
    [24],
    [8],
    [8],
    [`Switch`, cổng 2 ở giữa],
    [Thu 1],
    [12],
    [2],
    [6],
    [*Giữ thu 1*, cổng 2],
    [Thu 2],
    [24],
    [2],
    [12],
    [*Giữ thu 2*, cổng 2],
  ),
  [Cấu hình 24 bước một khung cho ghép mẫu TDM],
)

+ Nối hai đầu ra giữ mẫu thu qua hai `Analog Filter Design`. Chọn `Butterworth`, `Lowpass`, bậc 5. Đề mẫu 1 lần lượt nhập `2*pi*4500`, `2*pi*9000`, L03 nhập `2*pi*3000`, `2*pi*6000`, đơn vị rad/s.
+ Đấu `Scope` tổng theo thứ tự *Giữ phát 1*, *Giữ phát 2*, xung *Chọn* và `Switch`. Hai Scope thu có cổng 1 từ nguồn tương ứng và cổng 2 từ lọc tương ứng. Đặt solver `ode4` với bước của bài, `Stop time = 0.004` s. Đo trên khoảng 0–3 khung đầu. Xung *Chọn* cao ở bước 8 đến 15 trong mỗi khung. Các sườn thu nằm ở bước 6, 18 cho luồng 1 và bước 12 cho luồng 2. Xem hình kết quả và các mức theo khe ở @sample-tdm-1.
