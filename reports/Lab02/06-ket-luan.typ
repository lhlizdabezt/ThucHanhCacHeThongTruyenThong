#import "config.typ": *

= Tổng hợp kết quả
#figure(
  tab(
    (1fr, 2.8fr),
    [*Nội dung*],
    [*Kết quả chính*],
    [DSB-FC ban đầu],
    [Ba thành phần 4,8; 5 và 5,2 kHz. Constant = 5;
      đường bao 6 V và 4 V; hệ số điều chế 0,2.],
    [Thu DSB-FC],
    [Trước lọc có 0; 200; 9 800; 10 000; 10 200 Hz.
      Lọc thu Fc = 300 Hz; đầu ra vẫn có một chiều.],
    [DSB-FC, μ = 0,5],
    [Sine Wave1 = 2,5 V; Sine Wave2 = 2 V.
      Đường bao 15 V và 5 V.],
    [DSB-SC],
    [Hai biên 9 kHz và 11 kHz. Sau nhân thu có
      1 kHz, 19 kHz, 21 kHz.],
    [Thu DSB-SC],
    [Hamming bậc 30, Fc = 2 kHz, Fs = 100 kHz.
      Biên độ thông tin sau lọc khoảng 0,469607 V.],
    [Chọn LSB],
    [Hamming bậc 200, Fc = 10 kHz, Fs = 100 kHz.
      Biên 9 kHz lớn hơn biên dư 11 kHz khoảng 53,48 dB.],
    [Thu LSB],
    [Thông tin 1 kHz chiếm ưu thế; biên độ khoảng
      0,234903 V, còn phần dư cao tần rất nhỏ.],
    [AM có nhiễu],
    [Mạch là DSB-SC; công suất chuẩn hóa tín hiệu
      0,25, nhiễu 1; SNR lý thuyết −6,020600 dB.],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Tổng hợp các kết quả của Lab 02],
)

== Nhận xét kỹ thuật
Phép nhân thu kết hợp đưa thông tin về băng gốc và đồng thời sinh các
thành phần quanh hai lần tần số sóng mang. Bộ lọc thu có nhiệm vụ giữ
phần băng gốc. Tín hiệu khôi phục đúng tần số không nhất thiết trùng
biên độ hoặc thời điểm với nguồn thông tin, do hệ số của phép nhân và
đáp ứng của bộ lọc.

Trong DSB-FC, cần xét mức không đổi ở đầu vào Product1 khi xác định
biên độ sóng mang và hệ số điều chế. Trong SSB, cần kiểm tra trực tiếp
hai biên trước khi kết luận đã chọn được một biên. Với nhiễu, cần phân
biệt công suất tín hiệu, công suất nhiễu và công suất tổng tại ngõ ra kênh.

== Đối chiếu kết quả mô phỏng
Bốn mô hình gốc đã được chạy lại với các nguồn sine, hệ số lọc và cấu
hình AWGN được đọc từ mô hình. Công thức và dữ liệu mô phỏng thống nhất
về các tần số thành phần và biên độ trước lọc. Bộ lọc thu giữ cấu hình
Hamming của giáo trình; bộ lọc chọn LSB được kiểm tra bằng cấu hình bậc 200.

= Tài liệu tham khảo
[1] Khoa Điện tử - Viễn thông, Bộ môn Viễn thông và Mạng, Trường Đại học
Khoa học Tự nhiên, ĐHQG-HCM, “Bài 2: Điều chế và giải điều chế AM,”
_Giáo trình thực hành Các hệ thống truyền thông_, 2026, mục A và tr. 2–5.

[2] Khoa Điện tử - Viễn thông, Trường Đại học Khoa học Tự nhiên,
“Hướng dẫn về khóa luận tốt nghiệp và đồ án (seminar) tốt nghiệp,”
mục I: Cách thức trình bày; tài liệu hướng dẫn được cung cấp.

[3] MathWorks, “Sine Wave,” tài liệu khối nguồn Simulink.
#link("https://www.mathworks.com/help/simulink/slref/sinewave.html")[Thông số và biểu thức nguồn sine].
Truy cập ngày 07/10/2026.

[4] MathWorks, “AWGN Channel,” tài liệu Communications Toolbox.
#link("https://www.mathworks.com/help/comm/ref/awgnchannel.htm")[Thiết lập phương sai nhiễu].
Truy cập ngày 07/10/2026.

[5] MathWorks, “Mean,” tài liệu DSP System Toolbox.
#link("https://www.mathworks.com/help/dsp/ref/mean.html")[Trung bình tích lũy theo thời gian].
Truy cập ngày 07/10/2026.
