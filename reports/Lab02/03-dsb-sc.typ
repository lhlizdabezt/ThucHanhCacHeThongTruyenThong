#import "config.typ": *

= Điều chế và giải điều chế AM DSB-SC
Theo Hình 2.2 của giáo trình, đặt thông tin 1 V, 1 kHz; sóng mang 1 V,
10 kHz; thời gian lấy mẫu `1/100000`. Mạch không có nhánh cộng Constant
trước Product1 [1, tr. 3].
#capture(
  "sc_model",
  [Sơ đồ DSB-SC xuất trực tiếp từ mô hình Simulink],
) <fig-sc-model>

== Câu 1: biểu thức và các thành phần tần số
#step(1, [Theo các nguồn sine Phase bằng 0:])
$ m(t)=sin(2000 pi t), quad c(t)=sin(20000 pi t). $
#step(2, [Product1 tạo tích hai tín hiệu:])
$ s_("SC") (t)=sin(2000 pi t)sin(20000 pi t). $
#step(3, [Áp dụng tích thành tổng:])
$ s_("SC") (t)=1/2 cos(18000 pi t)-1/2 cos(22000 pi t). $ <eq-sc-time>
#step(4, [Xác định tần số của hai hạng tử:])
$
  f_("LSB")=f_c-f_m=9000 " Hz", quad
  f_("USB")=f_c+f_m=11000 " Hz".
$
#note([Kết quả Câu 1], [Có *hai thành phần dao động*: 9 kHz và 11 kHz,
  mỗi thành phần có biên độ 0,5 V. Không có hạng tử riêng ở 10 kHz;
  vì vậy đây là điều chế hai biên triệt sóng mang.])

== Câu 2: tín hiệu tại Scope1 và Spectrum Analyzer1
#step(1, [Đưa thông tin, sóng mang và đầu ra Product1 vào ba ngõ Scope1;
  đầu ra Product1 đồng thời nối Spectrum Analyzer1.])
#step(2, [Quan sát khoảng 4 ms: có bốn chu kỳ thông tin, mỗi chu kỳ
  thông tin chứa 10 chu kỳ sóng mang.])
Biên độ sóng cao tần biến thiên theo độ lớn của thông tin. Khi thông tin
đổi dấu, tín hiệu tích đổi dấu, tương ứng đảo pha sóng cao tần. Do đó,
đường bao độ lớn không giữ được dấu của $m(t)$; cần thu kết hợp để
khôi phục đúng tín hiệu thông tin.
#step(3, [Đọc phổ: hai tần số dương 9 kHz và 11 kHz, có hai tần số
  âm đối xứng nếu hiển thị phổ hai phía.])
#spectrum(
  "sc_spectrum1",
  [Spectrum Analyzer của MATLAB Simulink tại đầu ra điều chế DSB-SC; hai biên 9 kHz và 11 kHz],
) <fig-sc-spectrum>
Ảnh và @eq-sc-time thống nhất về vị trí các biên. Bốn đỉnh trong phổ
hai phía biểu diễn hai thành phần thực; không đếm chúng thành bốn nguồn
tần số độc lập.

#capture(
  "sc_scope1",
  [Ảnh chụp trực tiếp Scope1 của mô hình Simulink DSB-SC; thông tin, sóng mang và đầu ra Product1],
) <fig-sc-scope1>

== Câu 3a: phổ trước bộ lọc giải điều chế
#step(1, [Sine Wave3 phát dao động nội $sin(20000 pi t)$, cùng biên độ
  1, tần số 10 kHz, pha 0 và thời gian lấy mẫu với Sine Wave2.])
#step(2, [Đầu ra Product2 là:])
$
  v_("SC") (t)=s_("SC") (t)sin(20000 pi t)
  =sin(2000 pi t)sin^2(20000 pi t).
$
#step(3, [Khai triển theo $sin^2 a=(1-cos 2a)/2$:])
$
  v_("SC") (t)=0.5 sin(2000 pi t)
  +0.25 sin(38000 pi t)-0.25 sin(42000 pi t).
$ <eq-sc-mixer>
#figure(
  tab(
    (1fr, 1fr, 1.2fr),
    [*Thành phần*],
    [*Tần số*],
    [*Biên độ*],
    [Băng gốc],
    [$f_m=1000$ Hz],
    [0,5 V],
    [Ảnh trộn thấp],
    [$2f_c-f_m=19000$ Hz],
    [0,25 V],
    [Ảnh trộn cao],
    [$2f_c+f_m=21000$ Hz],
    [0,25 V],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Ba thành phần DSB-SC trước lọc giải điều chế],
)
#spectrum(
  "sc_spectrum2",
  [Spectrum Analyzer của MATLAB Simulink trước lọc DSB-SC; các cặp vạch tại ±1, ±19 và ±21 kHz],
)
#note([Kết quả Câu 3a], [Tín hiệu trước bộ lọc có *ba thành phần*:
  1 kHz, 19 kHz và 21 kHz. Không có thành phần một chiều trong biểu thức
  lý tưởng của mạch DSB-SC này.])

== Câu 3b: thiết kế bộ lọc giải điều chế
#step(1, [Để giữ 1 kHz và giảm 19 kHz, 21 kHz, chọn bộ lọc thông thấp.
  Tần số lấy mẫu của bộ lọc phải trùng $F_s=100000$ Hz của tín hiệu.])
#step(2, [Chọn cấu hình Hamming phù hợp và trùng với bộ lọc đang lưu
  trong mô hình được cung cấp:])
#figure(
  tab(
    (1fr, 1.8fr),
    [*Thông số*],
    [*Giá trị chọn*],
    [Dạng đáp ứng],
    [Lowpass],
    [Phương pháp],
    [FIR – Window Hamming],
    [Fs],
    [100 000 Hz],
    [Fc],
    [2 000 Hz],
    [Bậc lọc],
    [30, tương ứng 31 hệ số],
    [Chuẩn hóa],
    [Scale Passband: bật],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Thiết kế bộ lọc thu DSB-SC],
)
#step(3, [Kiểm tra tỷ số tần số cắt với tần số Nyquist:])
$ W_n=2000/(100000/2)=0.04. $
Trong `Digital Filter Design`, chọn FIR theo cửa sổ Hamming và nhập
các giá trị trong bảng; không dùng giá trị chuẩn hóa thay cho trường Fc tính bằng Hz.
#shot(
  "170220",
  [Giao diện bộ lọc thu FIR Hamming bậc 30, Fs = 100 kHz, Fc = 2 kHz; cùng cấu hình thu DSB-SC và SSB],
)
#step(4, [Kiểm tra độ lợi tại các tần số cần giữ hoặc loại:])
#figure(
  tab(
    (0.8fr, 1fr, 1fr),
    [*Tần số*],
    [*$abs(H)$*],
    [*Độ lợi (dB)*],
    [1 kHz],
    [0,939214],
    [−0,544706],
    [19 kHz],
    [0,001110],
    [−59,097407],
    [21 kHz],
    [0,003819],
    [−48,362019],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Độ lợi của bộ lọc DSB-SC tại ba thành phần đầu vào],
) <tab-sc-gain>
Tần số thông tin được giữ tốt hơn hai thành phần cao tần. Do bậc lọc hữu
hạn, độ lợi tại 19 và 21 kHz rất nhỏ nhưng không bằng 0. Đáp ứng tại
2 kHz cũng được tính từ hệ số, không suy ra chỉ từ tên thông số Fc.

== Câu 4: các thành phần sau lọc ở Spectrum Analyzer3
#step(1, [Với bộ lọc thông thấp lý tưởng, loại hai hạng tử cao tần trong
  @eq-sc-mixer, còn:])
$ z_("SC, lý tưởng") (t)=0.5 sin(2000 pi t). $
#step(2, [Với bộ lọc thực, biên độ từng thành phần bằng biên độ trước lọc
  nhân với độ lớn đáp ứng tại đúng tần số đó:])
#figure(
  tab(
    (0.8fr, 1.3fr, 1.3fr),
    [*Tần số*],
    [*Trước lọc (V)*],
    [*Sau lọc (V)*],
    [1 kHz],
    [0,5],
    [0,469607],
    [19 kHz],
    [0,25],
    [0,000277],
    [21 kHz],
    [0,25],
    [0,000955],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Biên độ sau lọc DSB-SC, tính từ đáp ứng bộ lọc của mô hình],
) <tab-sc-output>
#spectrum(
  "sc_spectrum3",
  [Spectrum Analyzer của MATLAB Simulink sau lọc DSB-SC; băng gốc 1 kHz và phần dư cao tần],
)
#note([Kết quả Câu 4], [Theo mô hình lọc lý tưởng, đầu ra có *một thành
  phần thông tin tại 1 kHz*. Với FIR bậc 30 thực tế, vẫn còn phần dư ở
  19 kHz và 21 kHz; về toán học chưa thể nói hai thành phần này bị triệt
  hoàn toàn. Ảnh phổ và số liệu mô phỏng đều phù hợp với nhận xét đó.])

== Câu 5: tín hiệu tại Scope2 và nhận xét
#step(1, [Đưa $m(t)$ vào ngõ thứ nhất và tín hiệu sau lọc vào ngõ thứ
  hai của Scope2. Dùng cùng khoảng thời gian để so sánh.])
#capture(
  "sc_scope2",
  [Ảnh chụp trực tiếp Scope2 của mô hình Simulink DSB-SC; thông tin và đầu ra thu],
)
#step(2, [So sánh chu kỳ: cả hai tín hiệu đều có chu kỳ 1 ms, tức
  thông tin 1 kHz đã được đưa về băng gốc.])
#step(3, [So sánh biên độ: ngõ vào có biên độ 1 V; ngõ ra khoảng
  0,469607 V. Hệ số một nửa xuất hiện do phép nhân thu; suy giảm bổ sung
  là độ lợi $|H(1000)|=0.939214$ của bộ lọc.])
#step(4, [So sánh thời gian: bộ lọc đối xứng 31 hệ số gây trễ 15 mẫu,
  tương ứng 0,15 ms ở Fs = 100 kHz. Vì vậy không dùng việc hai đường
  chưa trùng pha để kết luận thu sai tần số.])
Đầu ra khôi phục đúng tần số và dạng sine chủ yếu của thông tin. Để trùng
biên độ với tín hiệu gốc cần bù độ lợi; để chồng hai dạng sóng khi đối chiếu
cần tính đến độ trễ. Mô hình đề bài chưa có khối bù biên độ, nên báo cáo
giữ nguyên giá trị đầu ra thực tế.
