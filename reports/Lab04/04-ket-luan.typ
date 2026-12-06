#import "config.typ": *
= Tổng hợp kết quả và kết luận

== Kết quả định lượng chính
#figure(
  tab(
    (4.0cm, 1fr, 1fr),
    [*Cấu hình*],
    [*Tốc độ bit*],
    [*Thời gian bit*],
    [PCM 8 bit, 8.000 mẫu/s],
    [64 kbit/s],
    [15,625 µs],
    [PCM 5 bit, 64.000 mẫu/s],
    [320 kbit/s],
    [3,125 µs],
    [TDM 2 luồng, 5 bit],
    [80 kbit/s],
    [12,5 µs],
    [TDM 3 luồng, 5 bit],
    [120 kbit/s],
    [≈ 8,333 µs],
  ),
  kind: table,
  caption: [Tốc độ và thời gian bit; các giá trị Probe khớp với nhịp nối tiếp tương ứng.],
  supplement: [Bảng],
)

#figure(
  tab(
    (2.7cm, 1fr, 1fr),
    [*Cấu hình TDM*],
    [*Hai luồng*],
    [*Ba luồng*],
    [Tần số nguồn],
    [3.000; 2.000 Hz],
    [3.000; 2.000; 1.000 Hz],
    [Số bit/mẫu],
    [5],
    [5],
    [Số bit/khung],
    [10],
    [15],
    [Chu kỳ khung],
    [125 µs],
    [125 µs],
    [Thời gian khe],
    [62,5 µs],
    [≈ 41,667 µs],
    [Buffer],
    [10 phần tử],
    [15 phần tử],
    [Nhóm chỉ số],
    [1–5; 6–10],
    [1–5; 6–10; 11–15],
  ),
  kind: table,
  caption: [Đối chiếu hai cấu hình TDM đúng giáo trình mới.],
  supplement: [Bảng],
)

== Đối chiếu yêu cầu thực hành
#figure(
  tab(
    (2.2cm, 1fr),
    [*Câu hỏi*],
    [*Kết quả đã trình bày và kiểm tra*],
    [Phần 1, câu 1],
    [Chức năng lấy và giữ mẫu; chuyển nhịp dữ liệu 8 kHz.],
    [Phần 1, câu 2],
    [−0,4 V không dấu: mã 76; từ mã 01001100.],
    [Phần 1, câu 3],
    [0,3 V không dấu: mã 166; từ mã 10100110.],
    [Phần 1, câu 4],
    [Có dấu: −52 và 38; giải thích từ bù hai và quy ước bit dấu.],
    [Phần 1, câu 5],
    [Sin 3.000 Hz, 32 mức; Scope và tốc độ 320 kbit/s.],
    [Phần 1, câu 6],
    [Scope2, Scope3; chu kỳ bit tại Probe bằng 3,125 µs.],
    [Phần 2, câu 1],
    [Nối hai vector từ mã; Buffer và Selector khớp khung 10 bit.],
    [Phần 2, câu 2],
    [Chuỗi ghép hai luồng; tốc độ 80 kbit/s.],
    [Phần 2, câu 3],
    [Đối chiếu nguồn và ngõ ra; mã nguyên tách đúng sau độ trễ.],
    [Phần 2, câu 4],
    [Bổ sung nguồn 1.000 Hz; khung 15 bit và tốc độ 120 kbit/s.],
  ),
  kind: table,
  caption: [Đối chiếu đủ sáu câu phần PCM và bốn câu phần PCM–TDM.],
  supplement: [Bảng],
)

== Nhận xét và kết luận
Chuỗi PCM thể hiện ba thao tác khác nhau: lấy mẫu theo thời gian, thay điện áp bằng mức lượng tử và biểu diễn mức đó bằng từ bit. Với cùng biên độ đầu vào, kết quả chuẩn hóa theo công thức giáo trình có thể là số thập phân, còn cổng encoder phải xuất một mã nguyên. Việc xác định khoảng lượng tử và kiểm tra từ bit giúp giải thích chênh lệch này nhất quán.

Hệ TDM truyền các từ mã của nhiều luồng trong cùng chu kỳ khung. Tăng số luồng từ hai lên ba không thay đổi tần số lấy mẫu của từng nguồn; nó tăng số bit mỗi khung và tốc độ bit tổng. Ở các mô hình đã chạy, dữ liệu mã sau tách khớp với mã phát sau khi bù một chu kỳ mẫu, xác nhận sự thống nhất của ghép vector, gom khung và chọn đúng nhóm bit.

Khôi phục đúng từ mã không loại bỏ được ảnh hưởng của lấy mẫu, lượng tử hóa và lọc tương tự. Ngõ ra sin có độ trễ và suy giảm biên độ; báo cáo giữ nguyên các ảnh hưởng này trong kết quả Scope, không tự điều chỉnh biên độ để làm hai đường trùng nhau. Các tần số TDM 3.000 Hz, 2.000 Hz và 1.000 Hz đều nhỏ hơn một nửa tần số lấy mẫu 8.000 Hz, phù hợp thông báo cập nhật của giảng viên.

== Tài liệu tham khảo
#block[
  #set par(first-line-indent: 0pt)
  \[1\] Bộ môn Viễn thông và Mạng, Khoa Điện tử - Viễn thông, _Bài 4: Điều biến mã xung - Ghép kênh phân chia theo thời gian (PCM–TDM)_, Giáo trình Thực hành các hệ thống truyền thông, bản cập nhật năm 2026, tr. 1–5.

  \[2\] ThS. Ngô Minh Nghĩa, “Thông báo điều chỉnh thông số luồng tín hiệu cho câu TDM,” thông báo học phần do sinh viên cung cấp: biên độ 1 V; tần số 3.000 Hz, 2.000 Hz và 1.000 Hz.

  \[3\] Khoa Điện tử - Viễn thông, Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM, _Hướng dẫn về khóa luận tốt nghiệp_, mẫu báo cáo cập nhật tháng 8/2023, mục I: Hình thức trình bày báo cáo.
]
