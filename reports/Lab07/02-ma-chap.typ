#import "config.typ": *

= Mã hóa chập và giải mã Viterbi <ma-chap>

== Câu 1. Tốc độ mã, tốc độ nguồn và tốc độ bit mã <chap-c1>

Mô hình theo Hình 7.3 trong giáo trình #lec dùng khối `Repeating Sequence` để tạo chuỗi thử $11001$ và các mức 0 cuối bảng. Khối `Rate Transition` lấy một bit mỗi giây. Khối `Convolutional Encoder` dùng hai tầng nhớ, một đầu vào và hai đầu ra. Chiều dài ràng buộc là $K = M + 1 = 3$. Hai bộ cộng modulo 2 tương ứng với các bộ sinh $(7_"oct",5_"oct")$.

Mỗi lần dịch, bộ mã hóa nhận $k=1$ bit tin và tạo $n=2$ bit mã. Vì $T_s=1 thin "s"$, các tốc độ là
$
  R_c = k/n = 1/2, quad
  R_b = 1/T_s = 1 thin "bit/s", quad
  R_"mã" = R_b/R_c = 2 thin "bit/s".
$ <eq-chap-rate>
Khối `Unbuffer` nối tiếp hai bit mã cách nhau $0","5 thin "s"$. Trước khi đưa vào `Viterbi Decoder`, `Buffer` gom lại từng cặp. Bộ giải mã dùng quyết định cứng, cùng cấu trúc lưới với bộ phát và độ sâu truy hồi bằng 10.

```simulink
Repeating Sequence
  Time values = [1 2 3 4 5 6 7 8]
  Output values = [1 1 0 0 1 0 0 0]
Rate Transition
  Output port sample time = 1 s
Trellis structure (encoder and decoder) = poly2trellis(3, [7 5])
Buffer size = 2
Viterbi decision type = Hard decision
Traceback depth = 10
Stop time = 200 s
```

#photo(
  "chap-model.png",
  [Mô hình mã chập $(7_"oct",5_"oct")$ và giải mã Viterbi chạy trong $200 thin "s"$],
  alt: "Nguồn lặp qua Rate Transition, mã hóa chập, Unbuffer, Buffer và giải mã Viterbi.",
) <h-chap-model>

#pagebreak(weak: true)
#heading(level: 3, numbering: none)[Cấu hình nguồn lặp và hai khối xử lý mã]

@h-chap-source minh họa bảng giá trị nguồn và bộ đệm gom mỗi cặp bit mã. Trong @h-chap-codec, cả hai đầu dùng cùng cấu trúc lưới và cùng chế độ liên tục. Ở đầu thu, mục `Decision type` chọn quyết định cứng và `Traceback depth` bằng 10.

#gallery(
  [Nguồn lặp và bộ đệm ghép hai bit mã chập],
  (
    ("chap-lap", [Các mốc thời gian và giá trị nguồn]),
    ("chap-dem", [Cỡ khung bằng 2 ở đầu vào Viterbi]),
  ),
  height: 6.4cm,
) <h-chap-source>

#gallery(
  [Cấu hình bộ mã hóa chập và bộ giải mã Viterbi],
  (
    ("chap-ma-hoa", [Bộ mã hóa ở chế độ liên tục]),
    ("chap-viterbi", [Viterbi quyết định cứng, độ sâu truy hồi 10]),
  ),
  height: 8cm,
) <h-chap-codec>

#pagebreak(weak: true)
== Câu 2. Lần theo trạng thái và đối chiếu dạng sóng <chap-c2>

Gọi $u_i$ là bit vào ở bước $i$ và $(a,b)$ là trạng thái trước khi dịch, với $a$ là bit được lưu gần nhất và $b$ là bit còn lại. Từ hai nhánh cộng modulo 2 trong giáo trình #lec,
$
  (v_(i,1),v_(i,2)) = (u_i ⊕ a ⊕ b, u_i ⊕ b),
  quad (a', b') = (u_i,a).
$ <eq-chap-out>
Ví dụ, với bit đầu $u_1=1$ ở trạng thái $00$, hai đầu ra đều bằng 1 và trạng thái chuyển thành $10$. Với bit thứ hai $u_2=1$ ở trạng thái $10$, đầu ra thứ nhất là $1 ⊕ 1 ⊕ 0 = 0$ và đầu ra thứ hai là $1 ⊕ 0 = 1$. Tiếp tục theo cùng quy tắc, ta được @b-state.

#tbl(
  layout(
    (0.62fr, 1fr, 1.32fr, 1.30fr, 1.20fr),
    table.header(
      [*Bước*],
      [*Bit vào*],
      [*Trạng thái trước*],
      [*Cặp bit ra*],
      [*Trạng thái sau*],
    ),
    [1],
    [1],
    [00],
    [11],
    [10],
    [2],
    [1],
    [10],
    [01],
    [11],
    [3],
    [0],
    [11],
    [01],
    [01],
    [4],
    [0],
    [01],
    [11],
    [00],
    [5],
    [1],
    [00],
    [11],
    [10],
    [6],
    [0],
    [10],
    [10],
    [01],
    [7],
    [0],
    [01],
    [11],
    [00],
  ),
  [Chuyển trạng thái với chuỗi $11001$ và hai bit 0 đưa bộ nhớ về $00$],
) <b-state>

Năm bit tin tạo dãy cặp $11,01,01,11,11$, tức chuỗi $1101011111$. Hai bit 0 kế tiếp tạo thêm các cặp $10$ và $11$, đưa trạng thái từ $10$ về $00$. Toàn bộ đoạn mã từ $0$ đến $7 thin "s"$ là
$
  U = underbrace(11 thin 01 thin 01 thin 11 thin 11, "ứng với năm bit tin")
  quad underbrace(10 thin 11, "ứng với hai bit 0 cuối").
$ <eq-chap-word>

#photo(
  "chap-word.png",
  [Bit nguồn và bit mã chập trong chu kỳ đầu, trích từ dữ liệu mô phỏng],
  alt: "Bit nguồn 1100100 và chuỗi mã 11 01 01 11 11 10 11 qua trục thời gian từ 0 đến 7 giây.",
) <h-chap-word>

#gallery(
  [Cấu hình ước lượng độ trễ và bù trễ của mô hình mã chập],
  (
    ("chap-uoc-luong-tre", [Cửa sổ tương quan 200 mẫu trong `Find Delay`]),
    ("chap-bu-tre", [Bù 11 mẫu trong `Error Rate Calculation`]),
  ),
) <h-chap-delay>

#pagebreak(weak: true)
#heading(level: 3, numbering: none)[Kiểm chứng trên dạng sóng]

Trong @h-chap-word, đọc hai mức của đường bit mã trong từng khoảng $1 thin "s"$, mỗi mức chiếm $0","5 thin "s"$. Cặp đầu $11$ giữ mức 1 suốt giây đầu, cặp kế $01$ có mức 0 trong nửa giây đầu và mức 1 trong nửa giây sau. Các cặp tiếp theo khớp @b-state. Với bảng thời gian từ 1 đến 8, điểm cuối là mốc lặp nên tại các thời điểm lấy mẫu nguyên giây, đoạn $1100100$ lặp sau $7 thin "s"$.

Ở chế độ liên tục, Viterbi với độ sâu truy hồi 10 tạo trễ 10 bit tin. Đường đo trong mô hình còn có trễ 1 bit tin khi tách rồi gom lại cặp bit mã. Tổng trễ đo bằng `Find Delay` là 11 mẫu nguồn. Sau khi bù trễ theo @h-chap-delay, số lỗi là 0 trên 190 bit được so sánh. @h-chap-scope và @h-chap-scope-wide ghi lại ba tín hiệu trước khi bù trễ, lần lượt ở hai mức phóng đại.

#photo(
  "chap-scope.png",
  [Cửa sổ `Scope` của ba tín hiệu nguồn, mã chập và giải mã, theo thứ tự từ trên xuống],
  alt: "Ảnh Scope ba tầng cho nguồn, tín hiệu sau mã hóa chập và tín hiệu sau giải mã Viterbi.",
) <h-chap-scope>

#photo(
  "bo-sung/chap-scope-rong.png",
  [Quan sát các chu kỳ lặp của nguồn, mã chập và giải mã Viterbi],
  alt: "Cửa sổ Scope mở rộng cho thấy ba vệt lặp lại trong lần mô phỏng 200 giây.",
) <h-chap-scope-wide>

#pagebreak(weak: true)
== Câu 3. So sánh BER trên kênh AWGN <chap-c3>

#heading(level: 3)[Thiết lập hai nhánh mô phỏng]

Theo Hình 7.4 của giáo trình #lec, cả hai nhánh nhận bit nguồn ở $1000 thin "bit/s"$, với chu kỳ mẫu $1 thin "ms"$ và mỗi mẫu mang một bit. Ở nhánh có mã, tín hiệu lần lượt qua bộ mã chập, bộ điều chế BPSK băng gốc, kênh AWGN, bộ giải điều chế BPSK và bộ giải mã Viterbi. Nhánh không mã bỏ qua hai khối mã hóa và giải mã. Hai nhánh dùng nguồn Bernoulli cùng giá trị khởi tạo 67 và khối AWGN cùng giá trị khởi tạo 42.

Hai khối AWGN được đặt cùng giá trị `Eb/No` tại mỗi điểm đo, cùng công suất tín hiệu vào $1 thin "W"$, một bit mỗi ký hiệu và một mẫu mỗi ký hiệu. Bộ giải điều chế BPSK lấy quyết định cứng như cấu hình bài điều chế số #lab5. Bộ `Error Rate Calculation` so sánh bit nguồn với bit thu sau khi đồng bộ. Đặt `Receive delay` là 10 cho nhánh có Viterbi, 0 cho nhánh không mã. Trong sơ đồ này, mỗi mẫu ở đầu ra bộ mã chứa một vectơ hai bit đưa trực tiếp vào bộ điều chế BPSK, nên không có khâu tách và gom lại cặp bit như ở Câu 2.

#photo(
  "awgn-model.png",
  [Hai nhánh BPSK qua AWGN. Nhánh trên có mã chập và Viterbi, nhánh dưới không mã],
  alt: "Hai nhánh điều chế và giải điều chế BPSK qua AWGN. Nhánh trên thêm mã chập và giải mã Viterbi.",
) <h-awgn-model>

#pagebreak(weak: true)
#heading(level: 3, numbering: none)[Điều chế BPSK và bù trễ tại bộ thu]

Hai bộ điều chế trong @h-bpsk-mod đều dùng lệch pha $0 thin "rad"$. Hai bộ giải điều chế giữ cùng lệch pha và dùng quyết định cứng như @h-bpsk-demod. @h-awgn-delay cho thấy giá trị bù trễ riêng của từng nhánh trước khi đưa kết quả ra `Display`.

#gallery(
  [Lệch pha của hai bộ điều chế BPSK băng gốc],
  (
    ("bpsk-1-dieu-che", [Nhánh có mã chập]),
    ("bpsk-2-dieu-che", [Nhánh không mã]),
  ),
) <h-bpsk-mod>

#gallery(
  [Giải điều chế BPSK bằng quyết định cứng ở hai nhánh],
  (
    ("bpsk-1-giai-dieu-che", [Nhánh có mã chập]),
    ("bpsk-2-giai-dieu-che", [Nhánh không mã]),
  ),
) <h-bpsk-demod>

#gallery(
  [Thiết lập trễ thu trước khi so sánh bit qua AWGN],
  (
    ("awgn-1-bu-tre", [Nhánh có mã, bù 10 mẫu]),
    ("awgn-2-bu-tre", [Nhánh không mã, bù 0 mẫu]),
  ),
) <h-awgn-delay>

#pagebreak(weak: true)
#heading(level: 3, numbering: none)[Cài đặt kênh AWGN ở hai nhánh]

Các cặp ảnh từ @h-awgn-cfg-0 đến @h-awgn-cfg-10 ghi lại tham số của hai khối kênh ở các mốc tiêu biểu trong phép quét từ $0$ đến $10 thin "dB"$. Trong mỗi cặp, chỉ số `AWGN Channel1` chỉ nhánh có mã chập và `AWGN Channel2` chỉ nhánh không mã.

#gallery(
  [Cài đặt hai kênh AWGN ở mức $0 thin "dB"$],
  (
    ("awgn-0db-kenh-1", [Nhánh có mã chập]),
    ("awgn-0db-kenh-2", [Nhánh không mã]),
  ),
) <h-awgn-cfg-0>

#gallery(
  [Cài đặt hai kênh AWGN ở mức $4 thin "dB"$],
  (
    ("awgn-4db-kenh-1", [Nhánh có mã chập]),
    ("awgn-4db-kenh-2", [Nhánh không mã]),
  ),
) <h-awgn-cfg-4>

#pagebreak(weak: true)
#heading(level: 3, numbering: none)[Cài đặt AWGN tại các mức từ 6 đến 10 dB]

#gallery(
  [Cài đặt hai kênh AWGN ở mức $6 thin "dB"$],
  (
    ("awgn-6db-kenh-1", [Nhánh có mã chập]),
    ("awgn-6db-kenh-2", [Nhánh không mã]),
  ),
) <h-awgn-cfg-6>

#gallery(
  [Cài đặt hai kênh AWGN ở mức $8 thin "dB"$],
  (
    ("awgn-8db-kenh-1", [Nhánh có mã chập]),
    ("awgn-8db-kenh-2", [Nhánh không mã]),
  ),
) <h-awgn-cfg-8>

#gallery(
  [Cài đặt hai kênh AWGN ở mức $10 thin "dB"$],
  (
    ("awgn-10db-kenh-1", [Nhánh có mã chập]),
    ("awgn-10db-kenh-2", [Nhánh không mã]),
  ),
) <h-awgn-cfg-10>

#pagebreak(weak: true)
#heading(level: 3)[Kết quả tại sáu mức năng lượng]

Mỗi lần chạy kéo dài $50 thin "s"$. Trong bảng, $E_b$ là năng lượng trên một bit đưa vào khối điều chế và $N_0$ là mật độ phổ công suất nhiễu. Kết quả được đọc từ ba phần tử của khối đo lỗi, gồm tỉ lệ lỗi bit, số bit lỗi $N_"lỗi"$ và số bit đã so sánh $N_"so"$.
$ "BER" = N_"lỗi"/N_"so". $ <eq-ber>
Do bù trễ Viterbi, số bit được so sánh ở nhánh có mã là $49 thin 991$, thấp hơn 10 bit so với $50 thin 001$ của nhánh không mã. Ví dụ, tại $4 thin "dB"$, nhánh có mã ghi nhận 5 lỗi, nên $5/(49 thin 991) approx 1","0002 times 10^(-4)$. Cùng mức đó, nhánh không mã ghi nhận 673 lỗi và đạt $673/(50 thin 001) approx 1","3460 times 10^(-2)$.

#tbl(
  layout(
    (1fr, 1.3fr, 1.48fr, 1.32fr, 1.58fr),
    table.header(
      [$E_b/N_0$ *(dB)*],
      [*Lỗi có mã*],
      [*BER có mã*],
      [*Lỗi không mã*],
      [*BER không mã*],
    ),
    [0],
    [1708],
    [$3","4166 times 10^(-2)$],
    [4060],
    [$8","1198 times 10^(-2)$],
    [2],
    [135],
    [$2","7005 times 10^(-3)$],
    [1917],
    [$3","8339 times 10^(-2)$],
    [4],
    [5],
    [$1","0002 times 10^(-4)$],
    [673],
    [$1","3460 times 10^(-2)$],
    [6],
    [0],
    [0],
    [133],
    [$2","6600 times 10^(-3)$],
    [8],
    [0],
    [0],
    [12],
    [$2","4000 times 10^(-4)$],
    [10],
    [0],
    [0],
    [0],
    [0],
  ),
  [Số bit lỗi và BER đo được theo mức $E_b/N_0$ cài đặt ở hai khối AWGN],
) <b-ber>

#heading(level: 3)[Nhận xét]

Trong @b-ber, BER của cả hai nhánh giảm khi tăng $E_b/N_0$. Tại $2 thin "dB"$, BER đo được của nhánh có mã thấp hơn khoảng 14 lần. Tại $4 thin "dB"$, mức giảm khoảng 135 lần. Ở $6$ và $8 thin "dB"$, nhánh có mã không ghi nhận lỗi trong số bit đã đo, còn nhánh không mã lần lượt có 133 và 12 lỗi. Giá trị 0 tại $10 thin "dB"$ ở cả hai nhánh chỉ có nghĩa là chưa quan sát thấy lỗi trong lần đo hữu hạn.

Mã chập sử dụng bit dư để Viterbi chọn đường đi trên lưới phù hợp nhất với chuỗi thu, nhờ đó giảm BER trong các điều kiện đã đo. Với $R_c=1/2$, để giữ tốc độ tin $1000 thin "bit/s"$, nhánh có mã phải truyền $2000 thin "bit/s"$ trên kênh và chấp nhận trễ giải mã. Bảng so sánh dùng cùng giá trị nhập vào hai khối AWGN. Mỗi ký hiệu BPSK ở nhánh có mã mang một bit mã, trong khi ở nhánh không mã, nó mang một bit tin. Vì vậy, các mức giảm BER trên gắn với cấu hình của Hình 7.4.

#pagebreak(weak: true)
#heading(level: 3, numbering: none)[Đối chiếu bảng BER với số đo trên Display]

Mỗi khung số ở @h-ber-display-2 và @h-ber-display-8 có ba dòng, theo thứ tự là BER, số bit lỗi và số bit đã so sánh. Trong ảnh, `4.999e+04` và `5e+04` là giá trị hiển thị rút gọn của $49 thin 991$ và $50 thin 001$. Các giá trị BER trong @b-ber được tính từ số đếm nguyên trước khi làm tròn.

#gallery(
  [Số đo trên `Display` tại $2$, $4$ và $6 thin "dB"$],
  (
    ("awgn-2db-display-1", [$2 thin "dB"$, có mã]),
    ("awgn-4db-display-1", [$4 thin "dB"$, có mã]),
    ("awgn-6db-display-1", [$6 thin "dB"$, có mã]),
    ("awgn-2db-display-2", [$2 thin "dB"$, không mã]),
    ("awgn-4db-display-2", [$4 thin "dB"$, không mã]),
    ("awgn-6db-display-2", [$6 thin "dB"$, không mã]),
  ),
  columns: 3,
  width: 62%,
) <h-ber-display-2>

#gallery(
  [Số đo trên `Display` tại $8$ và $10 thin "dB"$],
  (
    ("awgn-8db-display-1", [$8 thin "dB"$, có mã]),
    ("awgn-10db-display-1", [$10 thin "dB"$, có mã]),
    ("awgn-8db-display-2", [$8 thin "dB"$, không mã]),
    ("awgn-10db-display-2", [$10 thin "dB"$, không mã]),
  ),
  width: 42%,
) <h-ber-display-8>
