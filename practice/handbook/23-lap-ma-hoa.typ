#import "config.typ": tab, tbl
#import "ten-khoi.typ": doi-chieu-khoi

== Mã khối tuyến tính (6,3). Cổng mã, cổng lỗi và cổng tin <lap-ma-khoi>

#doi-chieu-khoi("Bernoulli Binary Generator", "Buffer", "Binary Linear Encoder", "Unbuffer", "Binary Symmetric Channel", "Binary Linear Decoder", "Error Rate Calculation")

+ Kéo `Bernoulli Binary Generator`, đặt xác suất 0 bằng 0,5, một mẫu/khung, đầu ra `double`. Để tái hiện Hình 7.2, đặt `Initial seed` theo tham số và điền 67. Tốc độ nguồn 1 bit/s, 2 bit/s hoặc 1000 bit/s tương ứng chu kỳ `1`, `0.5` hoặc `1/1000` s.
+ Đặt `Buffer` đầu tiên với `Output buffer size = 3`, `Buffer overlap = 0`, giá trị đầu 0. Nối nguồn → Buffer → `Binary Linear Encoder`. Điền đúng `Generator matrix (binary K-by-N matrix)` bằng `[[1 1 0; 0 1 1; 1 0 1] eye(3)]`. Kéo `Binary Linear Decoder`, nhập cùng ma trận chính xác theo thứ tự cột và `Decoding table = 0` để tạo bảng giải mã theo ma trận.
+ Hình 7.1 nối thẳng vector 6 bit từ Encoder sang Decoder. Rẽ ngõ Encoder qua một `Unbuffer` để quan sát bit mã nối tiếp. Dùng một `Unbuffer` khác sau Decoder để đọc bit tin đã khôi phục. Đấu `Scope` với nguồn, bit mã, bit thu. Nối nguồn tới Tx và bit thu tới Rx của `Error Rate Calculation`, cùng hai cổng của `Find Delay`. Dùng `Receive delay = 3` mẫu tin cho mô hình gốc, đo lại nếu đường gom khung thay đổi.
+ Hình 7.2 nối ngõ Encoder vào `Unbuffer` rồi vào `Binary Symmetric Channel`. Chọn `Error probability = 0.01`, bật `Output error vector` và dùng `Initial seed = 42` cho lần đối chiếu. Ngõ ra 1 là dữ liệu đã qua kênh. Nối nó tới `Buffer` cỡ 6, chồng lấp 0, rồi đến Decoder. Ngõ ra 2 là vectơ lỗi. Nối trực tiếp sang một cổng Scope dành cho vệt đó. Chuỗi tin thu lấy sau `Unbuffer` của Decoder.
+ Đặt `Scope` có tối thiểu năm ngõ theo thứ tự nguồn, bit mã trước kênh, vectơ lỗi, bit mã sau kênh, bit tin sau giải mã. Theo Hình 7.2, nếu cần hai ngõ bổ sung, nối đầu ra `Add` dấu `+-` vào cổng 6 và nguồn gốc vào cổng 7. Cổng dương của Add nhận tin thu, cổng âm nhận nguồn qua `Delay` dài 6 mẫu. Với bộ đếm lỗi đã bù trễ trong tham số `Receive delay = 6`, dây Tx lấy *trực tiếp* từ nguồn. Dây Rx lấy tin thu.
+ Chạy thử 1 s cho cấu hình BSC 1000 bit/s. Phóng một cửa sổ chứa vài khung, mỗi khung 3 ms, mỗi bit mã 0,5 ms. Tìm một khung có đúng một lỗi và một khung có ít nhất hai lỗi. Lấy cả năm vệt cùng mốc thời gian. Đối chiếu đặc trưng và kết quả sửa theo @ma-sua-sai. Nếu đầu ra đang là vector 6 phần tử, kiểm tra vị trí ghép Buffer và Unbuffer trước khi đo nhịp nối tiếp.

```simulink
Nguồn → Buffer (3) → Binary Linear Encoder → Unbuffer
Unbuffer → Binary Symmetric Channel/1 ngõ vào
Ngõ dữ liệu BSC (1) → Buffer (6) → Binary Linear Decoder → Unbuffer → Rx
Ngõ vectơ lỗi BSC (2) → Scope/3
Nguồn trực tiếp → Tx; bit tin thu → Rx
```

== Mã chập. Dây nối tiếp, trellis và nhánh Viterbi <lap-ma-chap>

#doi-chieu-khoi("Repeating Sequence", "Rate Transition", "Convolutional Encoder", "Unbuffer", "Buffer", "Viterbi Decoder", "Find Delay", "Scope")

+ Đặt `Repeating Sequence` bên trái và `Rate Transition` kế tiếp. Điền `Time values` và `Output values` từ dòng tương ứng bên dưới. Tín hiệu đưa vào bộ mã lấy từ `Rate Transition`. Nhập `Output port sample time` bằng đúng chu kỳ bit tin. Mỗi thời điểm lấy mẫu của bộ mã phải nhận 0 hoặc 1.
+ Nối tiếp `Convolutional Encoder`. Nhập `Trellis structure` theo bảng, chọn `Operation mode = Continuous`, giữ trạng thái ban đầu 0, tắt `Specify initial state via input port` và `Puncture code`. Cấu hình cơ bản chỉ có một cổng tin vào, một cổng vector mã ra. Nối cổng ra sang `Unbuffer` để thấy lần lượt $v_1,v_2$ hoặc $v_1,v_2,v_3$.
+ Ở đề có giải mã, rẽ ngõ nối tiếp vào `Buffer`. Nhập `Output buffer size = n`, `Buffer overlap = 0`. Nối ngõ Buffer vào `Viterbi Decoder`. Nhập cùng `Trellis structure`, chọn `Decision type = Hard decision`, `Traceback depth = 10`, `Operation mode = Continuous`. Bỏ `Punctured code`, cổng erasures và cổng reset trong mạch cơ bản.
+ `Scope/1` nối sau Rate Transition và `Scope/2` nối sau Unbuffer. Nếu có Viterbi, thêm `Scope/3` từ ngõ bit đã giải mã. Hai dãy nguồn–thu cũng đi đến hai cổng của `Find Delay` và hai cổng Tx/Rx của `Error Rate Calculation`. Với cấu hình Hình 7.3, dùng `Receive delay = 11` mẫu tin, gồm 1 mẫu do nối tiếp rồi gom lại và 10 mẫu truy hồi. Nếu đề chỉ mã hóa như Đề mẫu 2, hai cổng Scope là đủ.

#tbl(
  tab(
    (1.15fr, 1.59fr, 1.57fr, 1.1fr),
    table.header([Trường hợp], [`Time values` và `Output values`], [Trellis], [Nhịp ra, bước solver]),
    [Bài 7, Hình 7.3],
    [`[1 2 3 4 5 6 7 8]` \ `[1 1 0 0 1 0 0 0]`],
    [`poly2trellis(3,[7 5])`],
    [1 s, 0,5 s.],
    [Đề mẫu 2],
    [`(0:6)/10` \ `[1 0 1 1 0 0 1]`],
    [`poly2trellis(4,[15 12 4])`],
    [0,1 s, `1/30` s.],
    [L10],
    [`(0:6)/20` \ `[1 0 0 1 1 0 1]`],
    [`poly2trellis(3,[7 5])`],
    [0,05 s, `1/40` s.],
  ),
  [Nguồn lặp và thiết lập bộ mã chập để đọc từng bit],
)

Với `Fixed-step` và solver rời rạc, nhập bước ở cột cuối để đồng thời bắt nhịp bit tin và bit mã. Đề mẫu 2 dừng tại 0,6 s, đọc sáu khe trong $0 <= t < 0","6$ s để nhận `110 101 100 111 111 110`. Khi có Viterbi, chạy thêm đủ thời gian để bit tin cuối cần đối chiếu đi qua khối truy hồi. Ở đề có bit đuôi, xác định rõ mốc kết thúc tin và mốc kết thúc phần đuôi trước khi vẽ. Xem bảng trạng thái tại @sample-chap-2 và @ma-sua-sai.

Khi đổi tốc độ khiến Encoder báo đầu vào phải là nhị phân, đặt `Relay` ngay sau `Rate Transition`, hai ngưỡng 0,5, ngõ ra 1 và 0, cùng chu kỳ bit tin. Dây sau Relay đi tới Encoder, Scope và cổng phát của bộ đo. Cách quyết định mức dùng lại khối ở Bài 5, giúp loại bỏ sai số nội suy trước cổng nhị phân của Encoder. L30 sử dụng cấu hình này.

== Hai tuyến BPSK qua AWGN. So sánh có mã và không mã <lap-ber-chap>

+ Đặt hai `Bernoulli Binary Generator` giống nhau với `Probability of a zero = 0.5`, `Sample time = 1/1000`, `Samples per frame = 1`, `Output data type = double`. Để tái hiện Hình 7.4, đặt hai giá trị hạt giống nguồn cùng 67. Ví dụ ngắn dùng `Stop time = 0.3` s kiểm tra kết nối, phép đo tại bài giảng dùng `50` s và đủ số bit để lập bảng.
+ Tuyến trên nối nguồn → `Convolutional Encoder` với `poly2trellis(3,[7 5])` → `BPSK Modulator Baseband` → `AWGN Channel` → `BPSK Demodulator Baseband` → `Viterbi Decoder`. Nối vector mã trực tiếp sang BPSK và vector bit quyết định trực tiếp sang Viterbi. Viterbi dùng cùng trellis, liên tục, quyết định cứng, truy hồi 10. Hai khối BPSK đặt pha 0, khối giải điều biến chọn quyết định cứng.
+ Tuyến dưới nối nguồn → `BPSK Modulator Baseband` → `AWGN Channel` → `BPSK Demodulator Baseband`. Hai kênh cùng `Mode = Signal to noise ratio (Eb/No)`, `Number of bits per symbol = 1`, công suất 1 W. Tắt `Specify symbol duration in seconds` và nhập `Samples per symbol = 1`. Dùng cùng mức theo bảng đề. Nếu cần lặp kết quả theo seed, ở `Random number source` chọn `mt19937ar with seed` và nhập 42 cho từng kênh.
+ Đi dây đo riêng cho mỗi tuyến. `Tx` lấy từ chính nguồn của tuyến đó. `Rx` tuyến trên nhận từ Viterbi và đặt `Receive delay = 10`. `Rx` tuyến dưới nhận từ bộ giải điều biến BPSK và đặt `Receive delay = 0`. Mỗi bộ đếm nối một `Display`. Mỗi `Find Delay` dùng cùng hai điểm với bộ đếm tuyến đó. Có thể chọn bước rời rạc `0.001` s khi cả hai tuyến giữ khung, `Stop time = 50` s cho lượt đo mẫu.
+ Ghi mỗi mức dB thành hai hàng số lỗi/tổng bit đã so sánh hoặc hai cụm cột tương ứng. Kênh của tuyến trên tham chiếu bit *đã mã hóa* tại đầu vào BPSK. Cùng một giá trị ô Eb/No là cùng cách đặt trong Hình 7.4. Với đề yêu cầu nhận xét về tốc độ, ghi thêm hai bit mã trên một bit tin và phần trễ Viterbi. Bảng số đếm thực nghiệm nằm ở @ma-sua-sai.

== Huffman. Nhập nhóm nguồn và đối chiếu chuỗi thu <lap-huffman>

+ Ghi bậc mở rộng và số bit tin. Đệm đến đủ nhóm, đổi nhóm nhị phân thành nhãn thập phân cộng 1. Trong bậc ba, giữ thứ tự `[1 2 3 5 4 6 7 8]` và xếp xác suất khớp từng nhãn.
+ Chạy `huffmandict`, `huffmanenco`, `huffmandeco` theo @huffman. So dãy nhãn phát–thu. Sau khi đổi nhãn về các bit, cắt phần đệm khỏi chuỗi thu.
+ Ghi bảng xác suất, lượt ghép cây, từng từ mã, luồng bit nối tiếp, tin khôi phục và hiệu suất. Dùng cùng một bảng mã ở hai đầu.

#metadata(none) <lap-mo-hinh-cuoi>
