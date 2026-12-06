#import "config.typ": *

= Băng thông của tín hiệu OOK

Mô hình được bổ sung một `Raised Cosine Transmit Filter` trước bộ nhân điều chế và một `Raised Cosine Receive Filter` sau bộ lọc thông thấp ở phía thu. Cấu hình ban đầu có hệ số roll-off $r=1$; sau đó đổi đồng thời hai bộ lọc sang $r="0,5"$ để so sánh.

#capture(
  "ook-user-model-filter",
  [Mô hình OOK có bộ lọc tạo dạng xung phát và bộ lọc thu, tương ứng Hình 5.6 của bài thực hành.],
)

Các khối lọc trong mô hình có dạng căn bậc hai của raised cosine, thể hiện bằng nhãn `Square root`. Các trường sau giữ đúng cấu hình bài thực hành.

== Câu 1. Vai trò của bộ lọc phát và bộ lọc thu

```simulink
Raised Cosine Transmit Filter:
  Rolloff factor = 1
  Filter span in symbols = 10
  Output samples per symbol = 10
  Linear amplitude filter gain = 1
Raised Cosine Receive Filter:
  Rolloff factor = 1
  Filter span in symbols = 10
  Input samples per symbol = 10
  Decimation factor = 10; Decimation offset = 3
  Linear amplitude filter gain = 1
Cả hai khối:
  Input processing = Columns as channels (frame based)
  Rate options = Allow multirate processing
```

#step(1, [Giải thích bộ lọc tạo dạng xung phía phát.])
`Raised Cosine Transmit Filter` biến các mẫu dữ liệu thành xung có sườn chuyển mức mềm hơn, hạn chế thành phần phổ ngoài băng. Với 10 mẫu trên một ký hiệu và $R_s=1000$ baud, tốc độ lấy mẫu tại ngõ ra bộ lọc phát là:
$ f_("s,Tx") = 10 R_s = 10 times 1000 = 10.000 " mẫu/s". $

`Filter span in symbols = 10` quy định độ dài đáp ứng xung theo 10 khoảng ký hiệu, không làm giảm tốc độ bit xuống 100 bit/s. `Linear amplitude filter gain = 1` giữ hệ số khuếch đại bổ sung của khối bằng 1; giá trị này không có nghĩa mọi đỉnh xung ở ngõ ra đều bằng 1 V.

#configuration(
  "cfg-tx-r1",
  [Bộ lọc phát OOK trong Simulink: dạng Square root, roll-off bằng 1, độ dài 10 ký hiệu và 10 mẫu ngõ ra trên ký hiệu.],
  width: 85%,
)

#step(2, [Giải thích bộ lọc phía thu.])
`Raised Cosine Receive Filter` lọc tín hiệu dải gốc sau giải điều chế, đồng thời thực hiện giảm mẫu. Khi bộ lọc phát và thu dạng căn bậc hai làm việc trên cơ sở thời gian phù hợp, chúng kết hợp thành đáp ứng raised cosine để hạn chế giao thoa giữa các ký hiệu tại thời điểm lấy mẫu quyết định.

`Input samples per symbol = 10` và `Decimation factor = 10` yêu cầu xét đúng tốc độ thực tế ở ngõ vào. Nếu ngõ vào khối thu là 10.000 mẫu/s thì ngõ ra là 1000 mẫu/s. Trong mô hình lưu, bộ nhân và bộ lọc thông thấp chạy ở 100.000 mẫu/s; do đó khối lọc thu thực tế xuất 10.000 mẫu/s, rồi `Relay` và `Zero-Order Hold` lấy mẫu lại ở 1000 mẫu/s. Cần phân biệt cấu hình số mẫu với tốc độ thực tế để giải thích độ trễ của toàn chuỗi.

#configuration(
  "cfg-rx-r1",
  [Bộ lọc thu OOK trong Simulink: roll-off bằng 1, hệ số giảm mẫu 10 và độ lệch giảm mẫu 3.],
  width: 85%,
)

#step(3, [Giải thích tham số chọn vị trí giảm mẫu.])
`Decimation offset = 3` chọn vị trí mẫu trong từng nhóm giảm mẫu nhằm phù hợp với pha lấy mẫu sau đường lọc. Giá trị này không phải độ trễ toàn hệ thống bằng 3 bit. Độ trễ thu vẫn được xác định trên chuỗi bit bằng `Find Delay` và đối chiếu với dữ liệu phát.

#capture(
  "ook_p2_sodo_ketqua",
  [Kết quả mô hình OOK có lọc với r = 1: ảnh lưu hiển thị 0 lỗi trên 9995 bit so sánh và độ trễ 6 mẫu bit.],
)

Ảnh kết quả cho thấy phần thu khôi phục được chuỗi nhị phân sau khi căn chỉnh trễ. Trong lần chạy kiểm tra 0,1 s, bộ đếm cuối là $[0;0;95]$; so sánh trực tiếp chuỗi nguồn và chuỗi thu xác nhận độ trễ 6 bit, tương ứng 6 ms. Kết quả của lần chạy ngắn dùng để kiểm tra hoạt động, không thay thế bộ đếm trên ảnh lưu.

#configuration(
  "cfg-error-ook-filtered",
  [Cấu hình tính lỗi của OOK có bộ lọc tạo dạng xung: Receive delay bằng 6 mẫu bit.],
  width: 75%,
)

== Câu 2. Nhận xét phổ dải gốc và dải qua

#step(1, [Quan sát phổ sau lọc tạo dạng xung tại dải gốc.])
`Spectrum Analyzer1` được nối vào tín hiệu sau bộ lọc phát. Với $r=1$, vùng phổ chính trải từ khoảng $-1$ kHz đến $+1$ kHz trên ảnh hai phía. Thành phần tại 0 Hz vẫn có thể lớn do dữ liệu không có giá trị trung bình bằng 0. Bộ lọc tạo dạng xung hạn chế phổ; nó không tự loại thành phần một chiều.

#capture(
  "ook_p2_spectrum_analyzer1",
  [Phổ dải gốc sau bộ lọc phát OOK với r = 1; vùng chính nằm gần ±1 kHz.],
)

#step(2, [Quan sát phổ quanh tần số sóng mang.])
Trên nửa trục tần số dương, phổ chính của OOK tập trung quanh 10 kHz và trải xấp xỉ từ 9 đến 11 kHz. Nửa trục âm là ảnh đối xứng của tín hiệu thực, không được cộng thêm vào băng thông dải qua cần tính.

#capture(
  "ook_p2_spectrum_analyzer2",
  [Phổ dải qua OOK với r = 1; ngoài cụm chính còn có ảnh phổ do xử lý đa tốc độ.],
)

#step(3, [So sánh với Câu 8 của Phần 1.])
So với dữ liệu chưa tạo dạng xung, phổ sau lọc có vùng chuyển tiếp rõ hơn và năng lượng ngoài vùng chính giảm. Tuy nhiên, ảnh phổ dải qua vẫn có các cụm phụ tại các vị trí cách nhau khoảng 10 kHz. Tín hiệu sau lọc phát được lấy mẫu ở 10 kHz nhưng bộ nhân sóng mang làm việc ở 100 kHz; phép giữ mẫu giữa hai tốc độ gây các ảnh phổ này. Không xem các cụm lặp đó là các kênh dữ liệu mới hay khẳng định toàn bộ phổ ngoài băng đã bằng 0.

Băng thông tính từ công thức được đối chiếu với cụm phổ quanh sóng mang mong muốn. Phổ đo có đuôi do bộ lọc hữu hạn và ảnh phổ do triển khai đa tốc độ; đây là các đặc điểm của mô hình thực thi cần phân biệt với mép băng lý thuyết.

== Câu 3. Tính băng thông với hệ số roll-off bằng 1

#step(1, [Xác định tốc độ ký hiệu.])
OOK nhị phân truyền một bit trên mỗi ký hiệu nên $R_s=R_b=1000$ baud. Công thức băng thông trong tài liệu thực hành là:
$
  W_("SSB") = (1+r) R_s/2, quad
  W_("DSB") = (1+r) R_s.
$

#step(2, [Thay số để tính băng thông dải gốc.])
$
  W_("SSB") = (1+1) times 1000/2
  = 1000 " Hz" = 1 " kHz".
$

Đây là băng thông một phía, từ 0 đến 1 kHz. Khi xem phổ hai phía, dải tương ứng từ $-1$ đến $+1$ kHz có độ rộng 2 kHz.

#step(3, [Tính băng thông dải qua và xác định hai mép băng.])
$
  W_("DSB") = (1+1) times 1000
  = 2000 " Hz" = 2 " kHz".
$
$ f_("thấp") = f_c-W_("SSB") = 10-1 = 9 " kHz", $
$ f_("cao") = f_c+W_("SSB") = 10+1 = 11 " kHz". $

Vùng chính trên `Spectrum Analyzer1` gần $|f| <= 1$ kHz và cụm trên `Spectrum Analyzer2` gần 9–11 kHz phù hợp với phép tính. Không suy ra băng thông bằng độ rộng của đỉnh nhọn sóng mang; phải xét cả hai dải bên quanh đỉnh đó.

== Câu 4. Tính lại băng thông khi roll-off bằng 0,5

#step(1, [Đổi đồng thời hệ số roll-off của hai bộ lọc.])
Đặt `Rolloff factor = 0.5` cho bộ lọc phát và bộ lọc thu; giữ nguyên tốc độ nguồn, tần số sóng mang, độ dài lọc và số mẫu trên ký hiệu. Do đó $R_s$ vẫn bằng 1000 baud.

Giảm roll-off làm hẹp vùng tần số chuyển tiếp. Các đuôi phổ và cụm lặp ngoài vùng chính trong ảnh đo vẫn cần được đọc như ở Câu 2, không dùng chúng để thay đổi kết quả băng thông lý thuyết của cụm OOK cần khảo sát.

#configuration(
  "cfg-tx-r05",
  [Cửa sổ lọc phát OOK khi đặt Rolloff factor bằng 0,5; độ dài và số mẫu trên ký hiệu giữ nguyên.],
  width: 85%,
)
#configuration(
  "cfg-rx-r05",
  [Cửa sổ lọc thu OOK khi đặt Rolloff factor bằng 0,5; hệ số giảm mẫu vẫn bằng 10 và độ lệch vẫn bằng 3.],
  width: 85%,
)

#step(2, [Tính băng thông dải gốc.])
$
  W_("SSB") = (1+"0,5") times 1000/2
  = 750 " Hz" = "0,75" " kHz".
$

#step(3, [Tính băng thông dải qua và hai mép băng.])
$
  W_("DSB") = (1+"0,5") times 1000
  = 1500 " Hz" = "1,5" " kHz".
$
$ f_("thấp") = 10-"0,75" = "9,25" " kHz", $
$ f_("cao") = 10+"0,75" = "10,75" " kHz". $

#step(4, [So sánh hai trường hợp.])
Băng thông dải gốc giảm từ 1000 xuống 750 Hz; băng thông dải qua giảm từ 2000 xuống 1500 Hz. Tỷ lệ giảm của cả hai đại lượng là:
$ (2000-1500)/2000 times 100% = 25%. $

#block(breakable: false)[
  #capture(
    "ook_p2r05_spectrum_analyzer1",
    [Phổ dải gốc OOK khi r = 0,5; vùng chính thu hẹp về gần ±0,75 kHz.],
  )
  #capture(
    "ook_p2r05_spectrum_analyzer2",
    [Phổ dải qua OOK khi r = 0,5; cụm mong muốn nằm quanh 9,25–10,75 kHz.],
  )
]
