#import "config.typ": *
= Phần 2. Ghép kênh phân chia theo thời gian PCM–TDM

== Thông số hai luồng theo giáo trình cập nhật
Luồng 1 có biên độ 1 V, tần số 3.000 Hz; luồng 2 có biên độ 1 V, tần số 2.000 Hz. Mỗi luồng được lấy mẫu với $f_s=8000 thin "Hz"$, dùng PCM 5 bit không dấu. Hai xung lấy mẫu đồng bộ, cùng chu kỳ 125 µs, độ rộng 50% và pha trễ bằng 0.

```simulink
Luồng 1: Amplitude = 1; Frequency = 2*pi*3000
Luồng 2: Amplitude = 1; Frequency = 2*pi*2000
Sine Wave: Sample time = 1/8000
Pulse Generator: Period = 1/8000; Width = 50%
Rate Transition: Output port sample time = 1/8000
Uniform Encoder / Decoder: Peak = 1; Bits = 5
Integer to Bit / Bit to Integer: 5 bits; Unsigned
```
#pair(
  "user-002435",
  "user-002440",
  [Thông số nguồn hai luồng TDM: lần lượt 3.000 Hz và 2.000 Hz, cùng biên độ 1 V.],
)

Mỗi nhánh `Integer to Bit Converter` tạo một vector 5 bit cho một mẫu. Vector này được đưa vào bộ ghép; một nhánh `Unbuffer` riêng dùng để quan sát chuỗi bit của từng luồng. Cách nối này quyết định thứ tự các bit trong khung TDM.

#capture(
  "TDM_2CH5_model",
  [Mô hình PCM–TDM hai luồng 5 bit với nguồn 3.000 Hz và 2.000 Hz.],
)

Trong mô hình báo cáo, Scope3 quan sát xung lấy mẫu, chuỗi PCM riêng của hai luồng và chuỗi sau ghép. Scope1 so sánh luồng 1 trước và sau khôi phục; Scope2 thực hiện phép so sánh tương tự cho luồng 2, thống nhất với tên cửa sổ trong câu hỏi của giáo trình.

== Câu 1. Vector Concatenate, Buffer và Multiport Selector
#step(1, [Ghép hai từ mã bằng Vector Concatenate.])
`Vector Concatenate` nối vector 5 bit của luồng 1 với vector 5 bit của luồng 2 thành một vector 10 phần tử. Khối này nhận hai vector đồng thời tại mỗi chu kỳ lấy mẫu; nó chưa tự tạo một đường truyền bit nối tiếp.

Gọi $a_4$ là bit MSB và $a_0$ là bit LSB của luồng 1; các bit $b_4$ đến $b_0$ thuộc luồng 2. Thứ tự khung là:
$ "Khung"=[a_4,a_3,a_2,a_1,a_0,b_4,b_3,b_2,b_1,b_0]. $ <eq-frame2>

`Unbuffer` sau khối ghép chuyển vector 10 bit này thành chuỗi nối tiếp. Do đó, mô hình thực hiện ghép theo từng từ mã: 5 bit luồng 1 rồi 5 bit luồng 2. Không tách bằng cách lấy xen kẽ các vị trí lẻ và chẵn, vì đó không phải thứ tự nối vector của mô hình này.

#step(2, [Gom khung tại Buffer.])
`Buffer` ở đầu thu gom 10 bit liên tiếp, không chồng lấn, để tái lập một khung TDM. Trong thời gian thu một khung, ngõ vào chạy ở tốc độ bit tổng; ngõ ra cập nhật một vector sau mỗi 125 µs.

```simulink
Vector Concatenate
Number of inputs: 2
Mode: Vector
Buffer
Output buffer size (per channel): 10
Buffer overlap: 0
Multiport Selector
Select: Rows
Indices to output: {1:5,6:10}
```

#step(3, [Chia đúng vị trí bằng Multiport Selector.])
`Multiport Selector` đưa các phần tử 1–5 ra cổng thứ nhất và 6–10 ra cổng thứ hai. Mỗi cổng trả lại một vector 5 bit cho bộ chuyển bit sang số nguyên của luồng tương ứng. Cả hai bộ chuyển phải dùng cùng thứ tự MSB trước với phía phát.

#pair(
  "user-001954",
  "user-002003",
  [Buffer 10 phần tử cho hai luồng và Uniform Encoder 5 bit trong cấu hình đúng đề.],
)

#figure(
  tab(
    (3.8cm, 1fr, 2.5cm),
    [*Vị trí*],
    [*Dữ liệu*],
    [*Chu kỳ cập nhật*],
    [Sau từng encoder],
    [Một mã nguyên 0–31],
    [125 µs],
    [Sau từng bộ chuyển bit],
    [Vector 5 bit],
    [125 µs],
    [Sau Vector Concatenate],
    [Vector 10 bit],
    [125 µs],
    [Sau Unbuffer tổng],
    [Một bit nối tiếp],
    [12,5 µs],
    [Sau Buffer tổng],
    [Vector 10 bit],
    [125 µs],
    [Sau từng cổng Selector],
    [Vector 5 bit],
    [125 µs],
  ),
  kind: table,
  caption: [Quan hệ độ rộng dữ liệu và chu kỳ cập nhật ở hệ TDM hai luồng.],
  supplement: [Bảng],
)

#note(
  [Điều kiện tách kênh đúng],
  [Số phần tử Buffer, tập chỉ số Selector và số bit của bộ chuyển đổi phải cùng khớp với độ dài khung. Chỉ đổi Bits ở encoder mà giữ Buffer 16 hoặc tập chỉ số của cấu hình 8 bit sẽ làm sai việc khôi phục.],
)

== Câu 2. Dạng sóng ghép và tốc độ bit đường truyền
#step(1, [Tính tốc độ của một luồng PCM.])
Với 8.000 mẫu/s và 5 bit/mẫu:
$ R_("mỗi luồng")=f_s n=8000 times 5=40000 thin "bit/s". $
$ T_("bit riêng")=1/40000=25 thin mu"s". $

#step(2, [Tính tốc độ sau ghép hai luồng.])
Mỗi khung có 10 bit và có 8.000 khung/s:
$ R_("TDM,2")=2 times 8000 times 5=80000 thin "bit/s". $
$ T_("bit tổng")=1/80000="12,5" thin mu"s". $

Một khe dành cho một luồng chứa 5 bit; thời gian khe và khung là:
$ T_("khe,2")=5 times "12,5"="62,5" thin mu"s", $
$ T_("khung")=10 times "12,5"=125 thin mu"s"=T_s. $

#step(3, [Quan sát Scope3.])
Trên cùng cửa sổ thời gian, chuỗi sau ghép có nhịp bit nhanh gấp hai lần chuỗi PCM riêng. Các mức vẫn là logic 0 và 1; biên độ logic không tăng gấp đôi khi ghép. Chuỗi bit không phải một sóng sin 3.000 hoặc 2.000 Hz, mà chứa các từ mã của cả hai tín hiệu theo từng khung.

#capture(
  "TDM_2CH5_Scope3",
  [Scope3 của hệ hai luồng: từ trên xuống là xung lấy mẫu, PCM luồng 1, PCM luồng 2 và chuỗi PCM–TDM.],
)

Nếu nhiều bit liên tiếp cùng bằng 0 hoặc cùng bằng 1, trên Scope sẽ không có cạnh ở mọi chu kỳ bit. Do đó, đếm số cạnh xung trong một khoảng thời gian không cho trực tiếp tốc độ bit. Phải dùng chu kỳ bit hoặc công thức $R_b=f_s n$ và số luồng ghép.

#step(4, [Đối chiếu Probe.])
Probe trên đường truyền tổng cho thời gian bit $"12,5" times 10^(-6) thin "s"$, phù hợp với 80.000 bit/s. Tốc độ này chưa cộng bit đồng bộ, vì mô hình giáo trình không đặt thêm trường đồng bộ vào khung.

== Câu 3. So sánh tín hiệu trước và sau tách kênh
#step(1, [Kiểm tra điều kiện lấy mẫu.])
Với luồng 1, $8000>2 times 3000=6000 thin "Hz"$. Với luồng 2, $8000>2 times 2000=4000 thin "Hz"$. Cả hai đáp ứng điều kiện lấy mẫu; trong một chu kỳ nguồn có trung bình $8000/3000 approx "2,67"$ mẫu cho luồng 1 và $8000/2000=4$ mẫu cho luồng 2.

Luồng 1 có ít mẫu trên mỗi chu kỳ hơn, nên dạng bậc thang của nó thưa hơn. Đây là khác biệt giữa hai nguồn trong cùng hệ lấy mẫu, không phải bằng chứng bộ tách kênh đã đổi tần số.

#step(2, [Quan sát luồng 1 tại Scope1.])
Sau tách kênh, luồng 1 khôi phục được dao động 3.000 Hz. Tín hiệu sau lọc trơn hơn các mẫu nguồn, có độ trễ và biên độ nhỏ hơn 1 V. Bộ lọc dùng Butterworth bậc 5, tần số biên 3.500 Hz như phần PCM; tham số lọc được giữ nguyên ở cả hai nhánh.

#capture(
  "TDM_2CH5_Scope1",
  [Scope1: luồng 1 trước truyền ở ô trên và sau giải mã, lọc ở ô dưới.],
)

#step(3, [Quan sát luồng 2 tại Scope2.])
Luồng 2 khôi phục dao động 2.000 Hz và có nhiều mẫu nguồn trên mỗi chu kỳ hơn luồng 1. Điện áp sau lọc cũng không trùng hoàn toàn với đầu vào: ngoài lượng tử hóa 5 bit còn có giữ mẫu, độ trễ thu thập khung và đáp ứng bộ lọc.

#capture(
  "user-001637",
  [Scope2: luồng 2 trước truyền ở ô trên và sau giải mã, lọc ở ô dưới.],
)

#step(4, [Phân biệt tính đúng của mã và độ giống của điện áp.])
Khi so các mã nguyên trước ghép và sau tách, kết quả trùng nhau sau khi bù độ trễ một chu kỳ mẫu của nhánh gom khung. Điều đó xác nhận các từ mã được tách về đúng luồng trong mô hình không có nhiễu truyền dẫn. Tuy nhiên, mã nguyên trùng nhau không có nghĩa điện áp tương tự sau lọc phải bằng nguồn ở mọi thời điểm.

Thông báo mới của giảng viên thay tần số luồng 2 từ 4.000 Hz xuống 2.000 Hz để tránh đúng biên Nyquist. Với sin pha đầu bằng 0, lấy mẫu đúng hai lần tần số có thể rơi vào các điểm qua 0; sai số số học và điều kiện pha không bảo đảm thu được biên độ đúng. Cấu hình 2.000 Hz trong báo cáo tránh tình huống đó.

== Câu 4. Thiết kế hệ PCM–TDM ba luồng
#step(1, [Thêm nhánh thứ ba theo thông báo cập nhật.])
Luồng 3 dùng sin 1 V, 1.000 Hz. Sao chép cấu trúc phát của một luồng, đặt cùng nhịp lấy mẫu 8.000 Hz và 5 bit không dấu. Cổng thứ ba của `Vector Concatenate` nhận vector 5 bit của luồng mới.

#capture(
  "TDM_3CH5_model",
  [Mô hình PCM–TDM ba luồng 5 bit: 3.000 Hz, 2.000 Hz và 1.000 Hz.],
)

#step(2, [Mở rộng khung và bộ tách.])
```simulink
Sine Wave luồng 3
Amplitude: 1
Frequency (rad/sec): 2*pi*1000
Sample time: 1/8000
Vector Concatenate: Number of inputs = 3
Buffer: Output buffer size = 15; Buffer overlap = 0
Multiport Selector: Select = Rows
Indices to output: {1:5,6:10,11:15}
Mọi encoder, decoder và bộ chuyển đổi: 5 bit
```

Gọi từ mã của luồng 3 là $c_4 c_3 c_2 c_1 c_0$. Khung gồm ba nhóm liên tiếp, mỗi nhóm 5 bit:
$ "Khung"=["5 bit luồng 1" | "5 bit luồng 2" | "5 bit luồng 3"]. $

Selector chia ba nhóm chỉ số 1–5, 6–10 và 11–15. Ở mỗi nhánh thu, khôi phục số nguyên, giải mã đều 5 bit rồi lọc thông thấp như cấu hình hai luồng. Không giữ độ dài 24 bit của mô hình thử 8 bit khi chuyển sang đề 5 bit.

#step(3, [Tính tốc độ và thời gian của hệ ba luồng.])
$ N_("bit/khung")=3 times 5=15 thin "bit". $
$ R_("TDM,3")=3 times 8000 times 5=120000 thin "bit/s". $
$ T_("bit tổng")=1/120000 approx "8,333333" thin mu"s". $
$ T_("khe,3")=5/120000 approx "41,666667" thin mu"s". $
$ T_("khung")=15/120000=125 thin mu"s". $

Khi tăng từ hai lên ba luồng, khung vẫn dài 125 µs nhưng chứa thêm 5 bit. Tốc độ tổng tăng từ 80 lên 120 kbit/s; thời gian mỗi khe giảm từ 62,5 xuống khoảng 41,667 µs. Tốc độ lấy mẫu của từng luồng vẫn giữ 8.000 Hz.

#step(4, [Quan sát chuỗi ghép ba luồng.])
#capture(
  "TDM_3CH5_ScopeTDM",
  [Scope của bộ ghép ba luồng: xung lấy mẫu; PCM luồng 1; PCM luồng 2; chuỗi TDM tổng; PCM luồng 3.],
)

Chuỗi tổng có thời gian bit khoảng 8,333 µs, trong khi từng chuỗi riêng vẫn có thời gian bit 25 µs. Một cửa sổ chứa số lượng bit tổng nhiều gấp ba số bit của một luồng riêng; số cạnh thực tế còn phụ thuộc nội dung từ mã.

#step(5, [Quan sát từng nhánh khôi phục.])
#capture(
  "TDM_3CH5_Scope1",
  [Hệ ba luồng, Scope1: mẫu nguồn 3.000 Hz ở trên, tín hiệu khôi phục ở dưới.],
)
#capture(
  "TDM_3CH5_Scope2",
  [Hệ ba luồng, Scope2: mẫu nguồn 2.000 Hz ở trên, tín hiệu khôi phục ở dưới.],
)
#capture(
  "TDM_3CH5_Scope3",
  [Hệ ba luồng, Scope3: tín hiệu khôi phục 1.000 Hz ở trên và mẫu nguồn tương ứng ở dưới.],
)

Tín hiệu 1.000 Hz có 8 mẫu trong một chu kỳ, nên hình dạng mẫu nguồn rõ hơn hai luồng còn lại. Cả ba ngõ ra giữ đúng tần số thông tin của từng luồng. Biên độ sau lọc giảm khác nhau giữa các nhánh vì tần số nguồn khác nhau, dù Peak, số bit và bộ lọc được đặt giống nhau.

Tần số 1.000 Hz đáp ứng $8000>2 times 1000$. Nếu dùng 5.000 Hz với cùng $f_s=8000 thin "Hz"$ như cấu hình cũ, điều kiện Nyquist không thỏa mãn; các mẫu đã bị chồng phổ thì bộ lọc đầu thu không thể khôi phục duy nhất tín hiệu nguồn 5.000 Hz. Vì vậy, mọi kết quả ba luồng của báo cáo dùng đúng 1.000 Hz.


== Khảo sát bổ sung. PCM–TDM 8 bit
Phần này sử dụng các mô hình và ảnh thực hành 8 bit đã cung cấp. Tần số nguồn vẫn là 3.000 Hz, 2.000 Hz và 1.000 Hz, biên độ mỗi nguồn 1 V, tần số lấy mẫu mỗi luồng 8.000 Hz. Thay đổi ở đây là tăng số bit mỗi mẫu từ 5 lên 8, đồng thời điều chỉnh độ dài khung và bộ tách cho phù hợp.

=== Hệ hai luồng 8 bit
#step(1, [Thiết lập đồng bộ số bit ở phía phát và thu.])
Encoder và decoder đều đặt 8 bit, Peak bằng 1. Các bộ chuyển số nguyên sang bit và bit sang số nguyên đều dùng 8 bit không dấu, MSB trước. Vector Concatenate nối hai từ mã thành 16 bit; Buffer gom 16 phần tử; Selector chia các nhóm 1–8 và 9–16.

#capture("user-002352", [Ảnh thực hành mô hình PCM–TDM hai luồng 8 bit.])
#pair(
  "user-002503",
  "user-002518",
  [Thông số encoder và bộ chuyển số nguyên sang bit trong cấu hình 8 bit.],
)

```simulink
Mọi encoder, decoder và bộ chuyển đổi: 8 bit
Vector Concatenate: Number of inputs = 2
Buffer: Output buffer size = 16; Buffer overlap = 0
Multiport Selector: Indices to output = {1:8,9:16}
```

#step(2, [Tính mức lượng tử và tốc độ truyền.])
$ L=2^8=256, quad Delta=2/256="0,0078125" thin "V". $
$ R_("mỗi luồng,8")=8000 times 8=64000 thin "bit/s". $
$ R_("TDM,2,8")=2 times 8000 times 8=128000 thin "bit/s". $
$ T_("bit,2,8")=1/128000="7,8125" thin mu"s". $
$ T_("khung")=16/128000=125 thin mu"s". $

Tốc độ tổng là 128 kbit/s. Một khe chứa 8 bit, nên vẫn kéo dài $8 times "7,8125"="62,5" thin mu"s"$; chu kỳ khung vẫn là 125 µs. Việc tăng số bit không tự làm tăng tốc độ lấy mẫu hoặc thay đổi thời gian dành cho một luồng trong khung.

#step(3, [Quan sát dạng sóng từ các ảnh thực hành.])
Trong bộ ảnh 8 bit, tên các cửa sổ giữ theo mô hình thực hành: Scope1 quan sát ghép kênh, Scope2 quan sát luồng 3.000 Hz, Scope3 quan sát luồng 2.000 Hz. Tên này khác cách bố trí Scope trong hình 4.6 của giáo trình; tần số và nhánh tín hiệu được ghi rõ ở từng chú thích.

#capture(
  "user-002624",
  [Scope1 của mô hình hai luồng 8 bit: xung lấy mẫu, PCM luồng 1, PCM luồng 2 và chuỗi sau ghép.],
)
#capture(
  "user-002650",
  [Scope2 của hệ hai luồng 8 bit: mẫu nguồn 3.000 Hz ở trên và điện áp khôi phục ở dưới.],
)
#capture(
  "user-002714",
  [Scope3 của hệ hai luồng 8 bit: mẫu nguồn 2.000 Hz ở trên và điện áp khôi phục ở dưới.],
)

Ảnh luồng 3.000 Hz còn thể hiện gợn và biến thiên đỉnh sau lọc. Tăng số bit làm khoảng lượng tử nhỏ hơn, nhưng không loại bỏ tính rời rạc của các mẫu ở 8 kHz hoặc đáp ứng của bộ lọc. Vì vậy, không thể chỉ từ việc dùng 8 bit mà kết luận ngõ ra phải là sin lý tưởng biên độ đúng 1 V.

=== Hệ ba luồng 8 bit
#step(1, [Mở rộng bộ ghép và bộ tách.])
Mỗi khung chứa ba từ mã 8 bit. Vector Concatenate có ba cổng vào; Buffer gom 24 bit; Selector trả ba nhóm 1–8, 9–16 và 17–24. Luồng thứ ba dùng sin 1.000 Hz như thông báo mới.

#capture(
  "user-003354",
  [Ảnh thực hành mô hình PCM–TDM ba luồng 8 bit với đủ ba nhánh thu.],
)
#pair(
  "user-093615",
  "user-093605",
  [Buffer 24 phần tử và ba nhóm chỉ số tách luồng trong cấu hình 8 bit.],
)

```simulink
Mỗi luồng: 1 V; Sample time = 1/8000
Tần số ba luồng: 3000 Hz; 2000 Hz; 1000 Hz
Mọi encoder, decoder và bộ chuyển đổi: 8 bit
Vector Concatenate: Number of inputs = 3
Buffer: Output buffer size = 24; Buffer overlap = 0
Selector: {1:8,9:16,17:24}
```

#step(2, [Tính tốc độ đường truyền.])
$ N_("bit/khung")=3 times 8=24 thin "bit". $
$ R_("TDM,3,8")=3 times 8000 times 8=192000 thin "bit/s". $
$ T_("bit,3,8")=1/192000 approx "5,208333" thin mu"s". $
$ T_("khung")=24/192000=125 thin mu"s". $

Thời gian khe là $8/192000 approx "41,666667" thin mu"s"$, giống cấu hình ba luồng 5 bit. Hệ 8 bit truyền nhiều bit hơn trong cùng thời gian khe nên cần tốc độ đường truyền lớn hơn.

#step(3, [Quan sát chuỗi ghép và ba ngõ ra.])
#capture(
  "user-003420",
  [Scope1 của hệ ba luồng 8 bit: xung lấy mẫu; PCM luồng 1; PCM luồng 2; chuỗi tổng; PCM luồng 3.],
)
#capture(
  "user-003433",
  [Scope2 trong ảnh thực hành ba luồng 8 bit: nguồn và tín hiệu khôi phục của luồng 3.000 Hz.],
)
#capture(
  "user-003457",
  [Scope3 trong ảnh thực hành ba luồng 8 bit: nguồn và tín hiệu khôi phục của luồng 2.000 Hz.],
)
#capture(
  "user-003508",
  [Scope4 của hệ ba luồng 8 bit: điện áp khôi phục 1.000 Hz ở trên và mẫu nguồn ở dưới.],
)

Trong các ảnh này, cửa sổ thời gian của từng Scope khác nhau. Số chu kỳ nhìn thấy nhiều hơn không tự có nghĩa tần số đã tăng; cần đọc cả thang thời gian. Sau tách, ba nhánh vẫn tương ứng các nguồn 3.000 Hz, 2.000 Hz và 1.000 Hz. Kết quả chạy lại mô hình xác nhận mã nguyên được phục hồi đúng sau độ trễ gom khung.

=== So sánh 5 bit và 8 bit
#figure(
  tab(
    (3.8cm, 1fr, 1fr),
    [*Đại lượng*],
    [*PCM 5 bit*],
    [*PCM 8 bit*],
    [Số mức lượng tử],
    [32],
    [256],
    [Khoảng lượng tử],
    [0,0625 V],
    [0,0078125 V],
    [Tốc độ một luồng ở 8 kHz],
    [40 kbit/s],
    [64 kbit/s],
    [Hai luồng TDM],
    [80 kbit/s],
    [128 kbit/s],
    [Ba luồng TDM],
    [120 kbit/s],
    [192 kbit/s],
    [Chu kỳ khung],
    [125 µs],
    [125 µs],
  ),
  kind: table,
  caption: [So sánh hai cấu hình khi giữ cùng biên độ và tần số lấy mẫu.],
  supplement: [Bảng],
)

Khoảng lượng tử 8 bit nhỏ hơn 8 lần so với 5 bit vì $256/32=8$. Đổi lại, tốc độ bit của cùng số luồng tăng theo hệ số $8/5="1,6"$. Hai cấu hình dùng cùng nguyên tắc lấy mẫu, ghép vector và tách khung; số bit, độ rộng Buffer và các nhóm chỉ số phải thay đổi cùng nhau.
