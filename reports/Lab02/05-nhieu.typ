#import "config.typ": *

= Giải điều chế tín hiệu AM có nhiễu
Thiết lập theo Hình 2.4: thông tin 1 V, 200 Hz; sóng mang 1 V, 5 kHz;
`Sample time = 1/50000`. AWGN Channel dùng `Mode = Variance`,
`Noise variance source = Parameter`, `Noise variance = 1`. Bộ lọc thu
là Lowpass Hamming, Fs = 50 kHz, Fc = 300 Hz, bậc 30 [1, tr. 5].
#capture(
  "noise_model",
  [Sơ đồ AM có nhiễu xuất trực tiếp từ Simulink; các nhánh đo công suất trước và sau AWGN],
) <fig-noise-model>

== Câu 1: xác định loại tín hiệu AM
#step(1, [Xét đầu vào AWGN Channel: thông tin và sóng mang được nhân
  trực tiếp tại Product1, không có nhánh cộng Constant.])
#step(2, [Biểu thức tín hiệu truyền là:])
$
  s(t)=sin(400 pi t)sin(10000 pi t)
  =0.5 cos(9600 pi t)-0.5 cos(10400 pi t).
$ <eq-noise-signal>
#step(3, [Hai thành phần dương là 4,8 kHz và 5,2 kHz; không có thành
  phần sóng mang độc lập ở 5 kHz.])
#note([Kết quả Câu 1], [Đây là *AM DSB-SC*, hai biên triệt sóng mang.
  Việc thêm AWGN Channel không làm mạch trở thành DSB-FC.])

#capture(
  "noise_scope1",
  [Scope1 chụp trực tiếp từ Simulink trước AWGN; nguồn thông tin, sóng mang và tín hiệu DSB-SC],
)
#spectrum(
  "noise_spectrum1",
  [Spectrum Analyzer của MATLAB Simulink trước AWGN; hai biên 4,8 kHz và 5,2 kHz của tín hiệu truyền],
)

== Câu 2: công suất tín hiệu AM
#step(1, [Dùng công suất trung bình bình phương, đúng với nhánh
  `Math Function: magnitude^2` rồi `Mean` của mô hình. Với tín hiệu điện
  áp, đây là giá trị trung bình đơn vị V²; khi quy ước tải 1 Ω, trị số
  công suất tính bằng W bằng chính giá trị đó.])
$ P_s=lim_(T arrow infinity) 1/T integral_0^T s^2(t) dif t. $
#step(2, [Đặt $a(t)=cos(9600 pi t)$, $b(t)=cos(10400 pi t)$ và dùng
  @eq-noise-signal:])
$ s^2(t)=0.25 a^2(t)+0.25 b^2(t)-0.5 a(t)b(t). $
#step(3, [Trung bình bình phương của mỗi cosine là $1/2$. Hai tần số
  khác nhau nên trung bình tích bằng 0 trên một số nguyên chu kỳ chung:])
$ overline(a^2)=overline(b^2)=1/2, quad overline(a b)=0. $
#step(4, [Thay vào công suất:])
$ P_s=0.25 times 1/2+0.25 times 1/2-0.5 times 0=0.25. $ <eq-noise-power>
Mỗi biên có công suất $0.5^2/2=0.125$; tổng hai biên bằng 0,25.
Không cộng thêm công suất sóng mang vì biểu thức không có hạng tử 5 kHz.

Để đối chiếu trong Simulink, nối tín hiệu sạch qua `Math Function`
đặt `magnitude^2`, sau đó qua `Mean` bật `Running mean` đến `Display1`.
Giá trị 0,25 trong ảnh phù hợp với công suất đã tính.
#note([Kết quả Câu 2], [Công suất tín hiệu chuẩn hóa là *0,25*;
  tương đương 0,25 W nếu tải quy ước 1 Ω. Nhánh đo tại Display1 phù hợp
  với giá trị này.])

== Câu 3: loại nhiễu và công suất nhiễu
#step(1, [Khối AWGN Channel cộng nhiễu trắng Gaussian vào đầu vào [4]:])
$ r(t)=s(t)+n(t). $
#shot(
  "170423",
  [Thông số AWGN Channel trong ảnh thực hành: Mode Variance và Noise variance bằng 1],
)
#step(2, [Nhiễu có trung bình bằng 0, phương sai bằng 1 theo thiết lập.
  Vì trung bình bằng 0, công suất bình phương trung bình bằng phương sai:])
$ P_n=E[n^2]=sigma_n^2+(E[n])^2=1+0=1. $ <eq-noise-variance>
Trong quy ước tín hiệu điện áp ở đây, phương sai là 1 V² và công suất
tương đương trên tải 1 Ω là 1 W. Đây là *nhiễu cộng, trắng, Gaussian*;
tham số Variance bằng 1 không có nghĩa SNR bằng 1 dB.
#step(3, [Phân biệt hai nhánh Display trong sơ đồ: Display1 nhận
  $|s|^2$ qua Mean1; Display2 nhận $|r|^2$ qua Mean2.])
#shot(
  "092604",
  [Hai giá trị Display trong bộ ảnh: 0,25 trước kênh và khoảng 1,249 sau kênh],
  width: 5cm,
) <fig-noise-display>
Do đó, 1,249 ở Display2 là công suất tín hiệu *cộng nhiễu*, không phải
riêng công suất nhiễu. Với nhiễu độc lập và trung bình bằng 0, công suất
tổng kỳ vọng là:
$ P_r=P_s+P_n=0.25+1=1.25. $ <eq-noise-total>
Giá trị khoảng 1,249 phù hợp với phép đo trên mẫu hữu hạn. Lấy hiệu
1,249 − 0,25 cho ước lượng khoảng 0,999, nhưng đây không phải số đo trực
tiếp riêng nhiễu; tích chéo giữa tín hiệu và nhiễu chưa chắc bằng 0 trên
một bản ghi hữu hạn.
#step(4, [Nếu cần đo riêng nhiễu bằng Simulink, dùng khối `Sum`
  đặt dấu `+-` để lấy $n(t)=r(t)-s(t)$. Nối đầu ra qua `Math Function`
  đặt `magnitude^2`, rồi qua `Mean` và `Display`. Với luồng mẫu vô hướng,
  bật `Running mean`, chọn `Elements as channels (sample based)` [5].])
#note([Kết quả Câu 3], [Nhiễu là *AWGN*, công suất lý thuyết chuẩn hóa
  $P_n=1$. Display2 đo $P_r$, không thay thế trực tiếp cho $P_n$.])

#spectrum(
  "noise_spectrum2",
  [Spectrum Analyzer của MATLAB Simulink tại ngõ ra AWGN Channel; hai biên thông tin nằm trên nền nhiễu],
)

== Câu 4: tính tỷ số tín hiệu trên nhiễu SNR
#step(1, [Tính SNR tại ngõ ra kênh, trước phép nhân giải điều chế,
  bằng tỷ số công suất tín hiệu sạch và công suất nhiễu:])
$ "SNR"=P_s/P_n=0.25/1=0.25. $
#step(2, [Đổi tỷ số công suất sang dB:])
$
  "SNR"_("dB")=10 log_10(P_s/P_n)
  =10 log_10(0.25)=-6.020600 " dB".
$ <eq-snr-final>
Hệ số ở đây là 10 vì SNR là tỷ số công suất, không phải tỷ số biên độ.
SNR âm cho biết công suất nhiễu lớn hơn công suất tín hiệu trong băng
lấy mẫu đang xét; điều đó không đồng nghĩa tín hiệu sau thu hoàn toàn
không còn thông tin.
#step(3, [Đối chiếu với hai nhánh Display: $P_s=0.25$ và công suất
  tổng nhận khoảng 1,249. Ước lượng công suất nhiễu bằng hiệu cho khoảng
  $1.249-0.25=0.999$, gần giá trị lý thuyết 1. Không lấy $P_s/P_r$ làm SNR.])
Tích chéo giữa tín hiệu và nhiễu có thể khác 0 trên một bản ghi hữu hạn,
nên hiệu hai Display chỉ là ước lượng. Kết quả SNR yêu cầu trong bài
được tính từ công suất tín hiệu và phương sai nhiễu đã cho.

Bộ lọc thông thấp làm giảm nhiễu ngoài dải và các ảnh trộn cao tần,
nhưng không loại được toàn bộ nhiễu cùng dải với thông tin 200 Hz.
Đầu ra trên Scope vẫn có dao động nhiễu quanh dạng sine. SNR trong
@eq-snr-final là SNR của kênh theo đúng hai công suất đã tính, không phải
SNR sau lọc; muốn đánh giá SNR sau lọc phải đo riêng tín hiệu và nhiễu
tại vị trí đó.
#note([Kết quả Câu 4], [SNR lý thuyết bằng *0,25*, tương đương
  *−6,020600 dB*. Display2 đo công suất tín hiệu cộng nhiễu;
  không dùng trực tiếp giá trị này làm mẫu số của SNR.])

#capture(
  "noise_scope2",
  [Scope2 chụp trực tiếp từ mô hình Simulink có AWGN; nguồn thông tin và đầu ra giải điều chế còn nhiễu],
)
#spectrum(
  "noise_spectrum3",
  [Spectrum Analyzer của MATLAB Simulink sau nhân thu có nhiễu; dữ liệu Product2 của mô hình Simulink],
)
#spectrum(
  "noise_spectrum4",
  [Spectrum Analyzer của MATLAB Simulink sau lọc thu; nhiễu ngoài dải suy giảm, nhiễu trong dải vẫn còn],
)
