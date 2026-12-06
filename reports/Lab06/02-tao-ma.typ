#import "config.typ": *

= Tạo bảng mã, mã hóa và giải mã

== Phần 1 – Câu 1: Từ mã của ký hiệu 4

Đề bài cho bảy ký hiệu `symbols = [1 2 3 4 5 6 7]` với xác suất tương ứng `prob = [0.34 0.23 0.19 0.1 0.07 0.06 0.01]`. Tổng xác suất bằng 1 nên có thể tạo bảng mã trực tiếp.

#capture("01-q1-prob", [Phân bố xác suất của bảy ký hiệu nguồn ở Phần 1, Câu 1])

#step(1)[Ghép tuần tự các xác suất nhỏ nhất.]

Các bước ghép dưới đây đi từ lá về gốc. Nút $A$ gồm hai ký hiệu 6 và 7; ở bước 2, xác suất nút $A$ bằng xác suất ký hiệu 5.

#tbl(
  tab(
    (1cm, 1fr, 4.4cm),
    [*Bước*],
    [*Hai nút được ghép*],
    [*Nút mới*],
    [1],
    [Ký hiệu 7 và 6],
    [$A: 0.01 + 0.06 = 0.07$],
    [2],
    [Ký hiệu 5 và nút $A$],
    [$B: 0.07 + 0.07 = 0.14$],
    [3],
    [Ký hiệu 4 và nút $B$],
    [$C: 0.10 + 0.14 = 0.24$],
    [4],
    [Ký hiệu 3 và 2],
    [$D: 0.19 + 0.23 = 0.42$],
    [5],
    [Nút $C$ và ký hiệu 1],
    [$E: 0.24 + 0.34 = 0.58$],
    [6],
    [Nút $D$ và $E$],
    [$0.42 + 0.58 = 1$],
  ),
  [Các phép ghép xác suất để tạo mã Huffman cho nguồn bảy ký hiệu],
)

#step(2)[Đọc đường đi đến ký hiệu 4.]

Theo cách gán nhánh trong hình mẫu của bài giảng, từ gốc đi qua nút có xác suất 0.58 nhận bit 0; từ nút 0.58 đến nút 0.24 nhận bit 1; từ nút 0.24 đến lá ký hiệu 4 nhận bit 1. Đọc từ gốc đến lá được chuỗi `011`, có độ dài 3 bit.

#capture(
  "02-q1-tree",
  [Cây Huffman theo bảng mã MATLAB; số trên cạnh là bit nhánh, nhãn lá ghi ký hiệu và xác suất],
)

#tbl(
  tab(
    (1.7cm, 2.2cm, 3.5cm, 2cm),
    [*Ký hiệu*],
    [*Xác suất*],
    [*Từ mã*],
    [*Độ dài*],
    [1],
    [0.34],
    [`00`],
    [2],
    [2],
    [0.23],
    [`10`],
    [2],
    [3],
    [0.19],
    [`11`],
    [2],
    [4],
    [0.10],
    [`011`],
    [3],
    [5],
    [0.07],
    [`0100`],
    [4],
    [6],
    [0.06],
    [`01010`],
    [5],
    [7],
    [0.01],
    [`01011`],
    [5],
  ),
  [Bảng mã bảy ký hiệu; kết quả trùng ví dụ trong bài giảng],
)

#step(3)[Kiểm tra bằng chương trình MATLAB.]

#codefile("phan1_cau1")

Hai lệnh đầu khai báo bảng chữ cái và xác suất theo cùng thứ tự. Lệnh `huffmandict` trả về bảng ô hai cột: cột 1 là ký hiệu, cột 2 là véc-tơ bit của từ mã [2]. Biến `L` nhận chiều dài trung bình do hàm trả về. So với lệnh trong đề, việc nhận thêm `L` chỉ giúp kiểm tra, không làm thay đổi bảng mã.

Biểu thức `dict{4,:}` truy cập nội dung của cả hai ô ở hàng 4. Nó hiển thị ký hiệu `4` và véc-tơ bit `[0 1 1]`. `dict` là biến bảng ô đã tạo, không phải một hàm riêng. Nếu chỉ cần từ mã, có thể đọc ô `dict{4,2}`.

#output("dict{4,1} = 4\ndict{4,2} = [0 1 1]\nL = 2.450000")

#result[*Kết quả Câu 1:* ký hiệu 4 được mã hóa thành `011`, chiều dài 3 bit; kết quả tính theo cây và kết quả MATLAB trùng nhau.]

#capture(
  "03-q1-length",
  [Độ dài các từ mã: ba ký hiệu có xác suất lớn nhất dùng 2 bit, hai ký hiệu hiếm nhất dùng 5 bit],
)

Kiểm tra thêm bằng tổng có trọng số cho kết quả:

$
  macron(L) & = (0.34+0.23+0.19) times 2 + 0.10 times 3 \
            & quad + 0.07 times 4 + (0.06+0.01) times 5 \
            & = 1.52 + 0.30 + 0.28 + 0.35 = 2.45.
$

Từ đó $H approx 2.382788$ bit/ký hiệu và $eta approx 97.256651%$. Đây là kiểm tra bổ sung cho bảng mã, không phải kết quả thay thế yêu cầu tính riêng từ mã ký hiệu 4.

== Phần 1 – Câu 2: Giải thích chương trình

Đề bài cho chuỗi gồm 10 ký hiệu và mô hình xác suất $P(1)=0.1$, $P(2)=0.1$, $P(3)=0.8$. Chương trình dưới đây giữ nguyên dữ liệu của đề; chỉ nhận thêm đầu ra `L` để kiểm tra chiều dài trung bình.

#codefile("phan1_cau2")

#tbl(
  tab(
    (1cm, 4.3cm, 1fr),
    [*Dòng*],
    [*Lệnh hoặc biến*],
    [*Giải thích*],
    [1],
    [`sig`],
    [Lưu chuỗi đầu vào gồm 10 ký hiệu; có tám ký hiệu 3, một ký hiệu 1 và một ký hiệu 2.],
    [2],
    [`symbols`],
    [Liệt kê ba giá trị mà nguồn có thể phát.],
    [3],
    [`p`],
    [Khai báo xác suất theo thứ tự của `symbols`; tổng bằng 1.],
    [4],
    [`huffmandict`],
    [Tạo bảng mã Huffman; `L` là độ dài trung bình tính theo `p`.],
    [5],
    [`dict{:,:}`],
    [Hiển thị nội dung của tất cả ô: các ký hiệu và véc-tơ từ mã tương ứng.],
    [6],
    [`huffmanenco`],
    [Tra từ mã cho từng ký hiệu trong `sig`, rồi nối chúng theo thứ tự để tạo `hcode`.],
    [7],
    [`huffmandeco`],
    [Đọc chuỗi mã với cùng bảng `dict`, khôi phục các ký hiệu vào `dhsig`.],
    [8],
    [`isequal`],
    [So sánh cả kích thước và giá trị hai mảng; trả về đúng nếu `dhsig` trùng `sig`.],
    align: left,
  ),
  [Giải thích từng dòng chương trình ở Phần 1, Câu 2],
)

#capture(
  "04-q2-source",
  [Chuỗi mười ký hiệu của đề bài; ký hiệu 3 xuất hiện tám lần],
)

#step(1)[Lập bảng mã từ ba xác suất.]

Ghép hai xác suất 0.1 thành nút 0.2, sau đó ghép 0.2 với 0.8 thành gốc. MATLAB cho bảng mã `1 → 11`, `2 → 10`, `3 → 0`. Ký hiệu phổ biến nhất 3 chỉ cần 1 bit, còn hai ký hiệu còn lại cần 2 bit.

#capture(
  "05-q2-tree",
  [Cây mã cho nguồn ba ký hiệu; lá 3 nằm ngay dưới gốc nên có từ mã một bit],
)

#step(2)[Mã hóa lần lượt và nối chuỗi.]

Tra từng ký hiệu của `sig` theo bảng mã vừa xác định:

#tbl(
  tab(
    (1.4cm, 1fr, 1fr),
    [*Vị trí*],
    [*Ký hiệu nguồn*],
    [*Từ mã*],
    [1],
    [3],
    [`0`],
    [2],
    [3],
    [`0`],
    [3],
    [1],
    [`11`],
    [4],
    [3],
    [`0`],
    [5],
    [3],
    [`0`],
    [6],
    [3],
    [`0`],
    [7],
    [3],
    [`0`],
    [8],
    [3],
    [`0`],
    [9],
    [2],
    [`10`],
    [10],
    [3],
    [`0`],
  ),
  [Tra cứu từng từ mã để mã hóa chuỗi ở Phần 1, Câu 2],
)

Giữ các ranh giới từ mã để kiểm tra, chuỗi được viết là `0 | 0 | 11 | 0 | 0 | 0 | 0 | 0 | 10 | 0`. Các dấu phân cách chỉ phục vụ trình bày; chuỗi truyền thực tế gồm 12 bit liên tiếp.

#output(
  "hcode = [0 0 1 1 0 0 0 0 0 1 0 0]\ndhsig = [3 3 1 3 3 3 3 3 2 3]\nisequal(sig,dhsig) = 1",
)

#capture(
  "06-q2-encoded",
  [Chuỗi mã 12 bit được chia theo mười ký hiệu nguồn để kiểm tra phép nối từ mã],
)

#step(3)[Giải mã từ trái sang phải.]

Hai bit `0` đầu tiên lần lượt giải mã thành hai ký hiệu 3. Tiếp theo, `11` giải mã thành ký hiệu 1. Năm bit `0` tiếp theo cho năm ký hiệu 3; `10` cho ký hiệu 2; bit `0` cuối cho ký hiệu 3. Kết quả là đúng chuỗi nguồn đã cho. Sự khôi phục này dựa trên tính tiền tố và việc sử dụng cùng bảng mã [3], [4].

#capture(
  "07-q2-recovered",
  [Chuỗi trước mã hóa và chuỗi sau giải mã trùng nhau ở đủ mười vị trí],
)

Chiều dài trung bình và chiều dài bản tin được kiểm tra riêng:

$
  macron(L) & = 0.1 times 2 + 0.1 times 2 + 0.8 times 1 = 1.2, \
          B & = 1 times 2 + 1 times 2 + 8 times 1 = 12 " bit".
$

Với mã nhị phân độ dài cố định cho ba ký hiệu, mỗi ký hiệu cần 2 bit, nên 10 ký hiệu cần 20 bit. Chuỗi Huffman này cần 12 bit, ít hơn 8 bit, tức giảm 40% số bit tải tin trong phép so sánh trên. Chưa tính chi phí truyền bảng mã hoặc thông tin đóng khung.

#result[*Kết quả Câu 2:* `hcode = 001100000100`; `dhsig` khôi phục đúng 10 ký hiệu; `isequal(sig,dhsig) = 1`.]
