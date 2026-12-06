#import "config.typ": *

= Tổng hợp kết quả

Các kết quả của Phần 1–4 được tổng hợp trong hai bảng sau.

#figure(
  tab(
    (2cm, 1.4cm, 3.2cm, 3.2cm, 1fr),
    [*Điều chế*],
    [*$r$*],
    [*$W_("SSB")$*],
    [*$W_("DSB")$*],
    [*Mép bao dải qua*],
    [OOK],
    [1],
    [1000 Hz],
    [2000 Hz],
    [9–11 kHz],
    [OOK],
    [0,5],
    [750 Hz],
    [1500 Hz],
    [9,25–10,75 kHz],
    [BFSK],
    [1],
    [1000 Hz],
    [7000 Hz],
    [9–16 kHz],
    [BFSK],
    [0,5],
    [750 Hz],
    [6500 Hz],
    [9,25–15,75 kHz],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Băng thông lý thuyết của các cụm điều chế mong muốn.],
)

Băng thông dải gốc là giá trị một phía; băng thông dải qua BFSK là độ rộng bao hai cụm phổ mong muốn.

#figure(
  tab(
    (1fr, 3cm, 1fr),
    [*Đại lượng*],
    [*Kết quả*],
    [*Điều kiện đối chiếu*],
    [Số chu kỳ sóng mang OOK],
    [10 chu kỳ/bit],
    [$f_c=10$ kHz, $T_b=1$ ms],
    [Số chu kỳ hai nhánh BFSK],
    [10 và 15 chu kỳ/bit],
    [Hai sóng mang 10 và 15 kHz],
    [Khoảng cách hai tần số BFSK],
    [5 kHz],
    [$|f_2-f_1|$],
    [Độ dịch tần BFSK],
    [2,5 kHz],
    [Tính so với tần số giữa 12,5 kHz],
    [Tích lũy BFSK],
    [100 mẫu/bit],
    [Tốc độ lấy mẫu 100.000 mẫu/s],
    [Độ trễ OOK chưa tạo dạng xung],
    [1 bit],
    [So sánh chuỗi phát–thu],
    [Độ trễ OOK có lọc phát/thu],
    [6 bit],
    [Cấu hình đa tốc độ của mô hình lưu],
    [Độ trễ BFSK],
    [1 bit],
    [Tích lũy và quyết định theo bit],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Các kết quả thời gian, tần số và độ trễ đã kiểm tra.],
)

#heading(level: 2, numbering: none)[Tài liệu sử dụng]

#set par(first-line-indent: (amount: 1.25cm, all: true))
[1] Bộ môn Viễn thông và Mạng, Khoa Điện tử - Viễn thông, Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM, “Bài 5a & 5b: Điều chế và giải điều chế số,” _Giáo trình Thực hành các hệ thống truyền thông_, 2026, phần lý thuyết OOK, BFSK và Phần thực hành 1–4.

[2] Khoa Điện tử - Viễn thông, Trường Đại học Khoa học Tự nhiên, “Hướng dẫn về khóa luận tốt nghiệp và đồ án (seminar) tốt nghiệp,” mục I, bản mẫu cập nhật tháng 8 năm 2023.
