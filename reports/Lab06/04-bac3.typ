#import "config.typ": *

= Mở rộng bậc 3 và so sánh hiệu quả

== Phần 2 – Câu 3: Chương trình mở rộng bậc 3

Mở rộng bậc 3 ghép ba bit nguồn liên tiếp thành một ký hiệu, nên bảng chữ cái có tám phần tử từ `000` đến `111`. Ví dụ đối chiếu trong báo cáo giữ $n=10$ để dùng cùng bản tin với bậc 2. Vì 10 không chia hết cho 3, lần tái lập thêm hai bit 0 ở cuối, mã hóa bốn khối rồi loại đúng hai bit đệm sau khi giải mã.

#step(1)[Xử lý chiều dài trước khi định dạng.]

Chọn số bit đệm $r$ sao cho $0 <= r < 3$ và $N=n+r$ chia hết cho 3. Lệnh `r = mod(3-mod(n,3),3)` cho $r=2$ khi $n=10$, đồng thời cho $r=0$ nếu chiều dài ban đầu đã chia hết cho 3. Chuỗi sau đệm có $N=12$ bit:

#output("x = [0 1 0 0 0 1 0 0 0 0]\nr = 2\nxpad = [0 1 0 0 0 1 0 0 0 0 0 0]")

#capture(
  "14-m3-padding",
  [Giữ mười bit nguồn và thêm hai bit 0 ở cuối; vùng màu nhạt bên phải đánh dấu các bit đệm],
)

Đệm không thay thế các bit nguồn. Sau giải mã, phải dùng chiều dài gốc để lấy `xhpad(1:n)`. Không xóa tùy ý tất cả số 0 cuối chuỗi, vì chúng có thể là dữ liệu gốc. Trong thí nghiệm này, $n=10$ là thông số đã biết ở cả hai phía.

#step(2)[Thực hiện chương trình bậc 3.]

#codefile("mo_rong_bac3")

Chương trình thực hành ở trên sinh 15 bit và dùng thứ tự ký hiệu của bài giảng. Để tái lập bảng mã và chuỗi bit minh họa trong báo cáo, dùng bản tin mười bit và thứ tự nhãn tăng dần trong `replay_huffman_example.m`. Bảng sau trình bày kích thước dữ liệu của ví dụ mười bit.

#tbl(
  tab(
    (4.6cm, 1fr),
    [*Lệnh hoặc nhóm lệnh*],
    [*Giải thích thay đổi so với bậc 2*],
    [`r`, `xpad`, `N`],
    [Tính số bit đệm, nối bit 0 và ghi nhận chiều dài mới để chia hết cho 3.],
    [`xpad(1:3:N-2)`],
    [Lấy bit thứ nhất của mỗi bộ ba; có $N/3=4$ phần tử.],
    [`xpad(2:3:N-1)`],
    [Lấy bit thứ hai của mỗi bộ ba.],
    [`xpad(3:3:N)`],
    [Lấy bit thứ ba của mỗi bộ ba.],
    [`reshape(...,N/3,3)`],
    [Điền ba nhóm vị trí theo cột, tạo ma trận $4 times 3$; mỗi hàng là ba bit liên tiếp.],
    [`bi2de(...,'left-msb')'`],
    [Chuyển mỗi bộ ba sang số nguyên 0–7 và tạo véc-tơ hàng.],
    [`sig = t + 1`],
    [Đổi giá trị 0–7 thành nhãn ký hiệu 1–8.],
    [`symbols = 1:8`],
    [Trong ví dụ, duyệt tám nhãn theo thứ tự tăng dần. Chương trình thực hành đặt nhãn 5 trước nhãn 4 và đổi vị trí xác suất tương ứng.],
    [`prob = [...]`],
    [Tính tích xác suất của từng bộ ba; mỗi xác suất theo đúng vị trí của nhãn tương ứng.],
    [`huffmandict`, `huffmanenco`, `huffmandeco`],
    [Giữ nguyên ba hàm của đề; đầu vào lúc này là nguồn mở rộng bậc 3.],
    [`de2bi(th,3,'left-msb')`],
    [Khôi phục đúng ba bit ở mỗi hàng, kể cả các số 0 đứng đầu.],
    [`xhpad = zeros(1,N)`],
    [Cấp sẵn chuỗi thu 12 bit, gồm dữ liệu và bit đệm.],
    [Vòng lặp và ba phép gán],
    [Đưa các cột 1, 2, 3 về các vị trí $3i-2$, $3i-1$, $3i$; chạy đủ bốn khối.],
    [`xh = xhpad(1:n)`],
    [Giữ 10 bit đầu để loại đúng hai bit đệm.],
    [`isequal`, `H`, `eta`, `disp`],
    [Kiểm tra khôi phục và hiển thị các chỉ tiêu theo cùng cách với bậc 2.],
    align: left,
  ),
  [Giải thích các lệnh thay đổi trong chương trình mở rộng bậc 3],
)

== Bảng mã và các chuỗi bậc 3

#step(1)[Ghép chuỗi nguồn thành các bộ ba.]

Sau đệm, bốn khối lần lượt là `010 | 001 | 000 | 000`. Với bộ ba $(b_1,b_2,b_3)$ và quy ước `left-msb`, phép đổi nhị phân là:

$ t = 4b_1 + 2b_2 + b_3, quad s = t+1. $

Do đó `t = [2 1 0 0]` và `sig = [3 2 1 1]`. Hai số 0 ở cuối hàng thứ tư của ma trận là bit đệm, không phải hai bit nguồn mới.

#capture(
  "15-m3-groups",
  [Bốn bộ ba và nhãn ký hiệu tương ứng; hai ô cuối của khối 4 là bit đệm],
)

#step(2)[Tính phân bố của nguồn mở rộng.]

Ví dụ, $P(000)=0.8^3=0.512$, $P(001)=0.8^2 times 0.2=0.128$ và $P(111)=0.2^3=0.008$. Mọi bộ ba có cùng số bit 1 đều có cùng xác suất vì các bit độc lập và cùng phân bố.

#tbl(
  tab(
    (1.4cm, 1.6cm, 3.4cm, 2cm, 2cm),
    [*Ký hiệu*],
    [*Bộ ba*],
    [*Tích xác suất*],
    [*Xác suất*],
    [*Từ mã*],
    [1],
    [`000`],
    [$0.8^3$],
    [0.512],
    [`0`],
    [2],
    [`001`],
    [$0.8 times 0.8 times 0.2$],
    [0.128],
    [`110`],
    [3],
    [`010`],
    [$0.8 times 0.2 times 0.8$],
    [0.128],
    [`101`],
    [4],
    [`011`],
    [$0.8 times 0.2 times 0.2$],
    [0.032],
    [`11110`],
    [5],
    [`100`],
    [$0.2 times 0.8 times 0.8$],
    [0.128],
    [`100`],
    [6],
    [`101`],
    [$0.2 times 0.8 times 0.2$],
    [0.032],
    [`11101`],
    [7],
    [`110`],
    [$0.2 times 0.2 times 0.8$],
    [0.032],
    [`11100`],
    [8],
    [`111`],
    [$0.2^3$],
    [0.008],
    [`11111`],
  ),
  [Xác suất và bảng mã Huffman bậc 3 do MATLAB trả về],
)

Kiểm tra tổng xác suất:

$ 0.512 + 3 times 0.128 + 3 times 0.032 + 0.008 = 1. $

#capture(
  "16-m3-prob",
  [Phân bố lý thuyết của tám bộ ba; bộ ba 000 chiếm xác suất 0.512],
)

#step(3)[Kiểm tra các phép ghép trên cây Huffman.]

Chọn lần lượt hai nút nhỏ nhất trong danh sách đã cập nhật:

$
  0.008 + 0.032 & = 0.040, \
  0.032 + 0.032 & = 0.064, \
  0.040 + 0.064 & = 0.104, \
  0.104 + 0.128 & = 0.232, \
  0.128 + 0.128 & = 0.256, \
  0.232 + 0.256 & = 0.488, \
  0.488 + 0.512 & = 1.
$

Độ dài từ mã theo thứ tự `000` đến `111` là $(1,3,3,5,3,5,5,5)$. Cây dưới đây được dựng theo chính các từ mã trong bảng MATLAB; nhánh 0 và 1 được giữ nguyên khi đọc chuỗi mã.

#capture(
  "17-m3-tree",
  [Cây Huffman bậc 3; các từ mã dài 5 bit thuộc bốn bộ ba có xác suất nhỏ nhất],
)

#step(4)[Mã hóa và giải mã bản tin.]

Tra bốn ký hiệu `3 2 1 1` nhận các từ mã `101 | 110 | 0 | 0`. Nối lại được chuỗi 8 bit `10111000`.

#output(
  "sig = [3 2 1 1]\nhcode = [1 0 1 1 1 0 0 0]\nlength(hcode) = 8\ndhsig = [3 2 1 1]",
)

#capture(
  "18-m3-encoded",
  [Chuỗi mã bậc 3 gồm 8 bit, được chia thành bốn từ mã để kiểm tra],
)

Giải mã `101` thành ký hiệu 3, `110` thành ký hiệu 2, hai bit `0` thành hai ký hiệu 1. Trừ 1 và đổi sang nhị phân ba bit thu lại ma trận các hàng `010`, `001`, `000`, `000`. Ghép các hàng theo thứ tự tạo `xhpad = 010001000000`; lấy 10 bit đầu khôi phục đúng `x = 0100010000`.

#output("xhpad = [0 1 0 0 0 1 0 0 0 0 0 0]\nxh = [0 1 0 0 0 1 0 0 0 0]\nok = 1")

#capture(
  "19-m3-recovered",
  [Chuỗi thu bậc 3 sau loại hai bit đệm trùng chuỗi nguồn mười bit],
)

== Chiều dài trung bình và hiệu suất bậc 3

Từ phân bố và độ dài trong bảng mã:

$
  macron(L)_3 & = 0.512 times 1 + 3 times 0.128 times 3 \
              & quad + (3 times 0.032 + 0.008) times 5 \
              & = 0.512 + 1.152 + 0.520 \
              & = 2.184 " bit/khối".
$

Entropy của một khối ba bit được tính trực tiếp:

$
  H_3 & = -0.512 log_2(0.512) - 3 times 0.128 log_2(0.128) \
      & quad - 3 times 0.032 log_2(0.032) - 0.008 log_2(0.008) \
      & approx 2.165784 " bit/khối".
$

Đồng thời $H_3=3H(X)$, cho phép kiểm tra lại phép cộng. Tốc độ và hiệu suất lý thuyết là:

$
    R_3 & = 2.184 / 3 = 0.728 " bit mã/bit nguồn", \
  eta_3 & = 2.165784284662 / 2.184 times 100% \
        & approx 99.165947%.
$

#result[*Kết quả lý thuyết bậc 3:* $macron(L)_3=2.184$ bit/khối; $R_3=0.728$ bit mã/bit nguồn; $eta_3 approx 99.165947%$.]

== So sánh bậc 2 và bậc 3

#step(1)[So sánh trên các khối nguồn đầy đủ.]

#tbl(
  tab(
    (1fr, 3.2cm, 3.2cm),
    [*Đại lượng*],
    [*Bậc 2*],
    [*Bậc 3*],
    [Số ký hiệu mở rộng],
    [4],
    [8],
    [Số bit nguồn/khối],
    [2],
    [3],
    [$H_m$, bit/khối],
    [1.443856],
    [2.165784],
    [$macron(L)_m$, bit mã/khối],
    [1.560000],
    [2.184000],
    [$R_m$, bit mã/bit nguồn],
    [0.780000],
    [0.728000],
    [$eta_m$, %],
    [92.554884],
    [99.165947],
  ),
  [So sánh các chỉ tiêu lý thuyết trên các khối nguồn đầy đủ],
)

Chiều dài 2.184 bit/khối của bậc 3 lớn hơn 1.56 bit/khối của bậc 2 vì mỗi khối chứa nhiều bit nguồn hơn. So sánh đúng phải chuẩn hóa về một bit nguồn: tốc độ giảm từ 0.78 xuống 0.728, tức giảm 0.052 bit mã/bit nguồn, tương đương khoảng 6.666667% so với bậc 2.

#capture(
  "20-rate",
  [Tốc độ mã lý thuyết sau chuẩn hóa về một bit nguồn: bậc 3 thấp hơn bậc 2],
)

Hiệu suất tăng từ 92.554884% lên 99.165947%, tức tăng 6.611063 điểm phần trăm. Nguồn mở rộng bậc 3 phân bố xác suất thành nhiều mức hơn, nên độ dài nguyên của từ mã phù hợp với phân bố nguồn hơn. Kết quả này áp dụng cho nguồn độc lập và các khối đầy đủ đang xét.

#capture(
  "21-efficiency",
  [Hiệu suất bộ mã tính theo entropy khối và chiều dài trung bình của từng bậc],
)

#step(2)[So sánh đúng bản tin 10 bit đã mô phỏng.]

Với cùng chuỗi `0100010000`, bậc 2 tạo 9 bit mã còn bậc 3 tạo 8 bit mã. Bậc 3 giảm thêm 1 bit mã đối với riêng chuỗi này, dù phải đệm hai số 0 trước khi chia khối. Mức giảm so với 10 bit gốc lần lượt là 10% và 20%; cả hai chưa tính thông tin phụ trợ.

#tbl(
  tab(
    (1fr, 3.2cm, 3.2cm),
    [*Đại lượng đo trên bản tin*],
    [*Bậc 2*],
    [*Bậc 3*],
    [Số bit gốc],
    [10],
    [10],
    [Số bit đệm],
    [0],
    [2],
    [Số khối được mã hóa],
    [5],
    [4],
    [Chiều dài `hcode`],
    [9 bit],
    [8 bit],
    [Bit mã/bit nguồn gốc],
    [0.9],
    [0.8],
    [Chuỗi thu sau bỏ đệm],
    [`0100010000`],
    [`0100010000`],
    [Kết quả `isequal`],
    [1],
    [1],
  ),
  [So sánh kết quả đo trên cùng bản tin mười bit],
)

#pagebreak()
#step(3)[Xét ảnh hưởng của đệm khi bản tin ngắn.]

Không thể suy ra rằng bậc 3 luôn truyền ít bit hơn bậc 2 với mọi bản tin 10 bit. Sau đệm, khối cuối của bậc 3 có dạng `x(10)00`, chỉ nhận `000` với xác suất 0.8 hoặc `100` với xác suất 0.2. Khối này không tuân theo phân bố của tám bộ ba độc lập đầy đủ. Chiều dài mã trung bình riêng của khối cuối là:

$ macron(L)_("cuối") = 0.8 times 1 + 0.2 times 3 = 1.4 " bit". $

Vì ba khối đầu là các khối đầy đủ, số bit mã kỳ vọng cho bản tin 10 bit ở bậc 3 bằng:

$ E[B_3] = 3 times 2.184 + 1.4 = 7.952 " bit". $

Trong khi đó, bậc 2 chia hết bản tin thành năm khối đầy đủ:

$ E[B_2] = 5 times 1.56 = 7.8 " bit". $

Do đó, trên tập bản tin 10 bit với cách đệm này, tốc độ kỳ vọng lần lượt là 0.7952 và 0.78 bit mã/bit nguồn gốc. Bậc 3 nhỉnh hơn 0.152 bit mã/bản tin về chi phí kỳ vọng, dù có hiệu suất lý thuyết tốt hơn trên khối đầy đủ. Kết quả 8 bit và 9 bit của lần chạy cụ thể không mâu thuẫn với kết luận kỳ vọng này.

#result[*Nhận xét:* bậc 3 hiệu quả hơn theo chỉ tiêu lý thuyết của nguồn mở rộng; lợi ích trên bản tin ngắn còn phụ thuộc chuỗi nguồn, chiều dài bản tin và cách xử lý phần dư.]

Trong cả hai phép so sánh, bảng mã và chiều dài gốc được xem là thông số dùng chung. Nếu phải truyền thêm chúng, tổng số bit thực sự trao đổi sẽ tăng. Báo cáo không đồng nhất số bit tải tin sau mã hóa với toàn bộ chi phí của một hệ thống truyền dẫn có đóng khung.
