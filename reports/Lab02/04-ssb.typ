#import "config.typ": *

= Điều chế và giải điều chế AM SSB
Theo Hình 2.3, điều chế SSB được tạo từ DSB-SC rồi lọc để chọn một biên.
Nguồn thông tin 1 V, 1 kHz; sóng mang 1 V, 10 kHz; `Sample time = 1/100000`.
Đề yêu cầu giữ tần số $f_c-f_m=9$ kHz. Bộ lọc giải điều chế phía sau là
Lowpass, Hamming, Fs = 100 kHz, Fc = 2 kHz, bậc 30 [1, tr. 4].
#capture(
  "ssb_original_model",
  [Sơ đồ SSB xuất từ mô hình Simulink với bộ lọc chọn biên ban đầu],
) <fig-ssb-model>

== Câu 1: tín hiệu tại Scope1
#step(1, [Scope1 nhận bốn nhánh: thông tin, sóng mang, đầu ra
  Product1 trước chọn biên và đầu ra Digital Filter Design1 sau chọn biên.])
#step(2, [Vì nguồn và phép nhân giống phần DSB-SC, các biểu thức là:])
$ m(t)=sin(2000 pi t), quad c(t)=sin(20000 pi t), $
$ u_("DSB") (t)=1/2 cos(18000 pi t)-1/2 cos(22000 pi t). $ <eq-ssb-input>
#step(3, [Các dạng sóng tại vị trí này trùng với @fig-sc-scope1:
  thông tin có chu kỳ 1 ms, sóng mang có chu kỳ 0,1 ms và tín hiệu tích
  có đảo pha khi thông tin đổi dấu.])
Tại Scope1, nhánh Product1 vẫn là DSB-SC; nhánh thứ tư, màu xanh lá,
cho biết kết quả sau bộ lọc chọn biên. Tên mô hình SSB không có nghĩa
mọi vị trí trong mạch đều đã là tín hiệu đơn biên.

#capture(
  "ssb_original_scope1",
  [Scope1 chụp trực tiếp từ Simulink; thông tin, sóng mang, Product1 và nhánh xanh lá sau bộ lọc chọn biên ban đầu],
)

== Câu 2: phổ tại Spectrum Analyzer1
#step(1, [Spectrum Analyzer1 được nối trước Digital Filter Design1,
  nên phổ được xác định từ @eq-ssb-input.])
#step(2, [Có hai thành phần dương: 9 kHz và 11 kHz, mỗi thành phần
  biên độ 0,5 V; không có thành phần riêng tại 10 kHz.])
#spectrum(
  "ssb_original_spectrum1",
  [Spectrum Analyzer của MATLAB Simulink trước chọn biên SSB; dữ liệu tại đầu ra Product1],
)
Kết quả này giống phổ DSB-SC trong @fig-sc-spectrum. Khi hiển thị hai
phía, xuất hiện hai cặp đỉnh đối xứng quanh 0 Hz. Bộ lọc chọn biên ở câu
tiếp theo phải giữ cặp tại ±9 kHz và làm suy giảm cặp tại ±11 kHz.

== Câu 3: thiết kế lọc giữ tần số fc − fm
#step(1, [Chọn Lowpass vì tần số cần giữ 9 kHz thấp hơn tần số cần
  loại 11 kHz. Đặt tần số thiết kế ở giữa hai biên, 10 kHz.])
#step(2, [Kiểm tra cấu hình trong ảnh và mô hình gốc: Fs = 100 kHz,
  Fc = 9,1 kHz, Hamming, bậc 30.])
#shot(
  "170224",
  [Cấu hình chọn biên đang lưu: thông thấp Hamming bậc 30, Fc = 9,1 kHz],
)
Tính bằng đúng hệ số đang lưu cho $|H(9000)|=0.514330$ và
$|H(11000)|=0.214744$. Hai thành phần sau lọc có biên độ lần lượt
0,257165 V và 0,107372 V. Như vậy, cấu hình này làm giảm biên cao nhưng
chưa tạo được tín hiệu gần đơn biên: biên 11 kHz còn khoảng 41,75% so
với biên 9 kHz. Chênh lệch biên độ hai biên chỉ khoảng 7,586406 dB.
#spectrum(
  "ssb_original_spectrum2",
  [Spectrum Analyzer của MATLAB Simulink sau chọn biên ban đầu; biên 11 kHz vẫn hiện diện],
)
#step(3, [Giữ phương pháp FIR Hamming đã học, tăng bậc để vùng chuyển
  tiếp nằm giữa 9 và 11 kHz. Chọn cấu hình sau và chạy kiểm tra:])
#figure(
  tab(
    (1fr, 1.8fr),
    [*Thông số*],
    [*Bộ lọc chọn LSB đề xuất*],
    [Dạng đáp ứng],
    [Lowpass],
    [Phương pháp],
    [FIR – Window Hamming],
    [Fs],
    [100 000 Hz],
    [Fc],
    [10 000 Hz],
    [Bậc lọc],
    [200, tương ứng 201 hệ số],
    [Chuẩn hóa],
    [Scale Passband: bật],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Cấu hình lọc chọn LSB được kiểm tra bổ sung bằng MATLAB Simulink],
) <tab-ssb-filter>
Giáo trình để trống bậc và tần số cắt của bộ lọc chọn biên; cấu hình ở
@tab-ssb-filter là lựa chọn thiết kế để hoàn thành yêu cầu giữ 9 kHz.
Trong `Digital Filter Design1`, chọn Lowpass, FIR theo cửa sổ Hamming,
nhập bậc 200, Fs = 100 000 Hz, Fc = 10 000 Hz và bật Scale Passband.
Bộ lọc giải điều chế `Digital Filter Design2` vẫn giữ bậc 30, Fc = 2 kHz
theo đề; hai bộ lọc có nhiệm vụ khác nhau.
#capture(
  "ssb_lsb_model",
  [Mô hình Simulink sau khi thay hệ số bộ lọc chọn biên bằng FIR Hamming bậc 200, Fc = 10 kHz; bộ lọc thu giữ nguyên],
)
#spectrum(
  "ssb_lsb_spectrum2",
  [Spectrum Analyzer của MATLAB Simulink sau bộ lọc chọn LSB bổ sung; hai vạch ±9 kHz chiếm ưu thế],
) <fig-ssb-selected>
#capture(
  "ssb_lsb_scope1",
  [Scope1 của cấu hình chọn LSB bậc 200; nhánh xanh lá sau bộ lọc thể hiện dao động 9 kHz còn lại],
)

#step(4, [Đọc đáp ứng tại hai tần số của tín hiệu:])
#figure(
  tab(
    (0.8fr, 1.1fr, 1.1fr, 1.2fr),
    [*Tần số*],
    [*$abs(H)$*],
    [*Độ lợi (dB)*],
    [*Biên độ sau lọc*],
    [9 kHz],
    [1,002545],
    [+0,022077],
    [0,501272 V],
    [11 kHz],
    [0,002123],
    [−53,461451],
    [0,001061 V],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Kiểm tra số của bộ lọc LSB bậc 200],
) <tab-ssb-gain>
#step(5, [Mức chênh lệch biên độ giữa biên cần giữ và biên cần loại là:])
$ D=20 log_10 (0.501272455/0.001061445) approx 53.483527 " dB". $
Ảnh @fig-ssb-selected cho phổ sau bộ lọc chọn LSB. Hai vị trí tiếp theo
là đầu ra Product2 và đầu ra bộ lọc thu.
Trong mô hình chọn LSB lý tưởng, biểu thức truyền đi còn:
$ s_("LSB") (t)=0.5 cos(18000 pi t). $ <eq-lsb-ideal>
Với FIR thực, thành phần 9 kHz có biên độ gần 0,5 V, còn 11 kHz là phần
dư rất nhỏ. Việc tăng bậc có đánh đổi: bộ lọc cần nhiều hệ số hơn và có
độ trễ 100 mẫu, tương ứng 1 ms. Đáp ứng hữu hạn không được mô tả như
một phép triệt tuyệt đối.
#note([Kết quả Câu 3], [Chọn Lowpass, Hamming, Fs = 100 kHz,
  Fc = 10 kHz, bậc 200. Dữ liệu mô phỏng cho biên 9 kHz khoảng
  0,501272 V và biên 11 kHz khoảng 0,001061 V; mức phân tách khoảng
  *53,48 dB*.])

== Câu 4: tín hiệu tại Scope2
#step(1, [Nhân tín hiệu LSB lý tưởng với dao động nội cùng nguồn
  $sin(20000 pi t)$:])
$ v_("LSB") (t)=0.5 cos(18000 pi t)sin(20000 pi t). $
#step(2, [Dùng công thức $sin a cos b=[sin(a+b)+sin(a-b)]/2$:])
$ v_("LSB") (t)=0.25 sin(38000 pi t)+0.25 sin(2000 pi t). $ <eq-lsb-mixer>
#step(3, [Sau lọc thông thấp lý tưởng, giữ 1 kHz:])
$ z_("LSB, lý tưởng") (t)=0.25 sin(2000 pi t). $
#step(4, [So sánh với mô phỏng hữu hạn: tín hiệu sau thu có thành phần
  chính 1 kHz, biên độ khoảng 0,234903 V.])
Biên độ gần một phần tư là kết quả của hai bước: chọn một trong hai
biên DSB-SC, sau đó nhân thu kết hợp. Bộ lọc thu có độ lợi 0,939214 tại
1 kHz nên đầu ra tiếp tục suy giảm nhẹ. Phần dư của bộ lọc chọn biên cũng
được tính trong kết quả 0,234903 V, thay vì giả sử nó bằng 0.

Bộ lọc chọn biên gây trễ 1 ms; bộ lọc thu gây trễ 0,15 ms. Với các tần
số đơn âm đang xét, 1 ms bằng đúng một chu kỳ thông tin; phần dịch pha
thấy rõ trên Scope2 tương ứng 0,15 ms còn lại. Không bù biên độ hay dịch
đường thời gian trong hình để làm hai tín hiệu trùng nhau.

#capture(
  "ssb_original_scope2",
  [Scope2 chụp trực tiếp trong Simulink với bộ lọc chọn biên ban đầu bậc 30, Fc = 9,1 kHz],
)
#capture(
  "ssb_lsb_scope2",
  [Scope2 chụp trực tiếp trong Simulink với bộ lọc chọn LSB bậc 200, Fc = 10 kHz; so sánh với nguồn thông tin],
)
Hai ảnh Scope2 tương ứng hai cấu hình chọn biên khác nhau. Các kết quả
biên độ 0,234903 V ở trên thuộc cấu hình bậc 200; không dùng ảnh của
cấu hình ban đầu để xác nhận kết quả này.

== Câu 5: phổ tại Spectrum Analyzer3 và Spectrum Analyzer4
#step(1, [Spectrum Analyzer3 quan sát sau Product2, trước lọc thu.
  Với LSB lý tưởng, @eq-lsb-mixer cho hai thành phần 1 kHz và 19 kHz,
  cùng biên độ 0,25 V.])
#step(2, [Spectrum Analyzer4 quan sát sau lọc thu. Lọc lý tưởng chỉ
  giữ 1 kHz; bộ lọc FIR thực vẫn có phần dư cao tần.])
#figure(
  tab(
    (0.9fr, 1.6fr),
    [*Tần số*],
    [*Biên độ sau lọc thu, mô phỏng*],
    [1 kHz],
    [0,234903 V],
    [19 kHz],
    [0,000278 V],
    [21 kHz],
    [0,00000203 V],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Các thành phần đầu ra của cấu hình LSB hữu hạn],
)
Vạch 21 kHz là phần dư của biên 11 kHz chưa bị triệt hoàn toàn. Các
biên độ sau thu trong bảng được tính từ đáp ứng của cấu hình LSB bậc 200.
#note([Kết quả Câu 5], [Trong trường hợp LSB lý tưởng, trước lọc thu có
  1 kHz và 19 kHz; sau lọc thu còn 1 kHz. Mô phỏng FIR xác nhận 1 kHz
  chiếm ưu thế, đồng thời định lượng rõ các phần dư cao tần.])

#spectrum(
  "ssb_lsb_spectrum3",
  [Spectrum Analyzer của MATLAB Simulink trước lọc thu LSB; các nhóm tại ±1 kHz và ±19 kHz],
)
#spectrum(
  "ssb_lsb_spectrum4",
  [Spectrum Analyzer của MATLAB Simulink sau lọc thu LSB; thông tin 1 kHz được giữ, các ảnh trộn cao tần suy giảm],
)
