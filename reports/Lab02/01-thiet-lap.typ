#import "config.typ": *

= Mục tiêu và cơ sở thực hiện
Lab 02 khảo sát điều chế và giải điều chế biên độ qua bốn mô hình: AM hai biên
có sóng mang, AM hai biên triệt sóng mang, AM đơn biên và AM truyền qua kênh
có nhiễu. Nội dung thực hiện theo *Bài 2: Điều chế và giải điều chế AM* [1].

== Phạm vi và đối chiếu yêu cầu
#figure(
  tab(
    (1.1fr, 2.2fr, 0.5fr),
    [*Phần thực hành*],
    [*Nội dung giải quyết*],
    [*Số câu*],
    [DSB-FC],
    [Biểu thức, sơ đồ khối, đường bao, hệ số điều chế và bộ thu.],
    [9],
    [DSB-SC],
    [Dạng sóng, phổ, bộ lọc giải điều chế và tín hiệu khôi phục.],
    [6],
    [SSB],
    [Chọn biên thấp, thiết kế lọc và giải điều chế.],
    [5],
    [AM có nhiễu],
    [Loại AM, công suất tín hiệu, công suất nhiễu và SNR.],
    [4],
    [*Tổng cộng*],
    [*Giải theo thứ tự của giáo trình.*],
    [*24*],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Đối chiếu toàn bộ yêu cầu của Lab 02],
) <tab-coverage>
Phần DSB-SC của giáo trình có hai mục cùng mang tên “Câu 3”. Báo cáo ghi
*Câu 3a* cho phân tích phổ trước lọc và *Câu 3b* cho thiết kế bộ lọc, giữ
nguyên nội dung và thứ tự của hai yêu cầu.

Các ảnh thực hành được đối chiếu với bốn mô hình gốc và chạy lại trong
`MATLAB Simulink` R2025b. Ảnh bổ sung được chụp tại các khối Scope và
Spectrum Analyzer; sơ đồ được xuất từ mô hình. Hai trường hợp thay đổi
là hệ số điều chế DSB-FC bằng 0,5 và bộ lọc chọn LSB bậc 200.

Spectrum Analyzer hiển thị phổ hai phía theo dBm, tải tham chiếu 1 Ω,
RBW 50 Hz. Trục ngang Scope tính bằng giây, cộng mốc Offset ở góc dưới
bên trái; dạng bậc thang thể hiện các mẫu rời rạc. Từng chú thích chỉ rõ
vị trí đo và cấu hình được quan sát.

== Công thức theo giáo trình
Trong phần lý thuyết, giáo trình dùng sóng mang dạng cosine. Với $m(t)$ là
tín hiệu thông tin, $A_c$ là biên độ thành phần sóng mang và $f_c$ là tần số
sóng mang, tín hiệu DSB-FC có dạng [1, mục A.1.a]:
$ s_("FC") (t) = [A_c + m(t)] cos(2 pi f_c t). $ <eq-fc-lecture>
Tín hiệu DSB-SC được viết theo [1, mục A.1.b]:
$ s_("SC") (t) = A_c m(t) cos(2 pi f_c t). $ <eq-sc-lecture>
#block(sticky: true)[Với thông tin đơn âm $m(t)=A_m cos(2 pi f_m t)$,
  tín hiệu đơn biên theo [1, mục A.1.c] là:]
$
  s_("SSB") (t) = (A_c A_m)/2 cos[2 pi (f_c plus.minus f_m)t].
$ <eq-ssb-lecture>
Dấu cộng ứng với biên trên USB; dấu trừ ứng với biên dưới LSB. Thu kết hợp
thực hiện bằng phép nhân với dao động nội đồng bộ, sau đó lọc thông thấp
để giữ thành phần thông tin [1, mục A.2].

Các khối `Sine Wave` đặt Phase bằng `0` nên phát sine [3]. Biểu thức
thực hành dùng sine để khớp mô phỏng; đổi sang cosine tương đương đổi
pha, không đổi tần số, công suất hay hệ số điều chế. Biên độ phổ là độ
lớn dương; dấu trừ trong biểu thức thể hiện pha.

== Thông số và cách đọc kết quả
#figure(
  tab(
    (1fr, 0.75fr, 0.75fr, 0.9fr, 1.2fr),
    [*Mô hình*],
    [*$f_m$*],
    [*$f_c$*],
    [*$F_s$*],
    [*Thiết lập chính*],
    [DSB-FC],
    [200 Hz],
    [5 kHz],
    [50 kHz],
    [Constant = 5.],
    [DSB-SC],
    [1 kHz],
    [10 kHz],
    [100 kHz],
    [Không cộng một chiều.],
    [SSB],
    [1 kHz],
    [10 kHz],
    [100 kHz],
    [Chọn LSB tại 9 kHz.],
    [AM có nhiễu],
    [200 Hz],
    [5 kHz],
    [50 kHz],
    [AWGN: Variance = 1.],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Thông số nguồn của bốn phần thực hành],
)
Tất cả nguồn sine ban đầu có Amplitude bằng `1`, Bias bằng `0` và Phase
bằng `0`. Tần số nhập vào `Frequency (rad/sec)` được đổi theo
$omega=2 pi f$; thời gian lấy mẫu thỏa $T_s=1/F_s$. Câu thay đổi hệ số
điều chế DSB-FC có cấu hình biên độ riêng, được trình bày tại Câu 9.

Phổ hai phía biểu diễn một thành phần thực tại $f_0$ bằng cặp vạch
$-f_0$ và $+f_0$. Báo cáo đếm các tần số không âm, kể riêng thành phần
một chiều. Spectrum Analyzer dùng dBm; biên độ trong công thức và bảng tính bằng V.
Hai thang đo này biểu diễn hai đại lượng khác nhau.

Bộ lọc FIR Hamming bật `Scale Passband`. Các thông số được nhập trong
`Digital Filter Design` theo giáo trình. Đáp ứng hữu hạn được phân biệt
với mô hình lọc lý tưởng khi nhận xét tín hiệu sau thu.
