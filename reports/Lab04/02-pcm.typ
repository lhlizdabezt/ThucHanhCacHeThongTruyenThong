#import "config.typ": *
= Phần 1. Điều biến mã xung PCM

== Câu 1. Chức năng Sample and Hold và Rate Transition
#step(1, [Lắp chuỗi xử lý PCM hằng số.])
Tín hiệu `Constant` đi qua `Sample and Hold`, `Rate Transition`, `Uniform Encoder`, `Integer to Bit Converter` và `Unbuffer`. Xung lấy mẫu điều khiển cổng kích của `Sample and Hold`; các điểm đo được đưa tới Scope theo sơ đồ của giáo trình.

#capture("user-075422", [Mô hình PCM 8 bit với đầu vào hằng số −0,4 V.])

#step(2, [Thiết lập xung lấy mẫu.])
```simulink
Pulse Generator
Amplitude: 1
Period (secs): 1/8000
Pulse Width (% of period): 50
Phase delay (secs): 0
Sample and Hold
Trigger type: Rising edge
Initial condition: 0
Rate Transition
Output port sample time: 1/8000
```

Từ @eq-sampling, $T_s=1/8000=125 thin mu"s"$. Với độ rộng xung 50%, thời gian mức cao và mức thấp đều bằng $"62,5" thin mu"s"$. Chỉ sườn lên kích hoạt lấy mẫu, nên hai sườn của một xung không tạo thành hai mẫu thông tin.

#pair(
  "user-075400",
  "user-075408",
  [Thiết lập lấy mẫu ở sườn lên và chuyển tốc độ lấy mẫu 1/8.000 s.],
)

#step(3, [Giải thích Sample and Hold.])
`Sample and Hold` lấy giá trị tức thời của ngõ vào tại sườn lên của xung kích, sau đó giữ giá trị này đến lần lấy mẫu tiếp theo. Với tín hiệu biến thiên, ngõ ra có dạng bậc thang đỉnh phẳng. Với tín hiệu hằng, sau quá trình khởi tạo, ngõ ra giữ đúng hằng số đã đặt.

Tại thời điểm bắt đầu mô phỏng, điều kiện đầu bằng 0 có thể xuất hiện trước khi mẫu đầu tiên được cập nhật. Phải phân biệt đoạn khởi tạo này với kết quả ổn định khi so sánh mã PCM.

#step(4, [Giải thích Rate Transition.])
`Rate Transition` chuyển dữ liệu sang nhịp rời rạc xác định cho khối lượng tử hóa. Trong cấu hình này, cổng ra cập nhật theo chu kỳ 125 µs. Các tùy chọn bảo đảm toàn vẹn dữ liệu và truyền xác định được giữ bật như ảnh thực hành. Chúng có thể làm phát sinh độ trễ ban đầu; khối này không thực hiện lượng tử hóa và không tạo ra các bit PCM.

== Câu 2. Đầu vào −0,4 V, 256 mức không dấu
#step(1, [Thiết lập miền lượng tử và kiểu mã.])
```simulink
Constant value: -0.4
Uniform Encoder: Peak = 1; Bits = 8
Output type: Unsigned integer
Integer to Bit Converter: 8 bits/integer
Treat input values as: Unsigned
Output bit order: MSB first
```
#pair(
  "user-075412",
  "user-075416",
  [Cặp khối lượng tử hóa và chuyển số nguyên thành từ mã 8 bit không dấu.],
)

#step(2, [Thay số vào công thức giáo trình.])
$ D_("out")=(-"0,4"-(-1))/(1-(-1))(2^8-1)="0,3" times 255="76,5". $

Giá trị 76,5 là kết quả chuẩn hóa theo @eq-lecture-u. Để xác định mã nguyên của khối, dùng độ rộng khoảng lượng tử $Delta="0,0078125" thin "V"$ đã tính ở @eq-quant.

#step(3, [Xác định khoảng lượng tử chứa mẫu.])
Các biên của khoảng mang chỉ số 76, tính từ $V_p^-=-1 thin "V"$, là:
$ -1+76 Delta=-"0,40625" thin "V", quad -1+77 Delta=-"0,3984375" thin "V". $

Do $-"0,40625" <= -"0,4" < -"0,3984375"$, mẫu nằm trong khoảng 76. Kết quả mô phỏng ổn định tại `Uniform Encoder` là $q=76$.

#step(4, [Chuyển mã nguyên sang nhị phân và đối chiếu Scope.])
$ 76=64+8+4=(01001100)_2. $

`Integer to Bit Converter` xuất 8 bit theo thứ tự MSB trước; `Unbuffer` biến từ mã thành chuỗi nối tiếp. Tốc độ bit là $R_b=8000 times 8=64000 thin "bit/s"$, nên $T_b="15,625" thin mu"s"$. Một từ mã chiếm $8T_b=125 thin mu"s"$.

#capture(
  "user-075819",
  [Ảnh thực hành ở −0,4 V: cột trái là đầu vào và xung lấy mẫu; cột giữa là giữ mẫu và chuyển nhịp; cột phải là mã nguyên 76 và chuỗi PCM.],
)

#note(
  [Kết quả câu 2],
  [Mã không dấu ổn định: *76*, từ mã *01001100*. Chênh lệch so với 76,5 của biểu thức chuẩn hóa được giải thích bằng việc khối xuất chỉ số khoảng lượng tử nguyên.],
)

== Câu 3. Đầu vào 0,3 V, 256 mức không dấu
#step(1, [Giữ nguyên cấu hình và đổi Constant thành 0,3 V.])
Chỉ đổi giá trị đầu vào; Peak, 8 bit, kiểu không dấu và tần số lấy mẫu vẫn như câu 2.

#step(2, [Tính giá trị chuẩn hóa.])
$ D_("out")=("0,3"-(-1))/(1-(-1))(2^8-1)="0,65" times 255="165,75". $

#step(3, [Kiểm tra khoảng lượng tử.])
$ -1+166 Delta="0,296875" thin "V", quad -1+167 Delta="0,3046875" thin "V". $

Vì $"0,296875" <= "0,3" < "0,3046875"$, mã nguyên ở cổng ra là $q=166$. Đây là kết quả chạy mô hình, không phải giá trị thập phân 165,75 giữ nguyên sau mã hóa.

#step(4, [Xác định từ mã.])
$ 166=128+32+4+2=(10100110)_2. $

Chuỗi nối tiếp lặp từ `10100110` với 64.000 bit/s. Khi đổi từ −0,4 V sang 0,3 V, xung lấy mẫu và độ dài từ mã không đổi; chỉ mã nguyên và vị trí các bit 1 trong mỗi từ thay đổi.

#capture(
  "user-080018",
  [Scope ở 0,3 V với mã không dấu 166 và từ mã 10100110. Bố trí hai hàng, ba cột như câu 2.],
)

== Câu 4. Lặp lại với số nguyên có dấu
#step(1, [Đổi đồng bộ kiểu số ở hai khối mã hóa.])
```simulink
Uniform Encoder
Peak: 1
Bits: 8
Output type: Signed integer
Integer to Bit Converter
Number of bits per integer: 8
Treat input values as: Signed
Output bit order: MSB first
```
#pair(
  "user-080215",
  "user-080211",
  [Thiết lập Signed integer tại encoder và Signed tại bộ chuyển số nguyên sang bit.],
)

#step(2, [Đối chiếu công thức cho đầu vào âm.])
Thay $V_("in")=-"0,4" thin "V"$ vào biểu thức nửa miền âm của giáo trình:
$ D_("out")^-=(-"0,4"-(-1))/(-(-1))(2^7-1)="0,6" times 127="76,2". $

Đây là vị trí chuẩn hóa trên nửa miền $[-"1,0")$; không thể coi 76,2 là số nguyên âm tại cổng ra. Trong mô hình, chế độ có dấu dùng các mã từ −128 đến 127. Với cùng độ rộng $Delta$, khoảng chứa −0,4 V có hai biên:
$ -52 Delta=-"0,40625" thin "V", quad -51 Delta=-"0,3984375" thin "V". $

Vì mẫu nằm giữa hai biên này nên `Uniform Encoder` xuất $q=-52$. Bộ chuyển bit có dấu biểu diễn số này theo mã bù hai 8 bit:
$ 2^8-52=204=128+64+8+4=(11001100)_2. $

Bit MSB bằng 1 chỉ dấu âm trong từ bù hai. Bảy bit còn lại không được đọc như trị tuyệt đối 52; cách đọc dấu–trị tuyệt đối sẽ cho một số khác.

#capture(
  "user-080244",
  [PCM có dấu ở −0,4 V: mã nguyên −52 và từ bù hai 11001100. Các ô từ trên xuống: nguồn, xung, giữ mẫu, chuyển nhịp; ô cuối ghép mã nguyên và chuỗi bit.],
)

#step(3, [Đối chiếu công thức cho đầu vào dương.])
Với $V_("in")="0,3" thin "V"$, công thức của giáo trình cho:
$ D_("out")^+="0,3"/1(2^7-1)="38,1". $

Khoảng lượng tử tương ứng trong miền có dấu là:
$ 38 Delta="0,296875" thin "V", quad 39 Delta="0,3046875" thin "V". $

Do đó, $q=38=32+4+2=(00100110)_2$. Bit MSB bằng 0 và Scope cho mã dương 38.

#capture(
  "user-080225",
  [PCM có dấu ở 0,3 V: mã nguyên 38, chuỗi bit cùng nằm trong ô cuối.],
)

#figure(
  tab(
    (2.0cm, 2.6cm, 2.8cm, 1fr),
    [*Điện áp*],
    [*Kiểu số*],
    [*Mã thực đo*],
    [*Từ mã, MSB trước*],
    [−0,4 V],
    [Không dấu],
    [76],
    [01001100],
    [0,3 V],
    [Không dấu],
    [166],
    [10100110],
    [−0,4 V],
    [Có dấu],
    [−52],
    [11001100],
    [0,3 V],
    [Có dấu],
    [38],
    [00100110],
  ),
  kind: table,
  caption: [Đối chiếu bốn trường hợp PCM 8 bit sau đoạn khởi tạo.],
  supplement: [Bảng],
)

Đổi kiểu số không thay đổi số mức lượng tử hoặc tốc độ bit. Nó thay đổi nhãn số nguyên và cách diễn giải từ nhị phân. Cả bốn trường hợp đều truyền 8 bit cho mỗi mẫu ở 8.000 mẫu/s.

== Câu 5. PCM tín hiệu sin 1 V, 3.000 Hz, 32 mức
#step(1, [Thiết lập nguồn và nhịp lấy mẫu.])
Tín hiệu thông tin có biểu thức:
$ v_("in")(t)=sin(2 pi times 3000 t) thin "V". $

Thiết lập `Frequency` theo đơn vị rad/s là `2*pi*3000`. Chu kỳ lấy mẫu của chuỗi PCM được đặt bằng $1/64000 thin "s"$ như cấu hình thực hành. Nguồn sin liên tục được lấy mẫu bởi xung kích này.

```simulink
Sine Wave: Amplitude = 1; Bias = 0
Frequency (rad/sec): 2*pi*3000
Pulse Generator: Period = 1/64000; Width = 50%
Rate Transition: Output sample time = 1/64000
Uniform Encoder: Peak = 1; Bits = 5; Unsigned integer
Integer to Bit Converter: 5 bits; Unsigned; MSB first
```
#capture("user-080759", [Mô hình PCM 5 bit cho tín hiệu sin 3.000 Hz.])

#step(2, [Tính các đại lượng cơ bản.])
$ n=log_2(32)=5, quad Delta=2/32="0,0625" thin "V". $
$ T_s=1/64000="15,625" thin mu"s", quad 64000>2 times 3000. $
$ R_b=64000 times 5=320000 thin "bit/s", quad T_b="3,125" thin mu"s". $

Nhịp 64.000 Hz là nhịp lấy mẫu thông tin; 320.000 bit/s là tốc độ chuỗi nối tiếp sau `Unbuffer`. Không được nhầm 32 mức lượng tử với 32 bit cho mỗi mẫu.

#step(3, [Đọc các điểm đo trên Scope.])
Ngõ vào là sin trơn. Sau `Sample and Hold`, biên độ được giữ trên từng khoảng lấy mẫu; `Rate Transition` đưa các giá trị này sang nhịp rời rạc đều. Sau `Uniform Encoder`, điện áp được thay bằng các mã nguyên không dấu từ 0 đến 31. Cuối chuỗi, tín hiệu chỉ còn hai mức logic 0 và 1.

#capture(
  "user-080809",
  [Ảnh Scope thực hành PCM 5 bit: từ trên xuống là sin, xung lấy mẫu, giữ mẫu, chuyển nhịp; ô cuối ghép mã nguyên và chuỗi PCM.],
)

Ở đỉnh dương, mã không vượt 31; ở đỉnh âm, mã không nhỏ hơn 0. Dạng bậc thang tại encoder biểu diễn chỉ số mã, không mang đơn vị volt. Sai khác hình dạng so với sin là hệ quả của cả lấy mẫu lẫn lượng tử hóa.

== Câu 6. Giải mã và khôi phục thông tin
#step(1, [Bổ sung nhánh thu theo hình 4.5 của giáo trình.])
Sau chuỗi bit nối tiếp, `Buffer` gom lại 5 bit. `Bit to Integer Converter` phục hồi số nguyên không dấu, `Uniform Decoder` chuyển mã sang mức điện áp và `Analog Filter Design` làm trơn tín hiệu bậc thang.

#capture(
  "user-082520",
  [Mô hình PCM và giải mã 5 bit, gồm Probe đo thời gian bit.],
)

```simulink
Buffer: Output buffer size = 5; Buffer overlap = 0
Bit to Integer Converter: 5 bits; MSB first; Unsigned
Uniform Decoder: Peak = 1; Bits = 5; Output type = double
Analog Filter Design: Butterworth; Lowpass
Filter order: 5
Passband edge frequency (rad/s): 2*pi*3500
Probe: Probe sample time = on
```
#pair(
  "user-082539",
  "user-082522",
  [Gom 5 bit trong Buffer và chuyển trở lại một số nguyên không dấu.],
)
#pair(
  "user-082525",
  "user-082528",
  [Uniform Decoder 5 bit và bộ lọc thông thấp Butterworth bậc 5, tần số biên 3.500 Hz.],
)

#step(2, [Giải thích Scope2.])
Trên Scope2, chuỗi bit tại đầu thu chỉ có hai mức. Sau Buffer xuất hiện một nhóm 5 phần tử; các đường của nhóm này là từng vị trí bit, không phải năm tín hiệu tương tự riêng. Sau bộ chuyển số nguyên, mã trở lại miền 0–31. Sau decoder, mức điện áp bậc thang biến thiên theo thông tin sin; sau bộ lọc, các cạnh bậc thang được làm trơn.

#capture(
  "user-082439",
  [Scope2 tại bộ thu PCM: chuỗi nối tiếp, các bit trong Buffer, mã nguyên, điện áp giải mã và ngõ ra lọc.],
)

#step(3, [Giải thích Scope3.])
Scope3 so sánh nguồn sin với tín hiệu sau lọc. Ngõ ra khôi phục được chu kỳ của sin 3.000 Hz, nhưng có độ trễ và thay đổi biên độ do đường xử lý cùng bộ lọc. Đoạn đầu có quá độ vì điều kiện đầu của các khối bằng 0. Không yêu cầu hai đường trùng pha ngay tại thời điểm bắt đầu.

#capture(
  "user-082456",
  [Scope3 so sánh sin nguồn và điện áp khôi phục sau lọc thông thấp.],
)

#step(4, [Giải thích giá trị Probe.])
Probe đặt trên đường nối tiếp sau `Unbuffer`, trước `Buffer`, nên đo thời gian một bit:
$ T_("Probe")=T_b=T_s/5=1/(64000 times 5)="3,125" times 10^(-6) thin "s". $

Khi gom đủ 5 bit, thời gian một từ mã lại bằng:
$ 5 T_b="15,625" thin mu"s"=T_s. $

Vì vậy, số $"3,125" times 10^(-6) thin "s"$ tại Probe không phải thời gian lấy mẫu của tín hiệu tương tự. Nó nhỏ hơn $T_s$ năm lần, đúng với việc mỗi mẫu được mã bằng 5 bit.
