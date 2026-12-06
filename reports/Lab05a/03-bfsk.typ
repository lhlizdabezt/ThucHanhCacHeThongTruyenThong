#import "config.typ": *

= Điều chế và giải điều chế BFSK

Mô hình BFSK dùng hai sóng mang: nhánh 10 kHz được điều khiển bởi $b(t)$, nhánh 15 kHz được điều khiển bởi $1-b(t)$. Hai ngõ ra nhánh được cộng để tạo tín hiệu phát. Phía thu nhân tín hiệu nhận với hai sóng mang tương ứng rồi tích lũy kết quả trong một khoảng bit trước khi so sánh.

#capture(
  "bfsk_so_do_hinh5_7_new",
  [Mô hình BFSK hai nhánh sóng mang, tương ứng Hình 5.7 của bài thực hành.],
)

Nguồn bit giữ cấu hình như Phần 1. Các sóng mang phát và thu cùng nhánh được đặt đồng bộ; khối tích lũy sử dụng 100 mẫu trên mỗi khoảng quan sát.

```simulink
Bernoulli Binary Generator:
  Probability of zero = 0.5; Sample time = 1/1000
  Source of initial seed = Auto
Sine Wave1, Sine Wave3:
  Amplitude = 1; Frequency = 2*pi*10000
  Phase = 0; Sample time = 1/100000
Sine Wave2, Sine Wave4:
  Amplitude = 1; Frequency = 2*pi*15000
  Phase = 0; Sample time = 1/100000
Integrate and Dump1, Integrate and Dump2:
  Integration period (number of samples) = 100
Relay:
  Switch on point = 1; Switch off point = 0
  Output when on = 1; Output when off = 0
  Sample time = 1/1000
Zero-Order Hold: Sample time = 1/1000
```

== Câu 1. Xác định tốc độ bit của dữ liệu

#step(1, [Xác định thời gian của mỗi bit nguồn.])
Nguồn Bernoulli phát một mẫu nhị phân sau mỗi $1/1000$ s. Vì vậy:
$ T_b = 1/1000 " s" = 1 " ms". $

#step(2, [Tính tốc độ bit và tốc độ ký hiệu.])
$ R_b = 1/T_b = 1000 " bit/s", quad R_s = R_b = 1000 " baud". $

Hai tần số không được phát đồng thời để mang hai bit độc lập. Trong một khoảng ký hiệu chỉ chọn tần số biểu diễn bit hiện tại; do đó việc có hai nhánh sóng mang không làm tốc độ bit tăng lên 2000 bit/s.

== Câu 2. Xác định độ dịch tần

#step(1, [Xác định hai tần số ứng với hai giá trị bit.])
Theo nối dây của mô hình, $f_1=10.000$ Hz biểu diễn bit 1; $f_2=15.000$ Hz biểu diễn bit 0. Khoảng cách giữa hai tần số là:
$ |f_2-f_1| = 15.000-10.000 = 5000 " Hz". $

#configuration(
  "cfg-carrier-15k",
  [Thông số Sine Wave2 của BFSK: tần số $2 pi times 15.000$ rad/s, tương ứng 15 kHz; chu kỳ mẫu 1/100.000 s.],
  width: 75%,
)

#block(breakable: false)[
  #step(2, [Xác định tần số giữa và độ lệch từng nhánh.])
  Để dùng đúng công thức băng thông $W_("DSB")=(1+r)R_s+2 Delta f$ của tài liệu, $Delta f$ là độ lệch từ tần số giữa đến mỗi tần số BFSK. Tần số giữa là:
  $
    f_("giữa") = (f_1+f_2)/2
    = (10.000+15.000)/2 = 12.500 " Hz".
  $
  $
    Delta f = |f_2-f_1|/2
    = (15.000-10.000)/2 = 2500 " Hz" = "2,5" " kHz".
  $
]

#step(3, [Kiểm tra lại bằng hai tần số ban đầu.])
$
  f_1 = "12,5"-"2,5" = 10 " kHz", quad
  f_2 = "12,5"+"2,5" = 15 " kHz".
$

Như vậy, *độ dịch tần là 2,5 kHz; khoảng cách hai sóng mang là 5 kHz*. Khi tính băng thông, số hạng $2 Delta f$ phải bằng 5 kHz để không tính hai lần khoảng cách giữa hai nhánh.

== Câu 3. Chức năng và thông số Integrate and Dump

#step(1, [Xác định số mẫu ứng với một khoảng bit.])
Các bộ nhân giải điều chế làm việc với chu kỳ lấy mẫu $T_("mẫu")=1/100.000$ s. Một bit kéo dài 1 ms nên số mẫu cần tích lũy là:
$
  N = T_b/T_("mẫu") = (1/1000)/(1/100.000)
  = 100 " mẫu/bit".
$

Vì vậy, cả hai khối `Integrate and Dump` đặt chu kỳ tích lũy bằng 100 mẫu. Khối cộng các mẫu trong khoảng quan sát, xuất kết quả và khởi tạo lại bộ tích lũy cho khoảng tiếp theo. Nó không cộng dồn liên tục qua nhiều bit.

#configuration(
  "cfg-integrate-bfsk",
  [Cấu hình Integrate and Dump1 của BFSK: tích lũy 100 mẫu, Offset bằng 0 và không xuất giá trị trung gian.],
  width: 85%,
)

#step(2, [Giải thích vì sao cần hai bộ tích lũy.])
Nhánh trên nhân tín hiệu BFSK với sóng mang 10 kHz, nhánh dưới nhân với sóng mang 15 kHz. Khi tín hiệu thu có tần số trùng với sóng mang của một nhánh, tích sau nhân có thành phần trung bình dương; tổng tích lũy của nhánh đó lớn. Nhánh không trùng tần số chứa các dao động có tổng gần 0 trong khoảng quan sát đang chọn.

Trong 1 ms, hai sóng mang có lần lượt 10 và 15 chu kỳ. Thành phần hiệu tần có 5 chu kỳ và thành phần tổng tần có 25 chu kỳ trên cùng khoảng. Với đồng bộ và cửa sổ một bit của mô hình, chúng được triệt gần hết khi cộng đủ 100 mẫu.

#step(3, [Xác định mức tích lũy để đối chiếu dạng sóng.])
#block(breakable: false)[
  Gọi $I_1[k]$, $I_2[k]$ là các tổng tích lũy của hai nhánh trong bit thứ $k$. Do biên độ sóng mang đặt bằng 1, giá trị trung bình của tích hai sóng cùng tần số, cùng pha là khoảng $1/2$. Với 100 mẫu, nhánh đúng có tổng xấp xỉ:
  $
    I_("đúng") approx 100 times 1/2 = 50, quad
    I_("khác") approx 0.
  $
]

Đây là giá trị tổng mẫu trong khối, không phải mức điện áp 50 V. Nếu đổi khối sang lấy trung bình hoặc đổi số mẫu tích lũy thì biên độ biến quyết định sẽ khác và phải xét lại ngưỡng.

== Câu 4. Ý nghĩa các thông số Relay

#step(1, [Xác định tín hiệu đưa vào bộ quyết định.])
Khối trừ phía thu tạo biến quyết định bằng tổng nhánh 10 kHz trừ tổng nhánh 15 kHz:
$ d[k] = I_1[k]-I_2[k]. $

Bit 1 làm nhánh 10 kHz chiếm ưu thế nên $d[k] approx +50$. Bit 0 làm nhánh 15 kHz chiếm ưu thế nên $d[k] approx -50$. Dấu của biến quyết định vì vậy cho biết nhánh tần số tương ứng với dữ liệu phát.

#step(2, [Giải thích các ngưỡng và mức ra.])
`Switch on point = 1` quy định chuyển ngõ ra sang mức `Output when on = 1` khi ngõ vào vượt 1. `Switch off point = 0` quy định chuyển ngõ ra về mức `Output when off = 0` khi ngõ vào xuống dưới 0. Khi ngõ vào nằm giữa hai ngưỡng, khối giữ trạng thái trước đó.

Trong chế độ ổn định, hai mức gần $+50$ và $-50$ nằm xa khoảng 0–1 nên được phân biệt rõ. Giá trị ngưỡng 1 là ngưỡng trên biến tổng tích lũy $d[k]$, không phải yêu cầu biên độ sóng mang phải lớn hơn 1 V.

#configuration(
  "cfg-relay-bfsk",
  [Cấu hình Relay BFSK: ngưỡng bật 1, ngưỡng tắt 0, hai mức quyết định 1/0 và chu kỳ cập nhật 1 ms.],
  width: 85%,
)

#step(3, [Giải thích chu kỳ cập nhật.])
`Sample time = 1/1000` làm bộ quyết định cập nhật mỗi 1 ms, tương ứng một bit. `Zero-Order Hold` phía sau giữ giá trị theo cùng chu kỳ. Độ trễ một bit do thu thập mẫu và quyết định được bù ở phép so sánh chuỗi phát–thu.

== Câu 5. Dạng sóng tại Scope1, Scope2 và Scope3

#step(1, [Đọc bốn tín hiệu tại Scope1.])
Các ngõ từ trên xuống lần lượt là dữ liệu $b(t)$, tín hiệu nhánh 10 kHz, tín hiệu nhánh 15 kHz và tổng BFSK. Nhánh thứ nhất bật trong bit 1, nhánh thứ hai bật trong bit 0. Tín hiệu tổng giữ hoạt động ở cả hai giá trị bit nhưng thay đổi tần số.

#capture(
  "bfsk-user-scope1",
  [Ảnh Scope1 của mô hình BFSK: dữ liệu, hai nhánh sóng mang và tín hiệu tổng.],
)
#capture(
  "bfsk-scope1-zoom",
  [Scope1 BFSK phóng to từ dữ liệu Simulink: nhánh 10 kHz chứa 10 chu kỳ/bit, nhánh 15 kHz chứa 15 chu kỳ/bit.],
)

#block(breakable: false)[
  Hai nhánh được viết trực tiếp từ phép nhân trong sơ đồ:
  $ s_1(t) = b(t) sin(2 pi f_1 t), $
  $ s_2(t) = (1-b(t)) sin(2 pi f_2 t), $
  $ s_("BFSK")(t) = s_1(t)+s_2(t). $
]

Với $b(t)=1$, tín hiệu tổng chỉ còn sóng 10 kHz. Với $b(t)=0$, tín hiệu tổng chỉ còn sóng 15 kHz. Đoạn tín hiệu 15 kHz có chu kỳ ngắn hơn nên các dao động sát nhau hơn trên cùng trục thời gian.

#step(2, [Đọc ba tín hiệu tại Scope2.])
`Scope2` quan sát hai ngõ ra `Integrate and Dump` và hiệu của chúng. Nhánh đúng đạt gần 50, nhánh còn lại gần 0. Hiệu hai nhánh chuyển giữa gần $+50$ và $-50$, tạo ngõ vào cho `Relay`.

#capture(
  "bfsk-scope2-zoom",
  [Scope2 BFSK: tổng tích lũy hai nhánh và hiệu quyết định sau mỗi khoảng 100 mẫu.],
)

Tại thời điểm đầu mô phỏng có thể xuất hiện mức khởi tạo vì chưa đủ một cửa sổ tích lũy. Kết luận về mức 50 và dấu của biến quyết định được xét sau khi cửa sổ quan sát đầu tiên đã hoàn tất.

#step(3, [Đọc ba tín hiệu tại Scope3.])
`Scope3` so sánh dữ liệu phát, ngõ ra `Relay` và ngõ ra `Zero-Order Hold`. Hai đường thu có cùng chuỗi quyết định; so với dữ liệu phát, chúng chậm một khoảng bit trong mô hình đang dùng.

#capture(
  "bfsk-user-scope3",
  [Ảnh Scope3 BFSK: dữ liệu phát và hai tín hiệu nhị phân tại phía thu.],
)
#capture(
  "bfsk-scope3-zoom",
  [Scope3 BFSK phóng to: chuỗi quyết định thu trễ một bit so với chuỗi phát.],
)

Lần chạy kiểm tra 0,1 s cho kết quả $[0;0;100]$ ở bộ tính lỗi khi `Receive delay = 1`. Đối chiếu trực tiếp chuỗi thu với chuỗi phát sau khi dịch một bit cũng cho kết quả khớp trong đoạn ổn định. Cần bù độ trễ trước khi nhận xét khả năng khôi phục dữ liệu.

== Câu 6. Nhận xét phổ tại hai Spectrum Analyzer

#step(1, [Nhận xét phổ dữ liệu tại Spectrum Analyzer1.])
Ngõ vào thiết bị là dữ liệu nhị phân chưa tạo dạng xung. Phổ chứa thành phần một chiều mạnh do dữ liệu có trung bình khác 0, cùng phần phổ biến thiên ở dải tần thấp. Ảnh một phía hiển thị vùng từ 0 đến 500 Hz theo tốc độ mẫu nguồn 1000 mẫu/s; giới hạn hiển thị này không phải mép băng của xung giữ sau khi đưa lên tốc độ lấy mẫu cao hơn.

#step(2, [Nhận xét phổ điều chế tại Spectrum Analyzer2.])
Phổ dải qua có hai vùng chính quanh 10 kHz và 15 kHz, tương ứng hai trạng thái tần số. Cả hai vùng xuất hiện trên phổ quan sát theo thời gian dù trong mỗi khoảng bit chỉ một nhánh được bật. Khoảng cách hai tâm là 5 kHz, đúng với hai sóng mang đã thiết lập.

#step(3, [Liên hệ búp phụ với dạng dữ liệu.])
Các chuyển mức giữa hai nhánh khi chưa tạo dạng xung tạo các búp phụ kéo dài. Do đó, không lấy riêng hai đỉnh sóng mang để kết luận băng thông bằng 5 kHz. Phần 4 bổ sung hai bộ lọc phát để xác định mép các vùng phổ và tính băng thông bao từ mép ngoài thấp nhất đến mép ngoài cao nhất.

#block(breakable: false)[
  #capture(
    "bfsk-user-baseband",
    [Phổ một phía của chuỗi nhị phân đưa vào mô hình BFSK.],
  )


  #capture(
    "bfsk-user-passband",
    [Phổ BFSK chưa lọc tạo dạng xung; hai vùng chính nằm quanh 10 kHz và 15 kHz.],
  )


]
