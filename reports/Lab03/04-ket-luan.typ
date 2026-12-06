#import "config.typ": *
= Tổng hợp kết quả và nhận xét

#figure(
  tab(
    (4cm, 1fr),
    [*Nội dung*],
    [*Kết quả*],
    [Điều chế với độ lệch 1 kHz],
    [Tần số tức thời 4-6 kHz, biên độ không đổi; khoảng cách vạch phổ 500 Hz.],
    [Câu 4 với độ lệch 2 kHz],
    [Tần số tức thời 3-7 kHz; cùng tín hiệu thông tin 500 Hz.],
    [Nguyên lý giải điều chế],
    [Đạo hàm, bình phương, lọc thông thấp, trừ DC và căn chỉnh biên độ.],
    [Bộ lọc được kiểm tra],
    [FIR Hamming bậc 330, tần số cắt 750 Hz, tần số lấy mẫu 50 kHz.],
    [Độ trễ riêng của FIR],
    [165 mẫu, tương ứng 3,3 ms.],
    [Tín hiệu khôi phục],
    [Thành phần cơ bản 500 Hz; biên độ được chuẩn hóa 1 V; còn trễ và méo dư.],
  ),
  kind: table,
  caption: [Các kết quả chính của Lab 03.],
  supplement: [Bảng],
)

Thông tin trong FM được thể hiện bằng nhịp dao động cao tần. Sau phép đạo hàm và bình phương, thông tin xuất hiện ở thành phần 500 Hz; DC, thành phần 1.000 Hz và cao tần cần được xử lý riêng. Việc đọc đúng vị trí Spectrum Analyzer2 trước khâu trừ DC giúp giải thích vì sao phổ sau lọc vẫn có đỉnh ở 0 Hz.

Ảnh thực hành ghi lại các cấu hình thử khác nhau. Bộ lọc, hệ số căn chỉnh và cách hiện thực đạo hàm phải được đối chiếu theo cùng một lần chạy. Bản dùng sai phân giảm sự phụ thuộc của phép đạo hàm vào bước solver, nhưng vẫn là phép gần đúng rời rạc. Báo cáo do đó phân biệt phương trình liên tục, kết quả mô hình được cung cấp và bản kiểm tra đã căn chỉnh.

#pagebreak(weak: true)
== Tài liệu tham khảo

#block[
  #set par(first-line-indent: 0pt)
  [1] Ngô Minh Nghĩa, “Bài 3: Điều chế và giải điều chế FM,” Giáo trình thực hành Các hệ thống truyền thông, Bộ môn Viễn thông và Mạng, Khoa Điện tử - Viễn thông, Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM, 2026, tr. 1-6.

  [2] Khoa Điện tử - Viễn thông, “Hướng dẫn về khóa luận tốt nghiệp và đồ án (seminar) tốt nghiệp,” Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM, bản cập nhật 2023, mục I: Cách thức trình bày.

  [3] MathWorks, #link("https://www.mathworks.com/help/signal/ref/butter.html")[Tài liệu hàm butter: thiết kế bộ lọc Butterworth và lưu ý về ổn định số], truy cập ngày 14/10/2026.

  [4] MathWorks, #link("https://www.mathworks.com/help/matlab/ref/trapz.html")[Tài liệu hàm trapz: tích phân số theo quy tắc hình thang], truy cập ngày 14/10/2026.

  [5] MathWorks, #link("https://www.mathworks.com/help/matlab/ref/gradient.html")[Tài liệu hàm gradient: tính đạo hàm số], truy cập ngày 14/10/2026.
]
