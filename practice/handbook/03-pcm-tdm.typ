#let pcm-table(columns, ..cells) = table(
  columns: columns,
  inset: 5pt,
  stroke: 0.5pt + luma(66%),
  fill: (_, row) => if row == 0 { luma(93%) },
  ..cells,
)

#let pcm-figure(asset, description) = figure(
  image("figures/" + asset, width: 100%),
  supplement: [Hình],
  caption: description,
)

#let pcm-chain(..blocks) = {
  let nodes = blocks.pos()
  grid(
    columns: range(2 * nodes.len() - 1).map(i => if calc.even(i) { 1fr } else { auto }),
    column-gutter: 3pt,
    align: center + horizon,
    ..range(2 * nodes.len() - 1).map(i => if calc.even(i) {
      block(width: 100%, stroke: 0.6pt + luma(45%), inset: 5pt)[
        #set par(first-line-indent: 0pt, justify: false)
        #nodes.at(calc.div-euclid(i, 2))
      ]
    } else {
      [→]
    }),
  )
}

#import "ten-khoi.typ": doi-chieu-khoi

= Bài 4. Điều biến mã xung và ghép kênh thời gian <pcm-tdm>

== Nhận dạng yêu cầu và tính thông số trước khi nối khối

PCM biến mẫu điện áp thành từ mã bit qua ba công đoạn lấy mẫu, lượng tử hóa và mã hóa. Ghép PCM–TDM sắp các từ mã của nhiều luồng vào các khe của một khung. Khi đề chỉ yêu cầu ghép mẫu sin bằng xung điều khiển và khôi phục qua lọc, có thể ghép trực tiếp các mẫu giữ đỉnh phẳng. Hai dạng đề dùng chung nguyên tắc phân chia thời gian nhưng đòi hỏi các khối phát và thu khác nhau. (_Bài 4. Điều biến mã xung – Ghép kênh phân chia theo thời gian_, tr. 1–5.)

+ Đọc biên độ $A$, tần số lớn nhất $f_"max"$, số mức $L$, số luồng $M$ và phần khe cấp cho từng luồng. Trường hợp đề hỏi PCM, xác định thêm kiểu có dấu hay không dấu và thứ tự bit.
+ Tính $T_s$, $n$, $Delta$, $R_b$ và thời gian một bit $T_b$. Với TDM nhiều luồng, tính thêm độ dài khung, thời gian khe và tốc độ trên đường truyền tổng.
+ Đánh dấu các điểm dây cần theo dõi trước khi kéo Scope. Các dạng sóng giữ mẫu và giải mã có đơn vị V. Các mức sau bộ mã đều là số nguyên. Chuỗi PCM nối tiếp chỉ có hai mức logic 0 và 1.

$ f_s = 1/T_s, quad f_s > 2 f_"max". $

Lý thuyết Nyquist trong giáo trình cho giới hạn $2 f_"max"$. Chọn tốc độ lớn hơn giới hạn khi được tự chọn để tạo khoảng chuyển tiếp cho bộ lọc. Với sin pha đầu 0, lấy mẫu đúng tại $f_s=2 f$, các mẫu $sin(pi m)$ đều bằng 0.

$ Delta = (V_p^+ - V_p^-)/L, quad n = log_2 L, quad R_b=n f_s, quad T_b=T_s/n. $

Số mức $L=2^n$ ứng với từ mã $n$ bit. Với miền đối xứng $[-1,1]$ V, $Delta$ bằng $2/L$ V. Nếu đề đổi biên độ hoặc miền lượng tử, thay cả hai giới hạn đã cho khi tính độ rộng khoảng. Thông số `Peak` của khối lượng tử và giải lượng tử phải khớp.

== PCM hằng số theo Bài 4, phần thực hành 1

=== Câu 1. Lắp mô hình và giải thích hai khối lấy mẫu

#doi-chieu-khoi("Constant", "Sample and Hold", "Pulse Generator", "Zero-Order Hold", "Uniform Encoder", "Integer to Bit Converter", "Unbuffer")

#figure(
  stack(
    spacing: 6pt,
    pcm-chain([Nguồn], [Giữ mẫu], [Chuyển nhịp], [Lượng tử đều]),
    pcm-chain([Mã nguyên], [Đổi sang bit], [Nối tiếp hóa], [Scope]),
  ),
  supplement: [Hình],
  caption: [Đường xử lý một luồng PCM. Xung phát đưa vào cổng kích của khối giữ mẫu.],
)

+ Kéo lần lượt `Constant`, `Sample and Hold`, `Rate Transition`, `Uniform Encoder`, `Integer to Bit Converter` và `Unbuffer`. Nối `Pulse Generator` vào cổng kích của `Sample and Hold`.
+ Cho xung lấy mẫu 8 kHz và đặt tốc độ đầu ra của `Rate Transition` bằng 8.000 mẫu/s. Mỗi xung có một sườn lên kích hoạt, do đó $T_s=1/8000=125$ µs và thời gian mức cao là $125/2=62,5$ µs.
+ Kéo Scope và nối sáu tín hiệu gồm nguồn, xung lấy mẫu, đầu ra giữ mẫu, đầu ra chuyển nhịp, mã nguyên và bit nối tiếp. Chọn cửa sổ vài chu kỳ lấy mẫu sau đoạn khởi tạo để đọc từ mã.

```simulink
Pulse Generator   Amplitude = 1; Period (secs) = 1/8000
                  Pulse Width (% of period) = 50; Phase delay = 0
Sample and Hold   Trigger type = Rising edge; Initial condition = 0
Rate Transition   Output port sample time = 1/8000
Uniform Encoder   Peak = 1; Bits = 8; Output type = Unsigned integer
Integer to Bit Converter   Bits = 8; Unsigned; MSB first
Unbuffer          Initial conditions = 0
```

#pcm-figure("pcm-constant-model.png", [Ảnh thực hành mô hình điều biến PCM 8 bit cho nguồn hằng, dựng theo hình 4.3 của Bài 4.])

`Sample and Hold` đọc biên độ tức thời tại sườn lên rồi giữ mức đó đến lần kích tiếp theo. `Rate Transition` đưa mẫu sang tốc độ rời rạc yêu cầu của khối kế tiếp. Khi đầu ra chuyển nhịp được cấu hình để bảo đảm truyền dữ liệu xác định, một vài khối có thể hiển thị giá trị khởi tạo trước khi tín hiệu vào xuất hiện ổn định.

=== Câu 2 và 3. Đổi điện áp thành từ mã không dấu

Từ $L=256$ và miền lượng tử $[-1,1]$ V, có $n=8$ bit/mẫu, $Delta=2/256="0,0078125"$ V và $R_b=8000 times 8=64000$ bit/s. Mỗi từ mã dài 125 µs, mỗi bit dài 15,625 µs.

Ở trang 2, giáo trình cho giá trị chuẩn hóa không dấu

$ D_"out" = (V_"in"-V_p^-)/(V_p^+-V_p^-) (2^n-1). $

Để đối chiếu mã nguyên tại Scope, xác định khoảng lượng tử chứa mẫu theo $Delta$ ở trang 1. Khoảng thứ $q$ bắt đầu tại $V_p^-+q Delta$ và kết thúc tại $V_p^-+(q+1)Delta$. Khi đầu vào ở sát biên đỉnh, đọc giá trị giới hạn của khối. Với $V_p=1$ và 8 bit, `Uniform Encoder` xuất trong khoảng 0–255 ở chế độ không dấu.

+ *Câu 2, (−0,4 V).* Giáo trình cho $D_"out" = ((-"0,4")+1)/2 times 255 = "76,5"$. Hai biên của khoảng 76 là $-1+76 Delta=-"0,40625"$ V và $-1+77 Delta=-"0,3984375"$ V. Mẫu nằm trong khoảng 76, nên Scope hiển thị $q=76$. Tách theo trọng số $76=64+8+4$ được từ mã *01001100*, truyền MSB trước.
+ *Câu 3, (0,3 V).* Giáo trình cho $D_"out" = ("0,3"+1)/2 times 255 = "165,75"$. Hai biên của khoảng 166 là $-1+166 Delta="0,296875"$ V và $-1+167 Delta="0,3046875"$ V. Mẫu nằm trong khoảng 166, nên Scope hiển thị $q=166$. Tách theo trọng số $166=128+32+4+2$ được từ mã *10100110*.

#pcm-figure("pcm-constant-negative.png", [Scope của PCM không dấu với đầu vào −0,4 V. Các cặp ô từ trái sang phải lần lượt cho thấy nguồn và xung lấy mẫu, giữ mẫu và chuyển nhịp, mã nguyên và từ bit nối tiếp.])

Giá trị $D_"out"$ là kết quả thay số vào công thức chuẩn hóa. Khi đề yêu cầu ghi từ mã nhị phân hoặc giá trị đo, ghi chỉ số khoảng lượng tử nguyên tương ứng. Cách này giải thích vì sao trường hợp 0,3 V cho mã 166.

=== Câu 4. Đổi sang số nguyên có dấu

Đặt `Uniform Encoder` thành `Signed integer` và `Integer to Bit Converter` thành `Signed`. Giữ `Bits = 8`, `MSB first` và $f_s=8$ kHz. Giáo trình tách hai nửa miền điện áp. Với đầu vào âm và dương, các giá trị chuẩn hóa tương ứng là

$ D_"out"^- = (V_"in"-V_p^-)/(-V_p^-) (2^(n-1)-1), quad V_"in"<0. $
$ D_"out"^+ = V_"in"/V_p^+ (2^(n-1)-1), quad V_"in">=0. $

+ *Đầu vào −0,4 V.* Giáo trình cho $D_"out"^- = "0,6" times 127 = "76,2"$. Đây là vị trí chuẩn hóa trong nửa miền âm tính từ −1 V. Khối có dấu đặt nhãn từ −128 đến 127, nên khoảng $[-52 Delta,-51 Delta)$ chứa −0,4 V có mã nguyên $q=-52$. Ảnh thực hành dùng bộ chuyển bit ở chế độ có dấu. Từ mã bù hai là $2^8-52=204=128+64+8+4$, tức *11001100*.
+ *Đầu vào 0,3 V.* Giáo trình cho $D_"out"^+ = "0,3" times 127 = "38,1"$. Mẫu nằm trong khoảng $[38 Delta,39 Delta)$, nên $q=38$. Tách $38=32+4+2$ được từ mã *00100110*.

#figure(
  pcm-table(
    (1fr, 1fr, 1.5fr, 1fr, 1.4fr),
    [*Đầu vào*], [*Kiểu số*], [*Chuẩn hóa theo bài giảng*], [*Mã nguyên*], [*Từ mã 8 bit*],
    [−0,4 V], [Không dấu], [76,5], [76], [01001100],
    [0,3 V], [Không dấu], [165,75], [166], [10100110],
    [−0,4 V], [Có dấu], [76,2 trên nửa âm], [−52], [11001100],
    [0,3 V], [Có dấu], [38,1 trên nửa dương], [38], [00100110],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Kết quả cần ghi đối với bốn phép thử PCM hằng số.],
)

Bit đầu của từ bù hai cho biết dấu. Muốn đọc lại *11001100*, trước hết tính giá trị không dấu bằng 204 rồi trừ 256 để được −52. Khi trả lời, ghi rõ cột nào là giá trị chuẩn hóa, cột nào là số nguyên do khối xuất và cột nào là từ mã. (_Bài 4_, tr. 1–3.) #link("https://www.mathworks.com/help/dsp/ref/uniformencoder.html")[Uniform Encoder] · #link("https://www.mathworks.com/help/simulink/slref/bittointegerconverter.html")[Bit to Integer Converter]

== PCM tín hiệu sin và khôi phục một luồng

=== Câu 5. PCM 32 mức, nguồn 3 kHz

+ Đặt `Sine Wave` loại theo thời gian, `Amplitude = 1`, `Bias = 0`, `Frequency (rad/sec) = 2*pi*3000`, pha ban đầu 0. Cho nguồn đi qua chuỗi PCM của câu 1.
+ Đổi `Pulse Generator` sang `Period (secs) = 1/64000`, giữ độ rộng 50% và pha trễ 0. Đổi `Rate Transition` sang `Output port sample time = 1/64000`.
+ Đặt `Uniform Encoder` và `Integer to Bit Converter` cùng 5 bit, không dấu, MSB trước. Giữ `Peak = 1` và nối `Unbuffer` để có đường bit nối tiếp.
+ Trên Scope, thu cửa sổ khoảng 0,5–1 ms để thấy nguồn và các mức lấy mẫu. Phóng to đoạn 30–60 µs ở đường bit nếu cần đếm và đối chiếu các từ mã liên tiếp.

$ x(t)=sin(2 pi times 3000 t) thin "V", quad T_s=1/64000="15,625" thin "µs". $
$ n=log_2 32=5, quad Delta=2/32="0,0625" thin "V". $
$ R_b=64000 times 5=320000 thin "bit/s", quad T_b="3,125" thin "µs". $

Nguồn có chu kỳ $1/3000 approx "333,333"$ µs. Đường giữ mẫu có các bậc dài 15,625 µs. Mã sau `Uniform Encoder` nằm trong miền 0–31, lớn khi điện áp gần đỉnh dương và nhỏ khi điện áp gần đỉnh âm. Sau nối tiếp hóa, Scope hiển thị hai mức 0 và 1 với nhịp bit nhanh gấp 5 lần nhịp lấy mẫu.

#pcm-figure("pcm-sine.png", [Scope PCM 5 bit cho nguồn 3 kHz. Từ trên xuống là nguồn, xung lấy mẫu, giữ mẫu, chuyển nhịp và ô cuối so sánh mã nguyên với chuỗi bit.])

=== Câu 6. Giải mã, lọc và đọc Probe

#doi-chieu-khoi("Buffer", "Bit to Integer Converter", "Uniform Decoder", "Analog Filter Design", "Probe", "Scope")

#figure(
  pcm-chain([Chuỗi bit], [Gom 5 bit], [Đổi về mã nguyên], [Giải lượng tử], [Lọc thông thấp]),
  supplement: [Hình],
  caption: [Đường khôi phục điện áp từ PCM 5 bit.],
)

+ Rẽ một nhánh từ đường nối tiếp vào `Probe` và bật `Probe sample time`. Nối đường chính vào `Buffer`.
+ Đặt `Buffer` gom 5 phần tử và `Overlap = 0`. Đặt `Bit to Integer Converter` thành 5 bit, MSB trước, không dấu, `Output data type = Smallest integer`. Sau đó nối `Uniform Decoder`, với `Peak = 1`, `Bits = 5`, `Overflow mode = Saturate`, `Output type = double`.
+ Nối `Analog Filter Design`, chọn Butterworth, Lowpass, bậc 5 và `Passband edge frequency (rad/s) = 2*pi*3500`. Tần số biên 3,5 kHz là cấu hình thực hành cho nguồn 3 kHz. Nếu đề đổi tần số, chọn biên mới phù hợp với phổ nguồn và khoảng cách đến ảnh phổ do lấy mẫu.
+ Nối Scope2 tại chuỗi bit, đầu ra `Buffer`, mã nguyên, mức điện áp giải lượng tử và điện áp sau lọc. Nối Scope3 để so trực tiếp nguồn với điện áp sau lọc.

#pcm-figure("pcm-decoder-model.png", [Mô hình phát và thu PCM 5 bit, có Probe trên đường bit nối tiếp, dựng theo hình 4.5 của Bài 4.])

Khi đọc Scope2, lần theo khôi phục từng bước. Chuỗi nối tiếp có hai mức. `Buffer` đưa ra một vector 5 bit mỗi khung. Sau `Bit to Integer Converter` thu lại mã nguyên từ 0 đến 31. `Uniform Decoder` trả một mức điện áp theo mã, nên đường này có dạng bậc thang. Bộ lọc thông thấp làm trơn bậc thang để thu lại dao động 3 kHz.

Scope3 cho thấy hai đường cùng chu kỳ xấp xỉ 333,333 µs. Tín hiệu khôi phục có thể lệch pha và thay đổi biên độ do gom bit, lượng tử, giữ mẫu và lọc. Dùng phần ổn định sau quá độ để nhận xét.

#pcm-figure("pcm-reconstructed.png", [Scope3 trong Bài 4. Đường trên là sin nguồn, đường dưới là điện áp sau giải mã và lọc thông thấp.])

Probe đặt ngay trên đường nối tiếp đo được $T_b=1/(64000 times 5)="3,125"$ µs. Đặt Probe trên đường mỗi từ mã hoặc sau khi gom đủ 5 bit sẽ thu được thời gian cập nhật 15,625 µs. Ghi rõ vị trí đo trước khi kết luận về đơn vị và tốc độ.

== Ghép hai luồng PCM theo Bài 4, phần thực hành 2

=== Câu 1. Lắp bộ ghép và phân tích chức năng các khối

#doi-chieu-khoi("Vector Concatenate", "Unbuffer", "Buffer", "Multiport Selector", "Uniform Decoder")

Hai nguồn sin có biên độ 1 V và tần số 3 kHz, 2 kHz. Lấy mẫu từng luồng ở 8 kHz. Các encoder và bộ chuyển đổi dùng 5 bit không dấu, MSB trước. Mỗi sườn lên xung tạo một mẫu mới trên từng nhánh.

#figure(
  stack(
    spacing: 6pt,
    pcm-chain([Hai từ mã 5 bit], [Ghép vector 10 bit], [Nối tiếp hóa], [Đường tổng]),
    pcm-chain([Đường tổng], [Gom khung 10 bit], [Chia hai nhóm 5 bit], [Hai nhánh giải mã và lọc]),
  ),
  supplement: [Hình],
  caption: [Kết nối hai nhánh phát và thu PCM–TDM theo hình 4.6 của Bài 4.],
)

+ Dựng hai nhánh từ nguồn đến cổng ra của `Integer to Bit Converter`. Dùng đồng bộ hai xung lấy mẫu 8 kHz, độ rộng 50%, trễ 0. `Rate Transition` trên mỗi nhánh có chu kỳ ra `1/8000`. Các khối lượng tử có `Peak = 1`, số bit bằng 5.
+ Rẽ mỗi vector 5 bit đến một `Unbuffer` riêng nếu cần đưa chuỗi PCM của từng nhánh vào Scope3. Cổng ghép nhận vector 5 bit trực tiếp từ bộ đổi bit của mỗi nhánh.
+ Lắp `Vector Concatenate` hai cổng, theo đúng thứ tự luồng 1 rồi luồng 2. Khối đặt hai vector liên tiếp thành vector 10 phần tử, giữ nguyên thứ tự bit của từng từ. Sau đó nối `Unbuffer` để chuyển vector thành chuỗi bit.
+ Lắp `Buffer` tại phía thu để gom đủ một khung 10 bit, chồng lấp bằng 0. `Multiport Selector` trả hai nhóm theo hàng với chỉ số `{1:5,6:10}`. Cổng đầu thuộc 3 kHz và cổng thứ hai thuộc 2 kHz.
+ Từ mỗi cổng Selector nối tới `Bit to Integer Converter`, `Uniform Decoder`, rồi `Analog Filter Design` như phần khôi phục một luồng. Cấu hình Bài 4 dùng thông thấp Butterworth bậc 5, biên 3,5 kHz cho hai nhánh.
+ Đưa nguồn và đầu ra sau lọc của luồng 1 vào Scope1, cặp tương ứng của luồng 2 vào Scope2. Đưa xung lấy mẫu, PCM riêng của luồng 1, PCM riêng của luồng 2 và PCM–TDM đến Scope3. Trên đường chung đặt thêm `Probe` nếu đề hỏi kiểm chứng tốc độ đường truyền.

```simulink
Vector Concatenate   2 inputs; Vector mode
Buffer               Output buffer size = 10; Buffer overlap = 0
Multiport Selector   Select = Rows; Indices to output = {1:5,6:10}
Bit to Integer Converter   Bits = 5; MSB first; Unsigned
Uniform Decoder      Peak = 1; Bits = 5; Output type = double
```

=== Câu 2. Tốc độ bit và bảng khung mẫu

Mỗi luồng có $n=5$ bit/mẫu, tốc độ $R_(b,1)=R_(b,2)=8000 times 5=40000$ bit/s và chu kỳ bit riêng 25 µs. Mỗi khung ghép chứa một từ của mỗi luồng.

$ T_"khung"=T_s=125 thin "µs", quad N_"bit/khung"=2 times 5=10. $
$ R_"TDM,2"=2 times 5 times 8000=80000 thin "bit/s". $
$ T_"bit tổng"=1/80000="12,5" thin "µs", quad T_"khe"=5 T_"bit tổng"="62,5" thin "µs". $

Đánh số từ 0 và xét mẫu kế tiếp tại $t=T_s$. Luồng 1 cho $sin(2 pi times 3000/8000)=sin(3 pi/4) approx "0,7071"$ V. Luồng 2 cho $sin(2 pi times 2000/8000)=1$ V. Với $Delta="0,0625"$ V, luồng 1 nằm giữa $-1+27 Delta="0,6875"$ V và $-1+28 Delta="0,75"$ V, tương ứng *11011*. Luồng 2 đạt đỉnh của miền, tương ứng mã 31 là *11111*. Khung tại mẫu đó là *11011 11111*. Đọc khung ổn định sau khi đủ dữ liệu trong `Buffer`.

#pcm-figure("tdm-2ch-scope.png", [Scope của hệ hai luồng 5 bit. Từ trên xuống là xung lấy mẫu, hai chuỗi PCM riêng và chuỗi ghép.])

Scope3 có cùng mức logic 0 và 1 trên các đường PCM. Đường ghép có thời gian bit bằng một nửa so với đường của mỗi luồng riêng. Dùng công thức hoặc đọc `Probe` tại đường chung để xác nhận 12,5 µs. Nếu các bit kề nhau trùng mức, tín hiệu giữ mức qua nhiều chu kỳ bit, do đó không suy tốc độ từ số cạnh thấy trên Scope.

=== Câu 3. So sánh nguồn và tín hiệu tách

$ 8000 > 2 times 3000 = 6000 thin "Hz", quad 8000 > 2 times 2000 = 4000 thin "Hz". $

Luồng 3 kHz trung bình có $8/3 approx "2,67"$ mẫu mỗi chu kỳ và luồng 2 kHz có đúng 4 mẫu mỗi chu kỳ. Bậc thang của luồng 3 kHz thưa hơn so với chu kỳ nguồn của chính nó. Sau tách, giải mã và lọc, ở hai Scope tương ứng thu lại dao động 3 kHz và 2 kHz. Độ trễ do gom khung và lọc, cộng với sai số lượng tử, làm hai đường trước và sau xử lý có thể lệch pha và chênh biên độ.

#pcm-figure("tdm-2ch-recovered.png", [Scope của luồng 2 trong hệ PCM–TDM 5 bit. Ô trên là nguồn 2 kHz đã lấy mẫu, ô dưới là tín hiệu khôi phục.])

Nếu đề yêu cầu kiểm tra xem tách đúng chưa, đối chiếu từ mã cùng luồng qua cùng một chỉ số khung sau khi tính đến trễ. Nếu cả hai Scope cho cùng tần số, kiểm tra thứ tự cổng ghép và bộ chọn chỉ số.

== Ghép ba luồng PCM và thay đổi số bit

=== Câu 4. Thêm luồng 1 kHz

+ Nhân bản nhánh mã hóa của một luồng, đặt nguồn thứ ba biên độ 1 V, `Frequency (rad/sec) = 2*pi*1000`. Giữ xung 8 kHz, độ rộng 50%, trễ 0, `Rate Transition = 1/8000`, mã PCM 5 bit không dấu. Với 1 kHz, $8000 > 2 times 1000$ và có 8 mẫu mỗi chu kỳ.
+ Tăng số ngõ vào `Vector Concatenate` lên 3 và nối theo thứ tự 3 kHz, 2 kHz, 1 kHz. Sau `Unbuffer`, dùng `Buffer` kích thước 15 và chồng lấp 0.
+ Đặt `Multiport Selector` lấy theo các hàng `{1:5,6:10,11:15}`. Mỗi cổng ra cấp vào một nhánh giải mã 5 bit. Dùng `Analog Filter Design` theo cấu hình của hai nhánh trước và thêm Scope so sánh nguồn thứ ba với đầu ra lọc.
+ Đưa cả ba chuỗi PCM riêng, chuỗi ghép và xung lấy mẫu lên Scope tổng. Sau phần khởi tạo, kiểm tra ba nhánh có ba tần số đúng đã đặt.

$ N_"bit/khung"=3 times 5=15, quad R_"TDM,3" = 3 times 5 times 8000=120000 thin "bit/s". $
$ T_"bit tổng"=1/120000 approx "8,333" thin "µs", quad T_"khe"=5/120000 approx "41,667" thin "µs". $

Chu kỳ khung vẫn là 125 µs. Tại $t=T_s$, luồng thứ ba có $sin(pi/4) approx "0,7071"$ V và từ mã *11011*. Khung của ba luồng tại mẫu này là *11011 11111 11011*. Đường bit tổng chạy 120 kbit/s, trong khi mỗi chuỗi riêng vẫn chạy 40 kbit/s.

#pcm-figure("tdm-3ch-model.png", [Ảnh cấu trúc ba luồng PCM–TDM đã thực hành với 8 bit. Dùng để đối chiếu thứ tự cổng và ba nhánh thu. Khi làm bài giảng 5 bit, đặt Buffer 15 phần tử và Selector theo ba nhóm ở trên.])

=== Khi đề yêu cầu 8 bit hoặc đổi tốc độ lấy mẫu

Với $M$ luồng dùng chung nhịp lấy mẫu $f_s$, mỗi mẫu $n$ bit và khung không kèm bit đồng bộ hoặc bảo vệ, ta có

$ N_"bit/khung"=M n, quad R_"TDM"=M n f_s, quad T_"khe"=1/(M f_s). $

Khi tăng lên 8 bit tại $f_s=8$ kHz, $L=256$, mỗi luồng 64 kbit/s. Hệ hai luồng có 16 bit/khung, tốc độ tổng 128 kbit/s và $T_b="7,8125"$ µs. Hệ ba luồng có 24 bit/khung, tốc độ tổng 192 kbit/s và $T_b approx "5,2083"$ µs. Cả hai cấu hình vẫn có chu kỳ khung 125 µs. Đổi chiều dài nhóm ở cả hai đầu của đường truyền.

#figure(
  pcm-table(
    (1.15fr, 1fr, 1fr, 1.7fr, 1.2fr),
    [*Luồng × bit*], [*Buffer*], [*Bit riêng*], [*Nhóm chỉ số ở Selector*], [*Tốc độ tổng*],
    [2 × 5], [10], [25 µs], [1–5, 6–10], [80 kbit/s],
    [3 × 5], [15], [25 µs], [1–5, 6–10, 11–15], [120 kbit/s],
    [2 × 8], [16], [15,625 µs], [1–8, 9–16], [128 kbit/s],
    [3 × 8], [24], [15,625 µs], [1–8, 9–16, 17–24], [192 kbit/s],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Độ dài khung, nhóm bit và tốc độ tại $f_s=8$ kHz. Cột “Bit riêng” ghi chu kỳ bit trước ghép.],
)

#pcm-figure("tdm-3ch-scope.png", [Scope thực hành hệ ba luồng 8 bit. Theo thứ tự từ trên xuống là xung lấy mẫu, PCM luồng 1, PCM luồng 2, chuỗi ghép và PCM luồng 3.])

Nếu đề thay tần số nguồn, kiểm tra $f_s>2 f_"max"$ với từng luồng trước khi chọn $R_b$. Chẳng hạn, nếu một nguồn đổi thành 5 kHz thì nhịp 8 kHz của Bài 4 sẽ không đạt điều kiện lấy mẫu. Chọn nhịp mới và cập nhật xung phát, `Rate Transition`, $T_b$ tính tay cùng biên bộ lọc. Nếu đề chỉ đổi số bit, giữ nhịp lấy mẫu và chỉnh `Uniform Encoder`, các bộ đổi bit, `Uniform Decoder`, chiều dài `Buffer` cùng nhóm chỉ số.

#pagebreak(weak: true)

== Đề thi mẫu 1. TDM cho 3 kHz và 6 kHz <sample-tdm-1>

*Họ tên sinh viên* Lương Hải Long.

Trong mẫu này, mỗi khe chở một mẫu giữ đỉnh phẳng. Hiểu yêu cầu “6 kHz chiếm 1/3 băng thông” là luồng 6 kHz chiếm 1 trong 3 khe cùng độ dài trên dây truyền. Luồng 3 kHz nhận hai khe để truyền hai mẫu khác nhau. Đề mẫu cho phép tự chọn tần số lấy mẫu, nên dưới đây trình bày một bộ thông số cụ thể và giữ nguyên thứ tự khe ở hai đầu. (_Đề thi mẫu tham khảo_, đề 1, tr. 1.)

=== Câu 1. Thiết kế bộ ghép và tách, 7 điểm

#doi-chieu-khoi("Sine Wave", "Pulse Generator", "Sample and Hold", "Switch", "Analog Filter Design", "Scope")

*Điền vào chỗ trống.* Chọn khung 48 kHz, ba khe cùng độ dài theo thứ tự 3 kHz – 6 kHz – 3 kHz. Lấy mẫu luồng 3 kHz ở 96 kHz và luồng 6 kHz ở 48 kHz. Mỗi nhánh lấy mẫu–giữ trước khi ghép bằng Switch. Phía thu lấy mẫu lại ở đúng khe rồi lọc thông thấp.

Tính các nhịp trước khi lắp mô hình. Gọi $T_F$ là chu kỳ khung và $T_K$ là độ dài một khe. Hai mẫu của luồng 1 và một mẫu của luồng 2 được truyền trong mỗi khung, do đó

$ f_F=48000 thin "Hz", quad f_(s,1)=2 f_F=96000 thin "Hz", quad f_(s,2)=f_F=48000 thin "Hz". $
$ T_F=1/48000 approx "20,83333" thin "µs", quad T_K=T_F/3 approx "6,94444" thin "µs". $
$ T_(s,1)=T_F/2 approx "10,41667" thin "µs", quad T_(s,2)=T_F approx "20,83333" thin "µs". $

Kiểm tra $96000>2 times 3000$ và $48000>2 times 6000$ Hz. Nhịp khe là 144.000 khe/s. Với mô hình ghép mẫu này đề không đặt số bit/mẫu. Nếu một đề khác yêu cầu ghép từ mã PCM cùng $n$ bit/mẫu, tốc độ bit tổng ứng với nhịp khe này là $144000 n$ bit/s.

#figure(
  stack(spacing: 6pt,
    pcm-chain([Nguồn 3 kHz], [Giữ mẫu $s_1$], [Switch dưới,\ điều khiển 0]),
    pcm-chain([Nguồn 6 kHz], [Giữ mẫu $s_2$], [Switch trên,\ điều khiển 1]),
    pcm-chain([Dây TDM], [Tách bằng hai\ khối giữ mẫu], [Hai bộ lọc\ thông thấp]),
  ),
  supplement: [Hình],
  caption: [Cách đấu nhánh phát, đường ghép và nhánh tách của Đề mẫu 1.],
)

+ Mở mô hình trống, đặt hai `Sine Wave` kiểu `Time based`. Chọn biên độ 1 V, độ lệch một chiều và pha đều bằng 0. Nhập lần lượt `2*pi*3000` và `2*pi*6000` vào `Frequency (rad/sec)`. Cả hai nguồn có `Sample time = 1/1152000` để các khối nhận dữ liệu trên cùng lưới thời gian.
+ Lắp hai `Sample and Hold` sau nguồn, `Trigger type = Rising edge`, `Initial condition = 0` và bỏ chọn `Latch (buffer) input`. Xung phát $P_(T 1)$ và $P_(T 2)$ cấp vào cổng kích. Xem bộ thông số xung ở câu 2.
+ Kéo `Switch`. Nối $s_2$ vào cổng dữ liệu trên, $s_1$ vào cổng dưới và xung $P_M$ vào cổng điều khiển giữa. Đặt điều kiện `u2 >= Threshold`, với `Threshold = 0.5`. Điện áp ghép lấy từ mẫu 6 kHz khi $P_M=1$, còn lại lấy từ mẫu 3 kHz.
+ Tách bằng hai `Sample and Hold` sau đường ghép. Dùng xung $P_(R 1)$ và $P_(R 2)$ để đọc từng luồng ở bên trong khe, tránh đọc đúng lúc Switch đổi cổng. Nối mỗi ngõ giữ mẫu thu tới một `Analog Filter Design` như câu 4.
+ Trong `Model Settings` chọn `Fixed-step`, solver `ode4`, bước `1/1152000` s và thời gian dừng `0.004` s. Vì có lọc tương tự, chọn solver có khả năng giải trạng thái liên tục. Hiển thị $s_1$, $s_2$, $P_M$ và tín hiệu ghép trên Scope tổng. Dùng hai Scope nữa để so từng nguồn với đầu ra lọc tương ứng. Nhấn `Run` và phóng to khoảng 0–63 µs để đọc các khe.

Trong mỗi khung, nhánh 3 kHz lấy hai mẫu cách nhau $T_F/2$. Mẫu thứ hai xuất hiện khi dây tổng đang truyền luồng 6 kHz. Vì thế mỗi khe dành cho luồng 3 kHz chứa đúng một mức mẫu bất biến. Bộ tách đọc luồng 1 tại $T_F/4 + m T_F/2$ và luồng 2 tại $T_F/2 + m T_F$, với $m=0,1,2,dots$. Lịch này tái tạo chu kỳ giữ mẫu đều ở hai ngõ thu.

#pcm-figure("tdm-sample-model.png", [Sơ đồ Đề mẫu 1 xuất từ MATLAB Simulink R2025b. Năm xung điều khiển đi vào hai cặp giữ mẫu và cổng giữa của Switch.])

=== Câu 2. Thông số xung ghép kênh, 1 điểm

*Điền vào chỗ trống.* Xung chọn $P_M$ có mức thấp 0, mức cao 1, chu kỳ $1/48000$ s, độ rộng $100/3$% và pha trễ $1/144000$ s. Mức cao chiếm khe giữa dài 6,94444 µs dành cho luồng 6 kHz. Hai khe còn lại thuộc luồng 3 kHz. Với `Pulse Generator` dạng `Sample based`, đặt chu kỳ 24 mẫu, độ rộng 8 mẫu và trễ 8 mẫu. Thời gian mỗi mẫu là $1/1152000$ s.

Các khối xung của mô hình đều dùng `Sample based`, biên độ bằng 1 và `Sample time = 1/1152000`. Bảng dưới đây ghi các tham số theo *số bước mô phỏng*. Ô độ rộng dạng `Sample based` nhận số bước, nên nhập 8 ở $P_M$. Khi dùng dạng `Time based`, các ô chu kỳ và trễ dùng giây, còn ô độ rộng dùng phần trăm của chu kỳ.

#figure(
  pcm-table(
    (1.15fr, 2.05fr, 0.95fr, 1fr, 0.95fr),
    [*Xung*], [*Cổng nối*], [*Period*], [*Pulse Width*], [*Phase delay*],
    [$P_(T 1)$], [Giữ mẫu phát 3 kHz], [12], [6], [0],
    [$P_(T 2)$], [Giữ mẫu phát 6 kHz], [24], [12], [0],
    [$P_M$], [Cổng giữa của Switch], [24], [8], [8],
    [$P_(R 1)$], [Giữ mẫu thu 3 kHz], [12], [2], [6],
    [$P_(R 2)$], [Giữ mẫu thu 6 kHz], [24], [2], [12],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Các thông số xung tính theo số bước của Đề mẫu 1. Chu kỳ, độ rộng và pha trễ đều theo đơn vị mẫu trong chế độ này.],
)

Đọc bảng theo lưới 24 bước/khung. Luồng 1 chiếm các bước 0–7 và 16–23, luồng 2 chiếm các bước 8–15. Trong mỗi khung, bộ tách luồng 1 lấy tại bước 6 và 18, bộ tách luồng 2 lấy tại bước 12. Với nguồn 3 kHz lấy mẫu tại bước 0 và 12, độ trễ truyền mẫu đến thời điểm thu là 6 bước ở cả hai lần. Với nguồn 6 kHz lấy mẫu tại bước 0, độ trễ là 12 bước. Dùng $(1-P_M)$ làm xung chọn cho luồng 1 nếu vẽ sơ đồ có hai xung điều khiển riêng.

=== Câu 3. Dạng sóng sau lấy mẫu và sau ghép, 1 điểm

*Điền vào chỗ trống.* Hai tín hiệu đã lấy mẫu có dạng bậc thang đỉnh phẳng. Bậc 3 kHz kéo dài 10,41667 µs và bậc 6 kHz kéo dài 20,83333 µs. Tín hiệu ghép mang ba mức mẫu theo thứ tự 3 kHz – 6 kHz – 3 kHz, mỗi khe dài 6,94444 µs. Mức từng khe bằng điện áp của luồng được chọn tại khe đó.

Nhịp đã chọn cho 32 mẫu mỗi chu kỳ ở luồng 1 và 8 mẫu mỗi chu kỳ ở luồng 2. Với biên độ 1 V và pha 0 như trên, tại các thời điểm lấy mẫu luồng 1 cho $x_1[m]=sin(m pi/16)$ V, còn luồng 2 cho $x_2[m]=sin(m pi/4)$ V. Có thể tính ba khung đầu để đặt đúng độ cao bậc trước khi vẽ.

#figure(
  pcm-table(
    (1.1fr, 1.55fr, 1.55fr, 1.55fr),
    [*Khung từ $m=0$*], [*Khe 1, luồng 1 (V)*], [*Khe 2, luồng 2 (V)*],
    [*Khe 3, luồng 1 (V)*],
    [0], [0], [0], [0,1951],
    [1], [0,3827], [0,7071], [0,5556],
    [2], [0,7071], [1], [0,8315],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Điện áp trên đường ghép trong ba khung đầu với các nguồn sin biên độ 1 V, pha đầu bằng 0.],
)

#pcm-figure("tdm-sample-scope.png", [Dạng sóng từ mô phỏng MATLAB Simulink R2025b của Đề mẫu 1. Từ trên xuống lần lượt là hai mẫu giữ, xung chọn luồng 6 kHz và điện áp đường ghép. Các vạch dọc đánh dấu ranh giới khe.])

Khi vẽ trên giấy, đặt trục ngang theo µs, đánh dấu $0$, $T_K$, $2T_K$, $T_F$ và các mốc của khung kế. Ghi tên tín hiệu ở từng dòng và đánh dấu đơn vị V cho các đường điện áp. Ở dòng xung chọn, ghi hai mức logic 0 và 1, rồi tô đúng khe giữa mỗi khung. Các khe kề nhau có thể cùng điện áp nên đường ghép có thể phẳng qua biên khe.

=== Câu 4. Hai bộ lọc khôi phục, 1 điểm

*Điền vào chỗ trống.* Dùng hai bộ lọc thông thấp tương tự Butterworth bậc 5. Nhánh 3 kHz đặt tần số biên 4,5 kHz, nhập `2*pi*4500` rad/s. Nhánh 6 kHz đặt tần số biên 9 kHz, nhập `2*pi*9000` rad/s.

Đầu vào mỗi lọc là tín hiệu đã tách khe và giữ mẫu. Với một sóng sin ở $f_i$ lấy mẫu tại $f_(s,i)$, thành phần ảnh gần nhất ở phía tần số dương nằm tại $f_(s,i)-f_i$. Đặt tần số biên giữa tần số muốn giữ và ảnh gần nhất.

$ 3 < "4,5" < 96-3=93 thin "kHz", quad 6 < 9 < 48-6=42 thin "kHz". $

Chọn `Design method = Butterworth`, `Filter type = Lowpass`, `Filter order = 5` trong hai khối `Analog Filter Design`. Các trường tần số theo rad/s lần lượt là $9000 pi approx 28274$ rad/s và $18000 pi approx 56549$ rad/s. Sau khi lọc, kiểm tra tần số 3 kHz và 6 kHz bằng chu kỳ tương ứng xấp xỉ 333,33 µs và 166,67 µs. Dạng sóng ổn định có độ trễ pha và biên độ có thể giảm nhẹ do giữ mẫu và đáp ứng bộ lọc. Với nguồn 1 V, mô phỏng cho biên độ thành phần cơ bản xấp xỉ 0,990 V và 0,966 V.

#pcm-figure("tdm-sample-recovery.png", [Điện áp nguồn và điện áp sau hai bộ lọc trong mô phỏng Đề mẫu 1. Luồng 3 kHz ở trên, luồng 6 kHz ở dưới.])

Nếu đề yêu cầu ghép PCM cho cùng tỷ lệ hai khe trên một khe, giữ số bit bằng nhau giữa các từ mã. Ghép hai từ mã khác nhau của nhánh nhanh và một từ mã của nhánh chậm theo lịch đã công bố. Phía thu gom $3n$ bit, tách nhóm và khôi phục hai từ mã của nhánh nhanh theo thứ tự thời gian trước khi giải mã. Tính số nhóm theo từ mã trước khi đặt `Buffer` và `Multiport Selector`.

== Bấm Casio fx-580VN X và tự đối chiếu PCM–TDM

=== Tính số bit, nhịp bit và thời gian theo đơn vị đề

+ Bấm `MENU`, chọn *Tính toán*. Để tính số bit của 32 mức, nhập `log(32) ÷ log(2)` rồi bấm `=`. Màn hình hiện 5. Thay 32 bằng 256, máy hiện 8.
+ Tính mức lượng tử với miền −1 V đến 1 V và 32 mức. Bấm `(1 + 1) ÷ 32 =`. Nếu máy hiện phân số, bấm *S$⇔$D* để đọc 0,0625 V. Khi cần tính mã của 0,3 V với 256 mức, nhập `(0.3 + 1) ÷ (2 ÷ 256) =`. Đọc 166,4 và kiểm tra vị trí giữa biên 166 và 167. Mã nguyên không dấu là 166.
+ Tính thời gian bit của hệ hai luồng 5 bit, mỗi nhánh lấy mẫu 8 kHz. Bấm `2 × 8000 × 5 =` được 80000 bit/s. Nhập `10^6 ÷ 80000 =` và nếu cần bấm *S$⇔$D*, được 12,5 µs/bit. Với ba luồng, thay 2 ở phép nhân bằng 3.
+ Tính thời gian khung Đề mẫu 1 bằng `10^6 ÷ 48000 =`, được khoảng 20,83333 µs. Tính thời gian khe bằng `10^6 ÷ (3 × 48000) =`, được 6,94444 µs. Khi nhập Simulink, giữ biểu thức phân số theo giây hoặc các bội số nguyên của bước mô phỏng, tránh nhập số µs đã làm tròn vào một ô tính bằng s.

=== Đổi sang bit có đủ chữ số

+ Bấm `MENU`, chọn *Hệ cơ số N*. Bấm phím có nhãn `DEC` để hiện `[Dec]`. Nhập `76` rồi bấm `=`.
+ Bấm phím có nhãn `BIN` để hiện `[Bin]`. Đọc phần cuối *1001100*, thêm số 0 ở đầu để đủ 8 bit, được *01001100*. Với 166, thực hiện tương tự và ghi *10100110*.
+ Với mã có dấu −52 biểu diễn trong 8 bit, tính $2^8-52=204$ ở chế độ Tính toán. Vào lại *Hệ cơ số N*, nhập 204 ở `[Dec]`, bấm `=`, rồi bấm `BIN`. Chép đúng 8 bit *11001100*. Phép tính $2^8+q$ áp dụng cho mã $q$ âm trong miền có dấu 8 bit.

=== Dùng RAD để dựng bảng mẫu sin của Đề mẫu 1

+ Từ chế độ Tính toán, bấm `SHIFT` rồi `MENU` để mở cài đặt. Chọn *Đơn vị góc* và chọn *Radian*. Kiểm tra chỉ báo radian trên màn hình.
+ Để tính mẫu thứ hai của luồng 3 kHz, nhập `sin(π ÷ 16) =`. Bấm *S$⇔$D* nếu máy chưa hiện số thập phân. Kết quả xấp xỉ 0,1951 V. Để tính mẫu kế tiếp của luồng 6 kHz, dùng `sin(π ÷ 4) =`, được xấp xỉ 0,7071 V.
+ Để tính số cần nhập cho tần số biên của nhánh 6 kHz, nhập `2 × π × 9000 =`. Khi cần chuyển dạng có π sang số thập phân, bấm *S$⇔$D*. Kết quả xấp xỉ 56.548,67 rad/s. Trong Simulink có thể nhập trực tiếp `2*pi*9000`.

Kiểm tra tên chế độ và các phím phụ trên đúng mẫu fx-580VN X. Các chế độ và phím nêu trên dùng theo hướng dẫn tiếng Việt của Casio. #link("https://support.casio.com/global/vi/fx/manual/fx-580VNX/")[Hướng dẫn sử dụng fx-580VN X]
