#import "phieu-loi-giai.typ": nhac-de
#import "config.typ": tab, tbl

#let l16-wave() = {
  let x-origin = 50pt
  let base = 116pt
  let step-x = 86pt
  let scale-y = 104pt
  let samples = (0.0, 0.4, 0.692820323, 0.8)
  let times = ([0], [20,833], [41,667], [62,500], [83,333])
  let levels = ([0], [0,400], [0,693], [0,800])
  block(width: 100%, height: 147pt)[
    #set text(size: 10pt)
    #set par(first-line-indent: 0pt, justify: false)
    #place(top + left, dx: x-origin, dy: 8pt, line(angle: 90deg, length: base - 8pt, stroke: 0.75pt))
    #place(top + left, dx: x-origin, dy: base, line(length: 368pt, stroke: 0.75pt))
    #place(top + left, dx: 6pt, dy: 2pt)[$x$ (V)]
    #place(top + left, dx: 422pt, dy: base - 5pt)[$t$ (µs)]
    #for (k, value) in samples.enumerate() {
      let y = base - scale-y * value
      place(top + left, dx: x-origin, dy: y,
        line(length: 4 * step-x, stroke: (paint: luma(68%), thickness: 0.5pt, dash: "dotted")))
      place(top + left, dx: 12pt, dy: y - 5pt, align(right, box(width: 34pt, levels.at(k))))
      place(top + left, dx: x-origin + k * step-x, dy: y, line(length: step-x, stroke: 1.15pt))
      if k > 0 {
        place(top + left, dx: x-origin + k * step-x, dy: y,
          line(angle: 90deg, length: scale-y * (value - samples.at(k - 1)), stroke: 1.15pt))
      }
    }
    #for (k, tick) in times.enumerate() {
      let x = x-origin + k * step-x
      place(top + left, dx: x, dy: base, line(angle: 90deg, length: 4pt, stroke: 0.55pt))
      place(top + left, dx: x - 24pt, dy: base + 8pt, box(width: 48pt, align(center, tick)))
    }
  ]
}

#pagebreak(weak: true)
== L15. PCM hằng số có dấu và không dấu <giai-l15>
#nhac-de("15")

=== Câu 1. Mô hình phát, thu và các điểm đo

+ Nối `Constant` → `Sample and Hold` → `Rate Transition` → `Uniform Encoder` → `Integer to Bit Converter` → `Unbuffer`. Đặt nguồn `Constant` có `Sample time = 1/60000` và nhập lần lượt `-0.83` rồi `1.21`. Bảng cấu hình dùng dấu thập phân chấm theo cách nhập trong MATLAB Simulink.
+ Đặt `Pulse Generator` loại `Sample based`, `Amplitude = 1`, `Period = 6`, `Pulse width = 3`, `Phase delay = 0`, `Sample time = 1/60000`. Xung có chu kỳ $6/60000=100$ µs, độ rộng 50%. Nối xung vào cổng kích của `Sample and Hold`, chọn `Rising edge` và điều kiện đầu 0. Ở `Rate Transition` đặt chu kỳ đầu ra `1/10000`.
+ Bộ phát đặt `Uniform Encoder` với `Peak = 2`, `Bits = 6`. Bộ `Integer to Bit Converter` dùng 6 bit và `MSB first`. Lần đầu chọn `Unsigned integer` ở encoder và `Unsigned` ở bộ chuyển bit. Lần hai đổi đồng thời thành `Signed integer` và `Signed` rồi chạy lại.
+ Phía thu nối `Buffer` 6 phần tử, chồng lấp 0 → `Bit to Integer Converter` 6 bit, MSB trước → `Uniform Decoder` Peak 2, 6 bit, `Saturate`, ngõ ra `double`. Đặt bộ gom bit trả `uint8` ở lượt không dấu và `int8` ở lượt có dấu. `Uniform Decoder` đọc dấu từ kiểu số nguyên đầu vào.
+ Chọn `Fixed-step`, solver rời rạc, bước `1/60000` s, dừng `0.002` s. Nối `Scope` theo thứ tự nguồn, xung, mẫu giữ, mã ở `Uniform Encoder`, bit nối tiếp, mã sau gom bit và điện áp qua `Uniform Decoder`. Sau quá độ, đọc sáu bit liền nhau theo nhịp bit và kiểm tra điện áp tại ngõ giải mã.

=== Câu 2. Chu kỳ, độ rộng khoảng và tốc độ bit

$ n=log_2 64=6, quad Delta=(2-(-2))/64="0,0625" thin "V". $
$ T_s=1/10000=100 thin "µs", quad R_b=6 times 10000=60000 thin "bit/s". $
$ T_b=T_s/6=1/60000 approx "16,6667" thin "µs". $

=== Câu 3. Giá trị chuẩn hóa, mã nguyên và từ mã

Theo Bài 4, mã chuẩn hóa không dấu bằng $D_"out"=(V_"in"+2) times 63/4$. Nửa miền âm của chế độ có dấu cho $(V_"in"+2) times 31/2$ và nửa miền dương cho $V_"in" times 31/2$. Để tìm mã nguyên đo trên Scope, đánh số các khoảng lượng tử rộng $Delta$. Khoảng không dấu bắt đầu tại $-2+q Delta$. Khoảng có dấu bắt đầu tại $q Delta$. Hai trị số đầu vào đều ở bên trong khoảng lượng tử.

#tbl(
  tab(
    (1fr, 1.05fr, 1.22fr, 1.78fr, 0.9fr, 1.05fr),
    [Kiểu], [Vào (V)], [Chuẩn hóa], [Khoảng chứa mẫu (V)], [$q$], [Từ mã],
    [Không dấu], [−0,83], [18,4275], [−0,875 đến −0,8125], [18], [010010],
    [Không dấu], [1,21], [50,5575], [1,1875 đến 1,25], [51], [110011],
    [Có dấu], [−0,83], [18,135], [−0,875 đến −0,8125], [−14], [110010],
    [Có dấu], [1,21], [18,755], [1,1875 đến 1,25], [19], [010011],
  ),
  [Các chỉ số lượng tử và từ mã 6 bit của L15.],
)

Chẳng hạn, với $-"0,83"$ V, phép chia $(V_"in"+2)/Delta$ cho 18,72 nên mẫu nằm trong khoảng không dấu số 18. Khi đặt về có dấu, $V_"in"/Delta=-"13,28"$ nên nằm ở khoảng có biên dưới ứng với chỉ số −14. Chọn biên theo thứ tự các khoảng trên trục điện áp. Hai thang mã có cùng các biên và khác cách đánh số khoảng.

=== Câu 4. Giải mã về điện áp và đọc từ bù hai

Trong mô hình này, `Uniform Decoder` trả mức đầu khoảng. Với kiểu không dấu, các điện áp khôi phục là $-2+18 Delta=-"0,875"$ V và $-2+51 Delta="1,1875"$ V. Với kiểu có dấu, chúng là $-14 Delta=-"0,875"$ V và $19 Delta="1,1875"$ V. Bài 4 trình bày thêm giá trị đại diện ở giữa khoảng trong phần nguyên lý lượng tử. Khi câu hỏi nêu tên `Uniform Decoder`, dùng quy ước ánh xạ cụ thể của khối. #link("https://www.mathworks.com/help/dsp/ref/uniformdecoder.html")[Uniform Decoder]

Từ *110010* có MSB bằng 1. Đọc cả sáu bit theo trọng số không dấu được $32+16+2=50$. Ở chế độ bù hai 6 bit, $50-2^6=-14$. Ngõ vào tương ứng của decoder phải giữ kiểu nguyên có dấu.

*Casio fx-580VN X.* Ở *Tính toán*, nhập `(2 + 2) ÷ 64 =` để thu 0,0625 V. Nhập `(2 - 0.83) ÷ (4 ÷ 64) =` để thấy vị trí 18,72. Nhập `2^6 - 14 =` được 50. Mở *Hệ cơ số N*, chọn `DEC`, nhập `50 =`, bấm `BIN` rồi chép *110010* đủ đúng 6 vị trí.

#pagebreak(weak: true)
== L16. PCM tín hiệu sin và đo thời gian bit <giai-l16>
#nhac-de("16")

Dùng @lap-pcm. Rẽ hai `Probe` ở hai đầu Unbuffer để phân biệt chu kỳ mẫu với chu kỳ bit. Giữ thời gian lấy mẫu của mô hình như đề.

=== Câu 1. Lắp hệ phát và khôi phục

+ Đặt `Sine Wave` kiểu theo thời gian, biên độ `0.8`, thiên áp 0, tần số `2*pi*4000` rad/s, pha 0, `Sample time = 1/384000`. Nối tới `Sample and Hold` kích sườn lên và điều kiện đầu 0.
+ Xung lấy mẫu dùng `Pulse Generator` loại `Sample based`, biên độ 1, chu kỳ 8 bước, độ rộng 4 bước, trễ 0, thời gian mỗi bước `1/384000` s. `Rate Transition` có chu kỳ đầu ra `1/48000` s.
+ Nối `Uniform Encoder` Peak 1 và 4 bit không dấu, `Integer to Bit Converter` 4 bit không dấu, MSB trước, rồi `Unbuffer`. Phía thu dùng `Buffer` 4 phần tử, chồng lấp 0. Đổi 4 bit về số nguyên không dấu `uint8`, MSB trước, rồi đưa qua `Uniform Decoder` Peak 1, 4 bit, `Saturate`.
+ Đặt `Analog Filter Design` kiểu Butterworth, Lowpass, bậc 5, tần số biên `2*pi*5000` rad/s. Biên 5 kHz giữ dao động 4 kHz và nằm dưới ảnh phổ đầu tiên $48-4=44$ kHz.
+ Chọn solver `ode4`, bước cố định `1/384000` s và chạy `0.003` s. Scope phát xem sin, xung lấy mẫu, giữ mẫu, mã nguyên và bit. Scope thu xem mã giải được, ngõ decoder và nguồn chồng với ngõ lọc. Phóng rộng trục thời gian ở Scope phát để đếm từ bit, dùng đoạn ổn định ở Scope thu để đo chu kỳ.

=== Câu 2. Đại lượng định thời và Probe

$ T_s=1/48000 approx "20,83333" thin "µs", quad f_s/f_m=48000/4000=12. $
$ n=log_2 16=4, quad Delta=2/16="0,125" thin "V". $
$ R_b=4 times 48000=192000 thin "bit/s", quad T_b=1/192000 approx "5,20833" thin "µs". $

Trước `Unbuffer`, Probe đọc khoảng 20,83333 µs vì cả vector 4 bit đi cùng nhau một lần mỗi mẫu. Sau `Unbuffer` Probe đọc khoảng 5,20833 µs vì bốn bit ra lần lượt trong cùng khoảng thời gian đó. Cho Probe hiện `sample time` và ghi rõ dây đang đo.

=== Câu 3. Bốn mẫu đầu, mã và đồ thị

Với $t_m=m/f_s$, tính $x[m]="0,8" sin(2 pi times 4000 m/48000)="0,8" sin(m pi/6)$ V. Mã nguyên $q$ được chọn theo khoảng giữa hai mức $-1+q Delta$ và $-1+(q+1)Delta$.

#tbl(
  tab(
    (0.8fr, 1.2fr, 1.12fr, 1.1fr, 1fr, 1.35fr),
    [$m$], [$t_m$ (µs)], [$x[m]$ (V)], [Mã $q$], [Từ mã], [Sau decoder (V)],
    [0], [0], [0], [8], [1000], [0],
    [1], [20,833], [0,4000], [11], [1011], [0,375],
    [2], [41,667], [0,6928], [13], [1101], [0,625],
    [3], [62,500], [0,8000], [14], [1110], [0,750],
  ),
  [Giá trị lý thuyết của bốn mẫu đầu L16. Đọc các khung trên Scope sau khi tính đến trễ khởi tạo.],
)

Ví dụ ở $m=2$, điện áp xấp xỉ 0,69282 V nằm trong $["0,625";"0,750")$ V. Hai biên ứng với $-1+13 Delta$ và $-1+14 Delta$. Bộ mã xuất 13, từ bit *1101*. Đồ thị giữ mẫu lấy mức của cột $x[m]$ và giữ qua một khoảng $T_s$. Nếu đề hỏi đồ thị sau decoder, dùng cột điện áp sau decoder.

#figure(l16-wave(),
  caption: [Dạng giữ mẫu của bốn mẫu đầu. Mỗi đoạn ngang có độ dài một chu kỳ lấy mẫu.],
  supplement: [Hình],
)

=== Câu 4. Dạng sóng khôi phục

Tín hiệu sau decoder là điện áp bậc thang. Sau bộ lọc, đường ra trở lại gần hình sin với chu kỳ 250 µs, tức 4 kHz. Biên độ xấp xỉ biên độ nguồn và có thể giảm do lượng tử, giữ mẫu và lọc. Pha thay đổi do gom từ mã, giữ mẫu và đáp ứng lọc. Đối chiếu hai đường sau khi hết quá độ.

*Casio fx-580VN X.* Chọn *Tính toán*, dùng `SHIFT` + `MENU` để đặt *Radian*. Bấm `0.8 × sin(2 × π ÷ 6) =`, đọc khoảng 0,69282 V. Sau đó nhập `(1 + Ans) ÷ (2 ÷ 16) =` được khoảng 13,5426 rồi chọn khoảng số 13. Để tính số trên Probe của đường bit theo µs, nhập `10^6 ÷ (48000 × 4) =`, đọc 5,20833 µs.

#pagebreak(weak: true)
== L17. PCM–TDM hai luồng có số bit khác nhau <giai-l17>
#nhac-de("17")

Dùng sơ đồ hai luồng ở @lap-pcm-tdm. Giữ cổng 1 là luồng 4 bit và cổng 2 là luồng 7 bit. Đặt `Buffer = 11` và chỉ số nhận `{1:4,5:11}`.

=== Câu 1. Cấu hình ghép, tách và lọc

+ Đặt hai `Sine Wave` biên độ 1, thiên áp 0, pha 0, tần số tương ứng `2*pi*2000` và `2*pi*4000` rad/s, `Sample time = 1/264000` cho cả hai.
+ Dùng một xung `Pulse Generator` chung loại `Sample based`, biên độ 1, chu kỳ 22 bước, rộng 11 bước, trễ 0, mỗi bước `1/264000` s. Hai `Sample and Hold` cùng lấy mẫu sườn lên, sau đó qua hai `Rate Transition` có chu kỳ `1/12000`.
+ Bộ lượng tử và bộ đổi sang bit của luồng 1 đặt 4 bit, nhánh 2 đặt 7 bit. Cả hai dùng `Peak = 1`, kiểu không dấu và thứ tự MSB trước. Cho cổng 1 của `Vector Concatenate` nhận 4 bit luồng 1, cổng 2 nhận 7 bit luồng 2. Chọn ghép vector để đầu ra 11 phần tử. `Unbuffer` đưa lần lượt từng bit ra dây tổng.
+ Tại thu đặt `Buffer` 11 phần tử, chồng lấp 0. `Multiport Selector` chọn hàng `{1:4,5:11}`. Dùng cặp bộ đổi bit–số nguyên và `Uniform Decoder` 4 bit ở nhánh 1, 7 bit ở nhánh 2. Cả hai bộ đổi về số nguyên không dấu `uint8`, cùng thứ tự MSB trước, và decoder đặt `Peak = 1`.
+ Lọc thông thấp Butterworth bậc 5. Có thể chọn biên 2,8 kHz cho nguồn 2 kHz và 5 kHz cho nguồn 4 kHz. Nhập `2*pi*2800` và `2*pi*5000` rad/s. Các biên nằm trước ảnh phổ gần nhất ở 10 và 8 kHz.
+ Dùng `Fixed-step`, `ode4`, bước `1/264000` s, thời gian dừng `0.004` s. Scope ghép có bốn tín hiệu gồm xung lấy mẫu, mã nguyên nhánh 1, mã nguyên nhánh 2 và chuỗi bit tổng. Hai Scope thu có mỗi Scope hai tín hiệu là nguồn và ngõ ra lọc của luồng đó. Khi kiểm tra tách khung, đối chiếu thêm mã nguyên giống nhau ở hai đầu của từng luồng sau khi tính đến trễ gom bit.

=== Câu 2. Tốc độ và định thời từng khe

$ n_1=log_2 16=4, quad n_2=log_2 128=7, quad T_F=1/12000 approx "83,33333" thin "µs". $
$ R_1=4 times 12000=48000 thin "bit/s", quad R_2=7 times 12000=84000 thin "bit/s". $
$ R_"TDM"=(4+7) times 12000=132000 thin "bit/s", quad T_b=1/132000 approx "7,57576" thin "µs". $
$ T_(K,1)=4 T_b approx "30,30303" thin "µs", quad T_(K,2)=7 T_b approx "53,03030" thin "µs". $

=== Câu 3. Mã hóa một khung cụ thể

Ở $t=1/12000$ s, $x_1=sin(pi/3) approx "0,8660254"$ V và $x_2=sin(2 pi/3) approx "0,8660254"$ V. Luồng 1 có $Delta_1=2/16="0,125"$ V. Phép tính $(1+"0,8660254")/Delta_1 approx "14,9282"$ đặt mẫu trong khoảng số 14. Từ mã là *1110*. Luồng 2 có $Delta_2=2/128="0,015625"$ V. Phép tính $(1+"0,8660254")/Delta_2 approx "119,4256"$ đặt mẫu trong khoảng số 119. Tách theo trọng số $119=64+32+16+4+2+1$, được *1110111*.

#tbl(
  tab(
    (1.2fr, 1.25fr, 1.2fr, 1.8fr),
    [Khe], [Các vị trí bit], [Từ mã], [Khoảng thời gian (µs)],
    [Luồng 1], [1–4], [1110], [0 đến 30,30303],
    [Luồng 2], [5–11], [1110111], [30,30303 đến 83,33333],
  ),
  [Khung nối tiếp *1110 1110111* tính theo thời gian cục bộ của khung.],
)

=== Câu 4. Điều kiện tách đúng

Bộ ghép truyền mỗi luồng một *từ* trong một khung. Từ thứ hai dài hơn ba bit nên thời gian khe bằng bảy chu kỳ bit, còn khe đầu bằng bốn chu kỳ bit. `Buffer` gom đúng khung 11 bit. `Multiport Selector` tách theo vị trí 1–4 của từ đầu và vị trí 5–11 của từ thứ hai, rồi trả từng vector về bộ đổi bit có đúng chiều dài.

*Casio fx-580VN X.* Bấm `(4 + 7) × 12000 =` được 132000 bit/s. Dùng `4 × 10^6 ÷ 132000 =` để được 30,30303 µs, thay 4 bằng 7 để được 53,03030 µs. Chọn *Hệ cơ số N*, nhập 119 ở `DEC`, bấm `=` rồi `BIN` để có *1110111*.

#pagebreak(weak: true)
== L18. PCM–TDM ba luồng và lệch biên khung <giai-l18>
#nhac-de("18")

Dùng sơ đồ ba luồng ở @lap-pcm-tdm. Đổi thứ tự hai đầu theo 3–1–2 và đối chiếu một từ thử trên mỗi cổng trước khi đưa sang lọc.

=== Câu 1. Cấu hình thứ tự cổng 3–1–2

+ Đặt tần số của ba `Sine Wave` bằng `2*pi*4500`, `2*pi*2500`, `2*pi*1500` rad/s theo số hiệu nguồn. Cả ba dùng biên độ 1, thiên áp 0, pha 0 và thời gian mẫu `1/576000` s.
+ Lắp `Sample and Hold` lấy mẫu theo sườn lên và `Rate Transition` cùng chu kỳ `1/12000` cho mỗi nguồn. Xung chung `Sample based` có biên độ 1, chu kỳ 48, độ rộng 24, pha trễ 0, `Sample time = 1/576000`. Ba bộ encoder dùng Peak 1, 8 bit không dấu. Mỗi block đổi số nguyên sang bit có 8 bit, MSB trước.
+ Đưa các vector từ nguồn 3, nguồn 1, nguồn 2 vào lần lượt các cổng 1, 2 và 3 của `Vector Concatenate`. Sau ghép, nối qua `Unbuffer`. Tại thu `Buffer` có độ dài 24, chồng lấp 0. `Multiport Selector` đặt `{1:8,9:16,17:24}`. Đặt nhãn ba cổng ra lần lượt 3, 1 và 2 trước khi nối bộ giải mã tương ứng.
+ Ba bộ `Bit to Integer Converter` dùng 8 bit không dấu `uint8`, MSB trước. Ba bộ `Uniform Decoder` dùng Peak 1, 8 bit. Lọc thông thấp Butterworth bậc 5, chọn biên 5,5 kHz cho luồng 1, 3,5 kHz cho luồng 2 và 2 kHz cho luồng 3. Nhập tương ứng `2*pi*5500`, `2*pi*3500`, `2*pi*2000` rad/s.
+ Chọn `Fixed-step`, solver `ode4`, bước `1/576000` s và thời gian dừng `0.006` s. Scope tổng quan sát xung, chuỗi bit tổng và ba mã nguyên trước ghép. Scope của từng luồng so nguồn với ngõ ra lọc. Khi kiểm vị trí khung, quan sát thêm vector sau Buffer và ba từ bit ở Selector. Nhận dạng đúng ba tần số đầu ra 4,5 kHz, 2,5 kHz và 1,5 kHz theo nhãn luồng.

=== Câu 2. Tốc độ và các mốc khe

$ R_("riêng")=8 times 12000=96000 thin "bit/s", quad R_"TDM"=3 times 96000=288000 thin "bit/s". $
$ T_b=1/288000 approx "3,47222" thin "µs", quad T_F=24 T_b approx "83,33333" thin "µs". $

Mỗi khe gồm 8 bit, dài khoảng 27,77778 µs. Tính từ đầu khung, khe của luồng 3 bắt đầu tại 0, khe luồng 1 tại $8 T_b approx "27,77778"$ µs, khe luồng 2 tại $16 T_b approx "55,55556"$ µs. Khung mới bắt đầu tại $24 T_b$.

=== Câu 3. So khung đúng với khung gom muộn một bit

Thứ tự truyền đúng là *10101010 11001011 00110100*. Khi Buffer mở muộn một chu kỳ bit, bit thứ nhất của luồng 3 trong khung hiện tại bị bỏ khỏi nhóm. Bit đầu của khung sau đi vào cuối nhóm 24 bit đang xét.

#tbl(
  tab(
    (1.05fr, 1.25fr, 1.4fr, 2.25fr),
    [Khe, nhãn luồng], [Từ đúng], [Gom muộn một bit], [Nguồn tạo nhóm bị lệch],
    [1, luồng 3], [10101010], [01010101], [Bảy bit còn lại của luồng 3 và bit đầu luồng 1],
    [2, luồng 1], [11001011], [10010110], [Bảy bit còn lại của luồng 1 và bit đầu luồng 2],
    [3, luồng 2], [00110100], [01101000], [Bảy bit còn lại của luồng 2 và bit đầu khung kế],
  ),
  [Kết quả tách bit của phép thử L18.],
)

Ví dụ nhóm đầu bị lệch là *0101010* ghép với bit đầu *1* của luồng 1 thành *01010101*. Nhóm thứ hai là *1001011* ghép bit đầu *0* của luồng 2. Nhóm cuối là *0110100* ghép bit đầu *0* của khung kế tiếp.

=== Câu 4. Khôi phục biên khung

Mỗi nhóm lệch đã chứa bit từ hai từ mã khác nhau. Đổi chỗ các cổng Selector chỉ đổi thứ tự của các nhóm đang lệch. Đồng bộ thời điểm bắt đầu gom 24 bit theo đầu khung đã biết, sao cho bit đầu luồng 3 đứng ở vị trí số 1, bit đầu luồng 1 ở số 9 và bit đầu luồng 2 ở số 17. Đặt lại điều kiện đầu và kiểm tra ba từ thử qua đủ 24 bit trước khi đọc kết quả trên ba ngõ tương tự.

*Casio fx-580VN X.* Ở *Tính toán*, bấm `3 × 8 × 12000 =` được 288000 bit/s. Bấm `8 × 10^6 ÷ 288000 =` để nhận 27,77778 µs mỗi khe. Để đối chiếu mã nguyên nhóm đầu, vào *Hệ cơ số N*, chọn `BIN`, nhập `10101010 =` rồi bấm `DEC` được 170. Với nhóm bị lệch `01010101`, giá trị còn 85.
