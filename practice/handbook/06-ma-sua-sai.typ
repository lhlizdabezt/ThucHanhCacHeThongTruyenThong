#import "config.typ": tab, tbl, ink, blue
#import "hinh-ly-thuyet.typ": nrz
#import "ten-khoi.typ": doi-chieu-khoi

= Bài 7. Mã khối, mã chập và đo BER <ma-sua-sai>

== Mã khối tuyến tính $(6,3)$

Một khung tin $m=(m_1,m_2,m_3)$ cho một từ mã $U$ dài 6 bit. Viết $G=[P | I_3]$. Ba bit kiểm tra đứng đầu, ba bit tin đứng cuối. Theo bài giảng, các phép cộng và nhân trên bit thực hiện theo modulo 2. [10, tr. 1–2]

$
  G &= mat(delim:"[", 1,1,0,1,0,0; 0,1,1,0,1,0; 1,0,1,0,0,1), \
  U &= m G
     = (m_1 ⊕ m_3, m_1 ⊕ m_2, m_2 ⊕ m_3, m_1,m_2,m_3).
$

Chẳng hạn, $m=(1,0,1)$ chọn hàng 1 và hàng 3 của $G$. Cộng từng cột cho $110100 ⊕ 101001 = 011101$. Có thể kiểm tra từng bit chẵn lẻ bằng thao tác Casio ở @casio.

#tbl(tab((1fr, 1.22fr, .62fr, 1fr, 1.22fr, .62fr),
  table.header([Tin], [Mã], [Trọng số], [Tin], [Mã], [Trọng số]),
  [000], [000000], [0], [100], [110100], [3],
  [001], [101001], [3], [101], [011101], [4],
  [010], [011010], [3], [110], [101110], [4],
  [011], [110011], [4], [111], [000111], [3],
), [Tám từ mã của mã khối tuyến tính trong giáo trình])

Hai từ mã khác nhau có tổng modulo 2 là một từ mã khác 0. Vì vậy khoảng cách Hamming nhỏ nhất bằng trọng số khác 0 nhỏ nhất, tức $d_"min"=3$. Mọi lỗi một hoặc hai bit đều làm thay đổi từ mã thành một chuỗi có đặc trưng khác 0. Mã bảo đảm sửa được một bit trên một từ mã. Trường hợp hai bit có thể dẫn tới sửa nhầm nếu bộ thu coi mọi đặc trưng tra được là lỗi đơn.

=== Ma trận kiểm tra, sửa lỗi và trích bit tin

$
  H &= [I_3 | P^T] = mat(delim:"[", 1,0,0,1,0,1; 0,1,0,1,1,0; 0,0,1,0,1,1), \
  G H^T &= P ⊕ P=0, quad r=U⊕e, quad s=r H^T=e H^T.
$

Tính ba phần tử $s_1=r_1⊕r_4⊕r_6$, $s_2=r_2⊕r_4⊕r_5$, $s_3=r_3⊕r_5⊕r_6$. Nếu $s=000$, bộ thu chấp nhận từ thu. Nếu $s$ trùng cột $i$ của $H$, lật bit thứ $i$ theo giả thiết có một lỗi. Sau đó lấy ba bit cuối của từ đã sửa. Đặc trưng `111` không trùng cột nào nên ngoài bảng lỗi đơn. Giá trị $s=000$ có thể xuất hiện cả khi nhiều bit lỗi làm $r$ biến thành từ mã hợp lệ khác.

#tbl(tab((1fr, 1.15fr, 1.03fr, 1.5fr),
  table.header([Bit lật], [Mẫu lỗi], [Đặc trưng], [Thao tác]),
  [0 bit], [000000], [000], [Chấp nhận từ thu],
  [1], [100000], [100], [Lật bit 1],
  [2], [010000], [010], [Lật bit 2],
  [3], [001000], [001], [Lật bit 3],
  [4], [000100], [110], [Lật bit 4],
  [5], [000010], [011], [Lật bit 5],
  [6], [000001], [101], [Lật bit 6],
), [Bảng đặc trưng và mẫu lỗi đơn])

== Hình 7.1. Dựng hệ thống mã khối không có kênh lỗi

#doi-chieu-khoi("Bernoulli Binary Generator", "Buffer", "Binary Linear Encoder", "Binary Linear Decoder", "Unbuffer", "Error Rate Calculation")

+ Đặt `Bernoulli Binary Generator` với xác suất 0 bằng $0","5$, một mẫu trên khung. Chọn `Sample time = 1` s cho câu 1 và `0.5` s cho câu 4. Câu 1 dùng thời gian chạy 1000 s.
+ Nối `Buffer` với kích thước 3, độ chồng lấn 0, đến `Binary Linear Encoder`. Điền cùng ma trận sinh cho Encoder và `Binary Linear Decoder`. Nối trực tiếp vectơ mã 6 bit sang Decoder ở sơ đồ không kênh. Chọn bảng giải mã tự động theo tham số giáo trình.
+ Tách một nhánh sau Encoder qua `Unbuffer` đến Scope để quan sát từng bit mã. Nối Decoder qua một `Unbuffer` khác để quan sát bit thu. Đưa cả nguồn và bit thu vào `Find Delay`, rồi bù số mẫu nguồn tương ứng trong `Error Rate Calculation`.
+ Trên Scope, xác định khung tin thật đầu tiên trước khi chọn từ mã. Ở cấu hình minh họa Hình 7.1, khối gom đầu tạo trễ 3 mẫu nguồn. Nguồn ở 1 bit/s có từ mã nối tiếp 2 bit/s. Nguồn ở 2 bit/s có từ mã nối tiếp 4 bit/s.

```simulink
Bernoulli Binary Generator
  Probability of a zero = 0.5
  Samples per frame = 1
  Sample time = 1 s hoặc 0.5 s
Buffer
  Output buffer size = 3
  Buffer overlap = 0
Binary Linear Encoder / Binary Linear Decoder
  Generator matrix = [[1 1 0; 0 1 1; 1 0 1] eye(3)]
Binary Linear Decoder
  Decoding table = 0
```

Nếu chọn khung $m=111$, tính được $U=000111$. Với tốc độ nguồn 1 bit/s, khung tin dài $3$ s, mỗi bit mã dài $0","5$ s. Giả sử $m$ xuất hiện trong $[0;3)$ s, từ mã xuất hiện trong $[3;6)$ s, đổi mức ở $4","5$ s. Với nguồn 2 bit/s, khung tin dài $1","5$ s, bit mã dài $0","25$ s, đổi mức ở $2","25$ s nếu từ mã bắt đầu tại $1","5$ s. Chuỗi tin giải mã là `111` trong cả hai trường hợp.

#figure(image("figures/khoi-1bps.png", width: 100%), caption: [Mô hình mã khối tuyến tính và các nhánh quan sát mã, bit thu và BER])

== Hình 7.2. Kênh BSC, lỗi đơn và lỗi kép

#doi-chieu-khoi("Binary Symmetric Channel", "Buffer", "Binary Linear Decoder", "Delay", "Scope")

+ Thiết lập nguồn $R_b=1000$ bit/s với `Sample time = 0.001` s và một mẫu trên khung. Nối `Buffer (3)` → `Binary Linear Encoder` → `Unbuffer` → `Binary Symmetric Channel` → `Buffer (6)` → `Binary Linear Decoder` → `Unbuffer`.
+ Trong kênh đặt `Error probability = 0.01` và bật cổng xuất vectơ lỗi. Nối vào Scope theo thứ tự nguồn tin, mã phát nối tiếp, mẫu lỗi, bit mã sau kênh và bit tin sau sửa. Nếu đề yêu cầu vệt sai lệch, thêm đường nguồn đã căn trễ để so với chuỗi thu.
+ Mỗi khung lưu $3$ bit tin trong $3$ ms. Sau `Unbuffer` bên phát có 6 bit mã, mỗi bit $0","5$ ms, tốc độ trên đường mã là $2000$ bit/s. Với sơ đồ này, tổng trễ hai bộ gom đo được là 6 mẫu nguồn. Dùng `Find Delay` làm kiểm tra khi đổi cấu hình, rồi đặt `Receive delay` trong bộ đo lỗi.
+ Để tìm ví dụ, chạy đến khi ngõ xuất lỗi có đúng một hoặc ít nhất hai xung trong *cùng* khoảng từ mã. Đánh dấu khung biên theo $3$ ms trước khi đếm. Xác suất lỗi $0","01$ của BSC áp dụng cho từng bit mã trước giải mã. BER sau giải mã do bộ đo tính trên bit tin.

#figure(image("figures/khoi-bsc-model.png", width: 100%), caption: [Mô hình mã khối qua BSC, có ngõ quan sát vị trí bit lỗi và đường bù trễ])

=== Câu 6. Khung thực nghiệm lỗi một bit

Từ khoảng $33$–$36$ ms của nguồn đọc được $m=011$. Khung mã $36$–$39$ ms là $U=110011$. Vệt lỗi trong đúng khung đó cho $e=100000$. Kết quả cần điền trên giấy là
$
  r = 110011 ⊕ 100000 = 010011, quad s=100.
$
Đặc trưng `100` chỉ bit 1. Lật bit 1 của $r$ cho $hat(U)=110011$, ba bit cuối là `011`. Dạng sóng thu ở dây tin, sau sửa, đọc trong khoảng $39$–$42$ ms. Xung lỗi cao trong nửa mili giây đầu khung mã.

=== Câu 7. Khung thực nghiệm có hai bit lỗi

Từ khoảng $99$–$102$ ms đọc $m=110$ và tính $U=101110$. Trong khung mã $102$–$105$ ms, hai xung lỗi ứng với bit 2 và bit 5, do đó $e=010010$ và
$
  r=101110 ⊕ 010010=111100, quad s=010 ⊕ 011 = 001.
$
Đặc trưng `001` giống đặc trưng lỗi đơn bit 3. Bộ giải mã lật bit 3, cho $hat(U)=110100$ và tin thu `100` trong khoảng $105$–$108$ ms. So với tin phát `110` còn sai bit tin thứ hai.

#figure(image("figures/khoi-hai-loi.png", width: 100%), caption: [Năm tín hiệu của khung lỗi kép với mã phát 101110, mẫu lỗi 010010 và tin thu 100])

== Hình 7.3. Mã chập $(7_8,5_8)$ và Viterbi

#doi-chieu-khoi("Repeating Sequence", "Rate Transition", "Convolutional Encoder", "Unbuffer", "Viterbi Decoder", "Find Delay")

Xét $k=1$, $n=2$ và hai tầng nhớ $M=2$, nên chiều dài ràng buộc $K=M+1=3$. Từ hai bộ sinh $7_8=111_2$ và $5_8=101_2$, nếu trạng thái trước dịch là $(a,b)$ với $a$ mới hơn $b$, ta có [10, tr. 2–3]
$
  (v_1,v_2)=(u ⊕ a ⊕ b, u ⊕ b), quad (a',b')=(u,a).
$

#tbl(tab((1.08fr, 1.6fr, 1.6fr),
  table.header([Trạng thái trước], [Nếu $u=0$ · mã và trạng thái sau], [Nếu $u=1$ · mã và trạng thái sau]),
  [00], [00 → 00], [11 → 10],
  [01], [11 → 00], [00 → 10],
  [10], [10 → 01], [01 → 11],
  [11], [01 → 01], [10 → 11],
), [Bảng chuyển dùng cho mã hóa và vẽ lưới Viterbi])

+ Dùng `Repeating Sequence` với thời gian `[1 2 3 4 5 6 7 8]` và dãy `[1 1 0 0 1 0 0 0]`. Tiếp theo đặt `Rate Transition` có chu kỳ ra 1 s để lấy theo mốc bit.
+ Khai báo trellis `poly2trellis(3,[7 5])` ở cả `Convolutional Encoder` và `Viterbi Decoder`. Chọn chế độ liên tục. Ở decoder chọn `Hard decision` và độ sâu truy hồi 10. Đặt `Unbuffer` sau Encoder để lần lượt đọc bit mã, rồi `Buffer (2)` trước Viterbi. Đặt thời gian mô phỏng 200 s.
+ Trên Scope hiển thị nguồn sau đổi nhịp, bit mã nối tiếp và bit giải mã. Mỗi bước phát 2 bit mã. Với $R_b=1$ bit/s, có $R_c=1/2$, $R_"mã"=2$ bit/s và mỗi bit mã dài $0","5$ s.
+ Với đúng đường `Unbuffer`–`Buffer` của Hình 7.3, đo thấy tổng trễ 11 mẫu nguồn. Trong đó Viterbi liên tục trễ 10 mẫu do truy hồi, thao tác nối tiếp rồi gom lại đóng góp một mẫu nguồn. Đồng bộ hai chuỗi trước khi tính BER. Nếu đưa khung nguyên từ bộ mã hóa đến bộ giải mã, đo lại theo đường mới.

#figure(image("figures/chap-model.png", width: 100%), caption: [Mô hình nguồn lặp, mã chập, ghép lại cặp bit mã và giải mã Viterbi])

#figure(image("figures/chap-scope-bai7.png", width: 100%),
  caption: [Scope thực hành Bài 7. Ba vệt từ trên xuống là bit tin, bit mã và bit giải mã. Phóng vùng đầu để thấy lần chuyển mức đầu của vệt thu trễ 11 s so với vệt tin khi nguồn chạy 1 bit/s.])

#tbl(tab((.67fr, .82fr, 1.38fr, 1.1fr, 1.21fr),
  table.header([Bước], [Bit vào], [Trạng thái trước], [Cặp bit ra], [Trạng thái sau]),
  [1], [1], [00], [11], [10],
  [2], [1], [10], [01], [11],
  [3], [0], [11], [01], [01],
  [4], [0], [01], [11], [00],
  [5], [1], [00], [11], [10],
  [6], [0 đuôi], [10], [10], [01],
  [7], [0 đuôi], [01], [11], [00],
), [Từng bước mã hóa khối thử 11001 có thêm hai bit đuôi])

Với $u_1=1$ ở trạng thái `00`, $v_1=1⊕0⊕0=1$ và $v_2=1⊕0=1$. Ở bước 2, trạng thái trước dịch là `10`, nên mã là `01`. Làm tương tự đến hết bản tin, viết `11 01 01 11 11`, tức *`1101011111`*. Hai bit 0 sau bản tin cho thêm `10 11` và đưa thanh ghi về `00`. Khi so khớp dạng sóng, chia trục thời gian thành các ô $0","5$ s và dùng các vạch 1 s để kiểm tra từng cặp.

#figure(nrz(
  (1,1,0,1,0,1,1,1,1,1,1,0,1,1),
  [Mức bit mã],
  ticks: ((0,[0]),(2,[1]),(4,[2]),(6,[3]),(8,[4]),(10,[5]),(12,[6]),(14,[7])),
), caption: [Dạng sóng của năm bit tin 11001 và hai bit đuôi theo trellis của bài giảng])

=== Giải thích quyết định cứng và truy hồi

Viterbi xét các đường đi trên lưới. Với quyết định cứng, mỗi cặp bit thu so với cặp của một nhánh theo số vị trí khác nhau. Cộng chi phí dọc đường, giữ đường có tổng nhỏ nhất đến mỗi trạng thái, rồi truy ngược theo chế độ được thiết lập. Ví dụ kiểm tra nhận `11 00 01` từ trạng thái ban đầu `00`. Sau ba bước có bảng sau.

#tbl(tab((1.45fr,1fr,1fr,1fr,1fr),
  table.header([Cặp đã đọc], [00], [01], [10], [11]),
  [Ban đầu], [0], [–], [–], [–],
  [11], [2], [–], [0], [–],
  [00], [2], [1], [4], [1],
  [01], [2], [1], [2], [3],
), [Chi phí Hamming tích lũy theo trạng thái, dấu gạch là trạng thái chưa đến được])

Nếu chọn trạng thái cuối tự do, chi phí thấp nhất là 1 ở trạng thái `01`. Truy hồi theo các nhánh `00 → 10 → 11 → 01` cho bit tin `110` và chuỗi mã dự đoán `11 01 01`. Chênh lệch đúng một bit ở cặp thứ hai. Nếu đề cho trạng thái kết thúc, bắt đầu truy hồi tại đúng trạng thái ấy. [10, tr. 3], [12]

#pagebreak(weak: true)
== Hình 7.4. So sánh có mã chập và không mã

+ Chọn tốc độ tin $1000$ bit/s, chu kỳ nguồn $0","001$ s, một mẫu/khung. Nhánh có mã đi theo thứ tự `Bernoulli Binary Generator` → `Convolutional Encoder` → `BPSK Modulator Baseband` → `AWGN Channel` → `BPSK Demodulator Baseband` → `Viterbi Decoder` → so lỗi với nguồn. Nối khung cặp bit trực tiếp tại các ngõ thích hợp.
+ Nhánh không mã bỏ cặp Encoder/Viterbi khỏi tuyến, còn điều chế, AWGN, giải điều chế và bộ đếm. Mỗi bộ giải điều chế BPSK dùng cùng pha tham chiếu ở cặp phát–thu, chọn quyết định cứng.
+ Cài AWGN hai nhánh ở chế độ `Eb/No`, một bit trên ký hiệu BPSK, một mẫu trên ký hiệu và công suất tham chiếu 1 W của ký hiệu chuẩn hóa. Với cấu hình trong giáo trình, đo và bù 10 mẫu nguồn ở nhánh có mã, 0 ở nhánh không mã.
+ Đặt cùng từng giá trị $E_b\/N_0$ từ 0 đến 10 dB theo bảng. Ở mỗi lần chạy lấy ba số từ `Error Rate Calculation` theo thứ tự BER, số lỗi, số bit so sánh. So sánh trên cùng mốc cài đặt và ghi rõ độ dài lần chạy.

#figure(image("figures/chap-awgn-model.png", width: 100%), caption: [Hai nhánh BPSK qua AWGN trong MATLAB Simulink, với và không với mã chập])

=== Ghi số lỗi, số bit đã đo và kết luận

#tbl(tab((.84fr, 1.02fr, 1.29fr, 1.07fr, 1.29fr),
  table.header([Mức dB], [Lỗi có mã], [BER có mã], [Lỗi không mã], [BER không mã]),
  [0], [1708], [$3","4166 times 10^(-2)$], [4060], [$8","1198 times 10^(-2)$],
  [2], [135], [$2","7005 times 10^(-3)$], [1917], [$3","8339 times 10^(-2)$],
  [4], [5], [$1","0002 times 10^(-4)$], [673], [$1","3460 times 10^(-2)$],
  [6], [0], [0], [133], [$2","6599 times 10^(-3)$],
  [8], [0], [0], [12], [$2","4000 times 10^(-4)$],
  [10], [0], [0], [0], [0],
), [Lần kiểm chứng 50 s theo cấu hình Hình 7.4 trên R2025b])

Mẫu số tương ứng là 49 991 và 50 001 bit. Ví dụ tại 4 dB, chia $5/49 thin 991$ và $673/50 thin 001$ để điền hai ô. BER đo ở nhánh có mã thấp hơn tại cùng giá trị cài đặt này. Khi số lỗi đếm được bằng 0, ghi rõ số bit đã so sánh. Với $R_c=1/2$, để duy trì tốc độ tin $1000$ bit/s, nhánh có mã cần tốc độ bit mã tương đương $2000$ bit/s. Trong bảng, bit tham chiếu cho AWGN ở nhánh có mã là bit đi vào BPSK, tức bit mã. Nhận xét vì vậy gắn với cách đặt mức và bù trễ của Hình 7.4.
