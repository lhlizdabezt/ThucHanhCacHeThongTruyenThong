#import "config.typ": *
= Nội dung và điều kiện thực hành

Bài thực hành khảo sát điều chế tần số bằng khối `FM Modulator Passband` và giải điều chế bằng chuỗi đạo hàm, bình phương, lấy mẫu, lọc thông thấp, loại DC và căn chỉnh biên độ. Lời giải sử dụng các phương trình (1)-(6) của giáo trình *Bài 3: Điều chế và giải điều chế FM* [1].

Báo cáo do sinh viên Lương Hải Long, MSSV , lớp 24DTV_DKD2 thực hiện. Thời hạn nộp Lab 03: 23 giờ 59 phút ngày 20/10/2026.

#figure(
  tab(
    (3cm, 1fr, 3cm),
    [*Nội dung*],
    [*Yêu cầu của đề*],
    [*Vị trí lời giải*],
    [Điều chế, câu 1],
    [Phương trình đầu ra FM với đầu vào hình sin.],
    [Mục 2.1],
    [Điều chế, câu 2],
    [Phổ tại Spectrum Analyzer1.],
    [Mục 2.2],
    [Điều chế, câu 3],
    [Dạng sóng và tần số tức thời tại Scope.],
    [Mục 2.3],
    [Điều chế, câu 4],
    [Hoàn thiện chương trình MATLAB điều chế và các phép tính tích phân.],
    [Mục 2.4],
    [Giải điều chế, câu 1],
    [Thiết kế bộ lọc số.],
    [Mục 3.2],
    [Giải điều chế, câu 2],
    [Phổ sau lọc.],
    [Mục 3.3],
    [Giải điều chế, câu 3],
    [Tín hiệu sau giải điều chế.],
    [Mục 3.4],
    [Giải điều chế, câu 4],
    [Hoàn thiện chương trình MATLAB giải điều chế và vẽ bốn tín hiệu.],
    [Mục 3.5],
  ),
  kind: table,
  caption: [Đối chiếu tám câu hỏi với nội dung báo cáo.],
  supplement: [Bảng],
)

#figure(
  tab(
    (4cm, 1fr),
    [*Thông số*],
    [*Giá trị*],
    [Tín hiệu thông tin],
    [$m(t)=1 sin(2 pi dot 500 t)$ V.],
    [Sóng mang],
    [$V_c=1$ V; $f_c=5000$ Hz.],
    [Chu kỳ lấy mẫu],
    [$T_s=1/50000=20$ µs.],
    [Độ lệch tần số phần 1],
    [$Delta f=1000$ Hz; $k_f=1000$ Hz/V với $V_m=1$ V.],
    [Pha ban đầu],
    [0 rad.],
    [Thông số riêng của câu 4],
    [$k_f=2000$ Hz/V, tức $Delta f=2000$ Hz.],
    [Xung lấy mẫu],
    [Chu kỳ 20 µs; độ rộng 50%; sườn lên.],
  ),
  kind: table,
  caption: [Điều kiện mô phỏng và cách phân biệt hai độ nhạy tần số.],
  supplement: [Bảng],
)

Hai mô hình được cung cấp tương ứng với khâu phát và toàn bộ chuỗi thu. Ảnh thực hành được đối chiếu với tham số lưu trong mô hình; các ảnh bổ sung được xuất trực tiếp từ sơ đồ và Scope của MATLAB Simulink. Những ảnh đồ thị tạo bằng chương trình riêng không được dùng để thay thế ảnh Scope.

#shot(
  "080620",
  [Thông số điều chế: sóng mang 5 kHz, pha ban đầu 0 rad và độ lệch tần số 1 kHz.],
  width: 68%,
)

#shot(
  "075517",
  [Cấu hình Sine Wave: biên độ 1 V, tần số góc 2π × 500 rad/s và chu kỳ lấy mẫu 20 µs.],
  width: 48%,
)

Hai câu 4 trong giáo trình yêu cầu hoàn thiện chương trình MATLAB. Báo cáo trình bày đầy đủ hai chương trình đó, cách xác định các ô còn thiếu và hình dạng sóng xuất trực tiếp từ kết quả chạy từng chương trình. Các câu khảo sát sơ đồ, Scope và Spectrum Analyzer sử dụng mô hình MATLAB Simulink.
