#import "config.typ": *

= Điều chế và giải điều chế OOK

Mô hình OOK dùng dữ liệu nhị phân điều khiển sự có mặt của sóng mang: bit 1 cho truyền sóng mang, bit 0 làm biên độ phát bằng 0. Phía thu nhân tín hiệu nhận với sóng mang cục bộ cùng tần số, cùng pha; sau đó lọc thông thấp và quyết định bit bằng khối `Relay`.

#capture(
  "ook_p1_sodo_ketqua",
  [Mô hình điều chế và giải điều chế OOK, tương ứng Hình 5.5 của bài thực hành.],
)

Nguồn `Bernoulli Binary Generator` có xác suất bit 0 bằng 0,5, chọn hạt giống ban đầu tự động và phát một mẫu cho mỗi bit. Hai sóng mang có biên độ đặt 1 V, cùng tần số 10 kHz. Các thông số chính được thiết lập như sau.

```simulink
Bernoulli Binary Generator:
  Probability of zero = 0.5; Sample time = 1/1000
  Source of initial seed = Auto
Sine Wave1, Sine Wave2:
  Amplitude = 1; Frequency = 2*pi*10000
  Phase = 0; Sample time = 1/100000
Relay:
  Switch on point = 0.3; Switch off point = 0.2
  Output when on = 1; Output when off = 0
  Sample time = 1/1000
Zero-Order Hold: Sample time = 1/1000
```

Trường `Frequency` của khối `Sine Wave` dạng thời gian dùng rad/s. Vì vậy, giá trị `2*pi*10000` biểu diễn tần số 10.000 Hz, không phải 10.000 rad/s. Kết quả của cấu hình được thể hiện qua sơ đồ, các dạng sóng và phổ trong phần này.

#configuration(
  "cfg-bernoulli",
  [Cửa sổ cấu hình nguồn Bernoulli trong Simulink: xác suất bit 0 bằng 0,5, chu kỳ mẫu 1/1000 s và một mẫu trên mỗi khung.],
  width: 100%,
)

== Câu 1. Xác định tốc độ bit của dữ liệu

#step(1, [Xác định thời gian phát một bit.])
Nguồn tạo một giá trị nhị phân sau mỗi chu kỳ lấy mẫu $1/1000$ s. Do một mẫu nguồn biểu diễn một bit nên:
$ T_b = 1/1000 " s" = "0,001" " s" = 1 " ms". $

#step(2, [Lấy nghịch đảo thời gian một bit.])
$ R_b = 1/T_b = 1/("0,001") = 1000 " bit/s" = 1 " kbit/s". $

OOK trong bài là điều chế nhị phân, mỗi ký hiệu mang một bit. Do đó tốc độ ký hiệu là $R_s=1000$ baud.

== Câu 2. Chức năng và thông số bộ lọc

#step(1, [Xét tín hiệu sau bộ nhân giải điều chế.])
Với dữ liệu $b(t) in {"0,1"}$ và sóng mang đồng bộ $c(t)=sin(2 pi f_c t)$, tín hiệu phát và tín hiệu sau bộ nhân thu lần lượt là:
$ s_("OOK")(t) = b(t) sin(2 pi f_c t), $
$
  v(t) = b(t) sin^2(2 pi f_c t)
  = b(t)/2 - b(t)/2 cos(4 pi f_c t).
$

Thành phần thứ nhất chứa dữ liệu dải gốc. Thành phần thứ hai nằm quanh $2 f_c=20.000$ Hz và cần được loại bỏ trước khi quyết định bit. Vì vậy, khối `Digital Filter Design` thực hiện lọc thông thấp.

#step(2, [Chọn và kiểm tra các thông số phù hợp.])
Đề không ấn định bậc lọc, tần số mép dải thông hay độ suy hao dải chắn. Mô hình sử dụng bộ lọc FIR thiết kế theo phương pháp equiripple với cấu hình ở Bảng 3. Đây là lựa chọn triển khai cho mô hình, không phải bộ thông số bắt buộc của đề.

#figure(
  tab(
    (1fr, 1fr),
    [*Thông số*],
    [*Giá trị trong mô hình*],
    [Loại bộ lọc],
    [Thông thấp FIR, equiripple],
    [Tần số lấy mẫu],
    [100 kHz],
    [Mép dải thông],
    [1,5 kHz],
    [Mép dải chắn],
    [6 kHz],
    [Độ gợn dải thông],
    [1 dB],
    [Độ suy hao dải chắn],
    [50 dB],
    [Bậc lọc kiểm tra trong mô hình],
    [48],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Thông số bộ lọc thông thấp dùng để giải điều chế OOK.],
)

#step(3, [Giải thích kết quả ở ngõ ra bộ lọc.])
Bộ lọc giữ phần biến thiên chậm của dữ liệu và suy giảm thành phần quanh 20 kHz. Khi bit 1 được giữ đủ lâu, mức ra tiến gần 0,5; khi bit 0 được giữ đủ lâu, mức ra tiến gần 0. Sườn chuyển mức bị làm tròn và xuất hiện trễ do đáp ứng bộ lọc. Dạng sóng sau lọc được trình bày cùng các ngõ của `Scope2` ở Câu 6.

== Câu 3. Chức năng các khối sóng mang và quyết định bit

#step(1, [Phân biệt vai trò của hai khối tạo sóng.])
`Sine Wave1` cung cấp sóng mang 10 kHz cho bộ điều chế. Khi nhân với dữ liệu, bit 1 tạo một đoạn sóng sin, còn bit 0 cho ngõ ra bằng 0. `Sine Wave2` cung cấp sóng mang cục bộ cho bộ giải điều chế đồng bộ. Hai khối phải có cùng tần số và cùng pha như cấu hình đang xét để ngõ ra sau lọc có mức phù hợp với bộ quyết định.

#configuration(
  "cfg-carrier-10k",
  [Thông số Sine Wave1 của OOK: biên độ 1, tần số $2 pi times 10.000$ rad/s, pha 0 và chu kỳ mẫu 1/100.000 s.],
  width: 75%,
)

#step(2, [Giải thích khối Relay.])
`Relay` biến tín hiệu sau lọc thành mức nhị phân. Nếu ngõ vào tăng vượt 0,3, ngõ ra chuyển sang 1; nếu ngõ vào giảm xuống dưới 0,2, ngõ ra chuyển sang 0. Trong khoảng giữa hai ngưỡng, khối giữ trạng thái trước đó. Khoảng trễ ngưỡng này hạn chế chuyển trạng thái liên tục khi tín hiệu dao động gần mức quyết định.

Hai ngưỡng được đặt giữa mức thấp gần 0 và mức cao gần 0,5 sau bộ lọc. Chúng phù hợp với biên độ của mô hình OOK đang dùng; không lấy ngưỡng của OOK để áp dụng nguyên trạng cho bộ thu BFSK.

#configuration(
  "cfg-relay-ook",
  [Cấu hình Relay OOK: ngưỡng bật 0,3, ngưỡng tắt 0,2, mức ra 1/0 và chu kỳ cập nhật 1 ms.],
  width: 85%,
)

#step(3, [Giải thích khối Zero-Order Hold.])
`Zero-Order Hold` lấy mẫu tín hiệu tại chu kỳ 1 ms và giữ giá trị trong khoảng đến lần lấy mẫu tiếp theo. Ngõ ra vì vậy có một giá trị quyết định cho mỗi bit, thuận tiện so sánh với chuỗi phát. Khối không tự bù trễ của bộ lọc; độ trễ phải được xác định riêng bằng `Find Delay` và đưa vào `Receive delay`.

#configuration(
  "cfg-hold",
  [Thông số Zero-Order Hold trong Simulink: lấy mẫu và giữ theo chu kỳ 1/1000 s.],
)

== Câu 4. Số chu kỳ sóng mang trong một bit

#step(1, [Tính chu kỳ của sóng mang.])
$ T_c = 1/f_c = 1/10.000 " s" = "0,1" " ms". $

#step(2, [So sánh thời gian một bit với chu kỳ sóng mang.])
$
  N_c = T_b/T_c = f_c T_b
  = 10.000 times "0,001" = 10 " chu kỳ/bit".
$

Vì vậy, một khoảng bit 1 dài 1 ms chứa 10 chu kỳ sóng mang. Trong bit 0, bộ dao động vẫn hoạt động nhưng ngõ ra bộ điều chế bằng 0 do nhân với dữ liệu 0.

== Câu 5. Dạng sóng tại các ngõ Scope1

#step(1, [Xác định thứ tự các tín hiệu quan sát.])
Ba ngõ của `Scope1`, từ trên xuống, lần lượt là dữ liệu nguồn, sóng mang `Sine Wave1` và tín hiệu sau bộ nhân điều chế. @ook-user-scope1 là ảnh quan sát đã lưu; @ook-scope1-zoom phóng to một đoạn tín hiệu ghi từ lần chạy kiểm tra để nhận rõ từng chu kỳ.

#capture(
  "ook-user-scope1",
  [Scope1 của OOK: dữ liệu nhị phân, sóng mang 10 kHz và tín hiệu điều chế.],
)
#capture(
  "ook-scope1-zoom",
  [Dạng sóng OOK phóng to từ kết quả chạy Simulink; trục thời gian tính bằng ms.],
)

#step(2, [Đối chiếu tín hiệu điều chế với từng bit.])
Khi dữ liệu bằng 1, ngõ ra bộ nhân là sóng mang có biên độ đặt 1 V; khi dữ liệu bằng 0, ngõ ra bằng 0. Các đoạn bật và tắt của sóng mang khớp với các khoảng bit nguồn. Với thời gian bit 1 ms và tần số 10 kHz, đếm được 10 chu kỳ trong mỗi khoảng bit 1, phù hợp Câu 4.

Giá trị đỉnh trong dữ liệu lấy mẫu có thể nhỏ hơn đúng 1 V vì các thời điểm lấy mẫu không nhất thiết trùng với đỉnh của sóng sin. Điều đó không làm thay đổi biên độ đặt của nguồn hay tần số sóng mang.

== Câu 6. Dạng sóng tại các ngõ Scope2

#step(1, [Theo dõi chuỗi xử lý tại bộ thu.])
Sáu ngõ của `Scope2` lần lượt là dữ liệu phát, tín hiệu OOK, tín hiệu sau bộ nhân thu, tín hiệu sau lọc thông thấp, ngõ ra `Relay` và ngõ ra `Zero-Order Hold`. Ảnh lưu thể hiện toàn bộ chuỗi; hình phóng to giúp đối chiếu thời điểm chuyển mức.

#capture(
  "ook-user-scope2",
  [Scope2 của OOK: quá trình từ tín hiệu điều chế đến chuỗi bit thu.],
)
#capture(
  "ook-scope2-zoom",
  [Sáu tín hiệu trong bộ thu OOK, xuất từ dữ liệu chạy Simulink.],
)

#step(2, [Giải thích sự thay đổi dạng sóng qua từng khối.])
Tín hiệu sau bộ nhân thu luôn không âm trong trường hợp đồng bộ lý tưởng vì chứa bình phương sóng mang. Bộ lọc thông thấp loại thành phần cao tần, giữ lại đường biến thiên gần hai mức 0 và 0,5. `Relay` quyết định lại mức 0 hoặc 1, còn `Zero-Order Hold` giữ mức thu theo chu kỳ bit.

#step(3, [So sánh chuỗi phát và chuỗi thu sau khi bù trễ.])
Chuỗi thu có dạng giống chuỗi phát nhưng chậm một bit trong mô hình không có bộ lọc tạo dạng xung. Độ trễ tương ứng là:
$ tau = 1 times T_b = 1 " ms". $

Đối chiếu chuỗi bit ghi từ lần chạy kiểm tra sau giai đoạn khởi động cho kết quả khớp khi dịch chuỗi thu về trước một bit. Không so sánh hai đường tại cùng thời điểm mà bỏ qua độ trễ, vì khi đó các sườn chuyển mức sẽ bị đếm nhầm thành lỗi.

== Câu 7. Ý nghĩa Display1 và Display2

#step(1, [Đọc bộ ba kết quả của Display1.])
Khối `Error Rate Calculation` xuất lần lượt tỷ lệ lỗi bit, số bit lỗi và số bit đã so sánh. Tại ảnh mô hình ở @ook_p1_sodo_ketqua, `Display1` hiển thị:
$ ["BER"; N_("lỗi"); N_("so sánh")] = [0; 0; 10^4]. $

Như vậy, lần mô phỏng trong ảnh có 10.000 bit được so sánh và không phát hiện bit lỗi sau khi đã đặt đúng độ trễ thu. Phép tính tỷ lệ lỗi là:
$ "BER" = N_("lỗi")/N_("so sánh") = 0/10.000 = 0. $

Giá trị này chỉ mô tả số bit đã khảo sát trong mô hình không bổ sung kênh nhiễu. Nó không phải kết luận rằng mọi hệ thống OOK đều không có lỗi.

#step(2, [Đọc độ trễ trên Display2 và dùng để căn chỉnh.])
`Display2` nhận ngõ ra của `Find Delay`. Giá trị 1 trong ảnh tương ứng chuỗi thu chậm một mẫu bit, tức 1 ms. Vì vậy, đặt `Receive delay = 1` trong `Error Rate Calculation`. Trường này dùng đơn vị mẫu của chuỗi bit so sánh, không phải số mẫu sóng mang lấy tại 100 kHz.

#configuration(
  "cfg-error-ook",
  [Cấu hình Error Rate Calculation của OOK chưa tạo dạng xung: Receive delay bằng 1 và xuất bộ ba kết quả qua cổng Port.],
  width: 75%,
)

#step(3, [Kiểm tra với lần chạy độc lập.])
Lần chạy kiểm tra dài 0,1 s ghi nhận bộ ba kết quả cuối là $[0;0;100]$. So sánh trực tiếp dữ liệu nguồn và dữ liệu thu cũng xác nhận độ trễ một bit. Hai lần chạy có số bit khảo sát khác nhau nên không thay bộ đếm 10.000 bit trên ảnh lưu bằng bộ đếm của lần chạy ngắn.

== Câu 8. Nhận xét phổ trước và sau điều chế OOK

#step(1, [Quan sát phổ dải gốc tại Spectrum Analyzer1.])
Phổ của dữ liệu nhị phân tập trung ở vùng tần số thấp. Do nguồn dùng hai mức 0 và 1 với xác suất bằng nhau, giá trị trung bình khác 0; vì thế xuất hiện thành phần một chiều mạnh tại 0 Hz. Ở tốc độ một mẫu mỗi bit, thiết bị đo chỉ quan sát dải tần của chuỗi rời rạc trong khoảng Nyquist của tốc độ 1 kHz.

#capture(
  "ook_p1_spectrum_analyzer1",
  [Phổ dữ liệu nhị phân OOK trước lọc tạo dạng xung; ảnh phổ hai phía.],
)

#step(2, [Quan sát phổ dải qua tại Spectrum Analyzer2.])
Phép nhân với sóng mang đưa phổ dữ liệu lên quanh $f_c=10$ kHz. Phổ hai phía có hai cụm đối xứng quanh $+10$ kHz và $-10$ kHz; các đỉnh tại tần số sóng mang tương ứng với thành phần một chiều của dữ liệu trước điều chế.

#capture(
  "ook_p1_spectrum_analyzer2",
  [Phổ tín hiệu OOK chưa lọc tạo dạng xung, tập trung quanh hai tần số ±10 kHz.],
)

#step(3, [Đánh giá phần phổ ngoài cụm chính.])
Dữ liệu chuyển mức đột ngột tạo các búp phụ kéo dài ngoài vùng chính. Vì vậy, tín hiệu chưa tạo dạng xung không có mép cắt hữu hạn lý tưởng. Vùng búp chính quanh sóng mang không được đồng nhất với toàn bộ băng thông của tín hiệu. Phần 2 khảo sát bộ lọc tạo dạng xung để kiểm soát băng thông theo hệ số roll-off.
