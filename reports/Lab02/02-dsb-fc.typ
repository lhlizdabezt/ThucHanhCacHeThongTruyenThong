#import "config.typ": *

= Điều chế và giải điều chế AM DSB-FC
Thiết lập theo Hình 2.1 của giáo trình: nguồn thông tin 1 V, 200 Hz; nguồn
sóng mang 1 V, 5 kHz; `Sample time = 1/50000`. Khối `Constant` có giá trị
*5*, đúng với sơ đồ mẫu và mô hình được cung cấp [1, tr. 2].
#capture(
  "fc_model",
  [Sơ đồ DSB-FC xuất trực tiếp từ mô hình Simulink; Constant bằng 5],
) <fig-fc-model>

== Câu 1: biểu thức và các thành phần tần số
#step(1, [Viết tín hiệu ở hai khối nguồn, theo Phase bằng `0`:])
$ m(t)=sin(400 pi t), quad c(t)=sin(10000 pi t). $
#step(2, [Khối Add cộng thông tin với Constant bằng 5; Product1 nhân tổng
  này với sóng mang:])
$ s_("FC") (t)=[5+sin(400 pi t)]sin(10000 pi t). $ <eq-fc-time>
Biên độ của thành phần sóng mang ở đầu ra là 5 V. Giá trị này khác
Amplitude bằng 1 của riêng `Sine Wave2`, vì ngõ vào còn lại của Product1
chứa thành phần không đổi bằng 5.
#step(3, [Dùng công thức tích thành tổng:])
$ sin a sin b = 1/2 [cos(a-b)-cos(a+b)]. $
$
  s_("FC") (t)=5 sin(10000 pi t)
  +1/2 cos(9600 pi t)-1/2 cos(10400 pi t).
$ <eq-fc-expanded>
#step(4, [Đổi tần số góc của từng hạng tử sang Hz:])
#figure(
  tab(
    (1fr, 1fr, 1fr),
    [*Thành phần*],
    [*Tần số*],
    [*Biên độ*],
    [Biên thấp],
    [$f_c-f_m=4800$ Hz],
    [0,5 V],
    [Sóng mang],
    [$f_c=5000$ Hz],
    [5 V],
    [Biên cao],
    [$f_c+f_m=5200$ Hz],
    [0,5 V],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Ba thành phần tần số của DSB-FC ban đầu],
) <tab-fc-components>
#spectrum(
  "fc_spectrum1",
  [Spectrum Analyzer của MATLAB Simulink tại đầu ra điều chế DSB-FC; ba thành phần dương 4,8; 5 và 5,2 kHz],
)
#note([Kết quả Câu 1], [Tín hiệu gồm *ba thành phần*: 4,8 kHz, 5 kHz và
  5,2 kHz. Hai biên có biên độ bằng nhau; sóng mang không bị triệt.])

== Câu 2: các khối cấu thành bộ điều chế
#step(1, [Xác định hai nguồn: `Sine Wave1` phát thông tin; `Sine Wave2`
  phát sóng mang.])
#step(2, [Xác định nhánh tạo biên độ: `Constant = 5` và `Add` tạo
  $5+m(t)$.])
#step(3, [Xác định phép điều chế: `Product1` nhân $5+m(t)$ với $c(t)$,
  tạo @eq-fc-time.])
Như vậy, bộ điều chế gồm `Sine Wave1`, `Constant`, `Add`, `Sine Wave2`
và `Product1`. `Scope1` và `Spectrum Analyzer1` là các khối quan sát;
chúng không tạo ra phép điều chế. Đường nối và vị trí lấy tín hiệu được
thể hiện tại @fig-fc-model.

== Câu 3: các khối cấu thành bộ giải điều chế
#step(1, [Đầu vào bộ thu là $s_("FC") (t)$ từ Product1.])
#step(2, [`Sine Wave3` tạo dao động nội đồng bộ với sóng mang;
  `Product2` thực hiện phép nhân thu kết hợp.])
#step(3, [`Digital Filter Design` lọc thông thấp đầu ra Product2.])
Bộ giải điều chế gồm `Sine Wave3`, `Product2` và `Digital Filter Design`.
`Spectrum Analyzer2` quan sát trước lọc; `Spectrum Analyzer3` quan sát sau
lọc; `Scope2` so sánh thông tin gốc với tín hiệu thu. Sơ đồ này thực hiện
*thu kết hợp*, không phải mạch tách đường bao.

#shot(
  "165419",
  [Thông số Constant bằng 5 ở nhánh tạo biên độ của mạch DSB-FC],
  width: 70%,
)

== Câu 4: vai trò và thông số của Sine Wave3
#step(1, [Dao động nội phải có tần số bằng 5 kHz và pha trùng với nguồn
  sóng mang để phép nhân đưa thông tin về băng gốc.])
#step(2, [Đặt các thông số sau:])
#figure(
  tab(
    (1.2fr, 1.6fr),
    [*Trường thông số*],
    [*Giá trị*],
    [Amplitude],
    [`1`],
    [Bias],
    [`0`],
    [Frequency (rad/sec)],
    [`2*pi*5000` $=10000 pi$ rad/s],
    [Phase (rad)],
    [`0`, cùng pha với Sine Wave2],
    [Sample time],
    [`1/50000` $=20$ μs],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Thông số dao động nội của bộ thu DSB-FC],
)
#step(3, [Tín hiệu dao động nội là $c_("LO") (t)=sin(10000 pi t)$.
  Khi nhân với sóng mang cùng pha, tích tạo thành phần tần số thấp và
  nhóm thành phần quanh 10 kHz; bộ lọc giữ phần thấp.])
#shot(
  "165427",
  [Thông số Sine Wave3 trong mô hình DSB-FC: biên độ 1 V, tần số góc 2π·5000 rad/s, pha 0 và thời gian lấy mẫu 1/50000 s],
  width: 48%,
)
Giữ Phase của cả hai khối bằng 0 là điều kiện đồng bộ trong mô hình này.
Tăng hoặc giảm tùy ý tần số hay pha của `Sine Wave3` sẽ làm thay đổi kết
quả khôi phục, nên các thông số đó được giữ cố định khi khảo sát hệ số điều chế.

== Câu 5: tín hiệu ban đầu và tín hiệu điều chế tại Scope1
#step(1, [Nối ba ngõ vào Scope1 lần lượt với nguồn thông tin, đầu ra Add
  và đầu ra Product1, đúng như sơ đồ mẫu.])
#step(2, [Chọn khoảng quan sát 20 ms để thấy bốn chu kỳ thông tin
  $T_m=1/200=5$ ms. Sóng mang có chu kỳ $T_c=1/5000=0.2$ ms.])
#step(3, [So sánh các dạng sóng: thông tin dao động trong khoảng −1 đến
  1 V; đầu ra Add trong khoảng 4 đến 6 V; biên độ sóng mang thay đổi
  theo đường bao này.])
Tín hiệu điều chế có nhiều dao động nhanh trong một chu kỳ thông tin.
Đường bao trên bằng $5+m(t)$, đường bao dưới bằng $-[5+m(t)]$. Do
$5+m(t)$ luôn dương, đường bao không bị gấp; tín hiệu chưa quá điều chế.

#capture(
  "fc_scope1",
  [Ảnh chụp trực tiếp Scope1 của mô hình Simulink DSB-FC; thông tin, đầu ra Add và tín hiệu điều chế cùng trục],
) <fig-fc-native-scope1>
Trên @fig-fc-native-scope1, ba đường cùng trục cho phép đối chiếu trực tiếp
mức một chiều ở Add và biên độ tín hiệu điều chế. Dùng chú giải góc trên
bên phải để phân biệt ba nhánh đo.

== Câu 6: Vmax, Vmin và hệ số điều chế
#step(1, [Xét biên độ đường bao dương, không lấy cực tiểu âm của sóng mang
  làm Vmin:])
$ V_("max") =5+1=6 " V", quad V_("min") =5-1=4 " V". $
#step(2, [Tính hệ số điều chế từ hai giá trị đường bao:])
$
  mu=(V_("max")-V_("min"))/(V_("max")+V_("min"))
  =(6-4)/(6+4)=0.2=20%.
$ <eq-fc-mu>
#step(3, [Kiểm tra bằng tỷ số biên độ thông tin và mức một chiều ở Add:])
$ mu=A_m/C=1/5=0.2, quad C=5. $
#note([Kết quả Câu 6], [$V_("max")=6$ V, $V_("min")=4$ V và
  $mu=0.2$. Vmin là biên độ nhỏ nhất của đường bao trên, không phải −6 V.])
Các giá trị 6 V và 4 V là cực trị đường bao của biểu thức liên tục. Với
10 mẫu mỗi chu kỳ sóng mang, đỉnh của các mẫu sóng mang có thể thấp hơn
đường bao. Vì vậy, khi đọc Scope cần nhận biết đường bao thay vì dùng một
mẫu đơn lẻ làm cực trị lý tưởng.

== Câu 7: phổ trước lọc ở Spectrum Analyzer2
#step(1, [Viết đầu ra Product2:])
$
  v_("FC") (t)=s_("FC") (t)sin(10000 pi t)
  =[5+sin(400 pi t)]sin^2(10000 pi t).
$
#step(2, [Dùng $sin^2 a=(1-cos 2a)/2$ và khai triển:])
$
  v_("FC") (t) & = 2.5+0.5 sin(400 pi t)-2.5 cos(20000 pi t) \
               & quad -0.5 sin(400 pi t)cos(20000 pi t).
$
$
  v_("FC") (t) & = 2.5+0.5 sin(400 pi t)-2.5 cos(20000 pi t) \
               & quad +0.25 sin(19600 pi t)-0.25 sin(20400 pi t).
$ <eq-fc-mixer>
#step(3, [Liệt kê các thành phần không âm:])
#figure(
  tab(
    (1fr, 0.8fr, 1.8fr),
    [*Tần số*],
    [*Biên độ*],
    [*Nguồn hình thành*],
    [0 Hz],
    [2,5],
    [Thành phần một chiều sau nhân sóng mang.],
    [200 Hz],
    [0,5],
    [Thành phần thông tin về băng gốc.],
    [9 800 Hz],
    [0,25],
    [$2f_c-f_m$.],
    [10 000 Hz],
    [2,5],
    [$2f_c$.],
    [10 200 Hz],
    [0,25],
    [$2f_c+f_m$.],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Năm thành phần của DSB-FC trước lọc giải điều chế],
) <tab-fc-mixer>
#spectrum(
  "fc_spectrum2",
  [Spectrum Analyzer của MATLAB Simulink tại đầu ra Product2 của DSB-FC; dữ liệu Simulink trước lọc],
)
Ở chế độ phổ hai phía, thành phần 200 Hz nằm gần 0 Hz và nhóm
9,8–10,2 kHz nằm quanh ±10 kHz. Nếu thang tần số rộng hoặc độ phân giải
phổ chưa đủ nhỏ, các vạch gần nhau có thể khó tách biệt. Việc đếm năm
thành phần trong @tab-fc-mixer dựa trên khai triển toán học, đã được kiểm
tra tại đúng các tần số bằng dữ liệu mô phỏng.
#note([Kết quả Câu 7], [Có *năm thành phần* khi kể cả một chiều: 0;
  200; 9 800; 10 000 và 10 200 Hz. Nếu chỉ đếm dao động, có bốn thành phần.])

== Câu 8: vai trò Digital Filter Design và tần số cắt
#step(1, [Giữ cấu hình đề bài: `Lowpass`, `FIR – Window Hamming`,
  `Fs = 50000`, `Fc = 300`, bậc `30`.])
#step(2, [Tần số cắt được nhập là 300 Hz, lớn hơn tần số thông tin 200 Hz
  và nhỏ hơn nhiều so với nhóm cao tần quanh 10 kHz.])
$ F_("cut")=300 " Hz", quad W_n=300/(50000/2)=0.012. $
#shot(
  "092441",
  [Giao diện Digital Filter Design với Lowpass Hamming bậc 30, Fs = 50 kHz, Fc = 300 Hz; cấu hình thu dùng cho DSB-FC và mô hình có nhiễu],
)

#step(3, [Lọc thông thấp giữ thành phần thông tin 200 Hz và thành phần
  một chiều; đồng thời làm suy giảm nhóm 9,8–10,2 kHz. Trong trường hợp
  lọc lý tưởng:])
$ z_("FC") (t)=2.5+0.5 sin(400 pi t). $ <eq-fc-baseband>
Đầu ra này vẫn có mức một chiều 2,5 V và biên độ thông tin bằng một nửa
ban đầu. Vì mô hình không có khối trừ một chiều hoặc khối bù độ lợi,
không thể kết luận đầu ra đã bằng đúng $m(t)$. Lọc thông thấp cũng không
có nhiệm vụ loại bỏ thành phần một chiều.

Với đúng hệ số bộ lọc đang lưu trong mô hình, $|H(200)|=0.988495$; biên độ thành
phần thông tin sau lọc khoảng $0.5 times 0.988495=0.494248$ V. Độ trễ
của bộ lọc đối xứng 31 hệ số là 15 mẫu, tương ứng 0,3 ms. Thông số
`Fc = 300` là tần số thiết kế được yêu cầu; đáp ứng thực tế tại 300 Hz
là khoảng −0,226379 dB, không được tự thay bằng −3 dB hoặc −6 dB.
#note([Kết quả Câu 8], [Digital Filter Design thực hiện lọc thông thấp
  để tách phần băng gốc khỏi nhóm quanh 10 kHz. Tần số cắt nhập theo đề
  là *300 Hz*; một chiều và hệ số biên độ của bộ thu vẫn còn ở đầu ra.])

#capture(
  "fc_scope2",
  [Ảnh chụp trực tiếp Scope2 của mô hình Simulink DSB-FC; đầu ra còn mức một chiều khoảng 2,5 V],
)

#spectrum(
  "fc_spectrum3",
  [Spectrum Analyzer3 sau bộ lọc thu DSB-FC; mức một chiều và thông tin 200 Hz còn ở băng gốc, nhóm quanh ±10 kHz suy giảm],
)

== Câu 9: thay đổi để có hệ số điều chế 0,5
#step(1, [Gọi $A_1$ là Amplitude của Sine Wave1 và $A_2$ là Amplitude
  của Sine Wave2; giữ Constant bằng 5:])
$ s(t)=A_2[5+A_1 sin(400 pi t)]sin(10000 pi t). $
$ V_("max")=A_2(5+A_1), quad V_("min")=A_2(5-A_1). $
#step(2, [Thay vào công thức hệ số điều chế:])
$
  mu=(A_2(5+A_1)-A_2(5-A_1))/(A_2(5+A_1)+A_2(5-A_1))
  =A_1/5.
$
Do đó, thay riêng biên độ Sine Wave2 chỉ đổi mức điện áp toàn bộ tín
hiệu, không đổi tỷ lệ điều chế. Muốn $mu=0.5$ cần $A_1=2.5$ V.
#step(3, [Chọn cấu hình thay đổi cả hai khối theo yêu cầu: Sine Wave1
  có Amplitude `2.5`, Sine Wave2 có Amplitude `2`. Giữ nguyên tần số,
  Bias, Phase và Sample time; Sine Wave3 vẫn có Amplitude `1`.])
$ s_(0.5) (t)=[10+5 sin(400 pi t)]sin(10000 pi t). $
#step(4, [Kiểm tra lại đường bao:])
$
  V_("max")=15 " V", quad V_("min")=5 " V", quad
  mu=(15-5)/(15+5)=0.5.
$
#note([Kết quả Câu 9], [Đặt Sine Wave1 = 2,5 V và Sine Wave2 = 2 V,
  giữ Constant = 5. Khi đó hệ số điều chế bằng *0,5*, đường bao không gấp.
  Nếu giữ Sine Wave2 bằng 1 V, hệ số điều chế vẫn bằng 0,5 nhưng đường bao
  có cực trị 7,5 V và 2,5 V.])

#capture(
  "fc_mu05_scope1",
  [Scope1 chụp trong Simulink sau khi đặt Sine Wave1 bằng 2,5 V và Sine Wave2 bằng 2 V],
)
#spectrum(
  "fc_mu05_spectrum1",
  [Spectrum Analyzer của MATLAB Simulink khi DSB-FC có hệ số điều chế 0,5; các tần số không đổi, mức hai biên tăng tương đối so với sóng mang],
)
