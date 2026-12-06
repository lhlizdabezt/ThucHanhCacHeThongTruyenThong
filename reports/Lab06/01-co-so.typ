#import "config.typ": *

= Mục tiêu và cơ sở thực hiện

== Phạm vi bài thực hành

Bài thực hành khảo sát mã hóa nguồn Huffman theo tài liệu “Bài 6: Mã hóa nguồn Huffman” của học phần [1]. Báo cáo giải lần lượt hai câu của Phần 1 và ba câu của Phần 2; các phép ghép xác suất, bảng mã, chuỗi phát và chuỗi khôi phục được trình bày cùng kết quả kiểm tra bằng MATLAB.

#tbl(
  tab(
    (2.4cm, 1fr, 3.4cm),
    [*Vị trí trong đề*],
    [*Nội dung cần hoàn thành*],
    [*Vị trí báo cáo*],
    [Phần 1, Câu 1],
    [Tạo bảng mã 7 ký hiệu; tính từ mã ký hiệu 4 và kiểm tra.],
    [Mục 2.1],
    [Phần 1, Câu 2],
    [Giải thích từng lệnh tạo bảng mã, mã hóa, giải mã và so sánh.],
    [Mục 2.2],
    [Phần 2, Câu 1],
    [Giải thích chương trình nguồn nhị phân mở rộng bậc 2.],
    [Mục 3.1],
    [Phần 2, Câu 2],
    [Xác định các chuỗi; tính chiều dài trung bình và hiệu suất bậc 2.],
    [Mục 3.2–3.4],
    [Phần 2, Câu 3],
    [Viết chương trình bậc 3; tính các chỉ tiêu và so sánh.],
    [Chương 4],
  ),
  [Đối chiếu nội dung báo cáo với năm câu hỏi trong đề bài],
)

Lab 06 yêu cầu trực tiếp các lệnh MATLAB để tạo và kiểm tra mã Huffman. Vì vậy, phần chương trình trong báo cáo sử dụng đúng nhóm hàm được đề bài chỉ định: `huffmandict`, `huffmanenco`, `huffmandeco`, `reshape`, `bi2de`, `de2bi` và `binornd`. Không đưa mô hình điều chế của các bài trước vào bài mã hóa nguồn này.

== Thuật toán Huffman theo bài giảng

#step(1)[Sắp xếp xác suất và chọn hai giá trị nhỏ nhất.]

Liệt kê các ký hiệu theo xác suất giảm dần. Hai ký hiệu có xác suất thấp nhất được ghép thành một nút mới. Xác suất của nút mới bằng tổng xác suất của hai nút thành phần.

#step(2)[Cập nhật danh sách và tiếp tục ghép.]

Đưa nút mới trở lại danh sách, sắp xếp lại rồi tiếp tục chọn hai xác suất nhỏ nhất. Quá trình kết thúc khi chỉ còn nút gốc có xác suất bằng 1. Đây là đúng ba thao tác nêu trong phần lý thuyết của bài giảng [1].

#step(3)[Gán bit cho các nhánh và đọc từ gốc đến lá.]

Gán 0 và 1 cho hai nhánh tại mỗi nút. Từ mã của một ký hiệu là dãy bit dọc đường từ gốc đến lá mang ký hiệu đó. Không có lá nào là nút tổ tiên của lá khác; do đó không từ mã nào là tiền tố của một từ mã khác. Bộ giải mã có thể đọc lần lượt các bit cho đến khi gặp một lá rồi trở về gốc để đọc ký hiệu tiếp theo.

Nếu có các xác suất bằng nhau, thứ tự chọn nút hoặc cách gán 0–1 có thể làm các chuỗi mã khác nhau. Trong báo cáo, bảng mã và chuỗi bit luôn sử dụng nhất quán kết quả của `huffmandict` trên MATLAB R2025b. Câu 1 còn được đối chiếu trực tiếp với cây mã trong bài giảng.

== Các đại lượng cần tính

Với xác suất $p_i$ và độ dài từ mã $ell_i$, chiều dài trung bình được tính bằng tổng có trọng số:

$ macron(L) = sum_(i=1)^M p_i ell_i. $ <eq-length>

Entropy và hiệu suất được dùng để trả lời trực tiếp yêu cầu đánh giá bộ mã của Phần 2:

$
  H(X) = -sum_(i=1)^M p_i log_2(p_i), quad eta = H(X) / macron(L) times 100%.
$ <eq-entropy>

Trong đó $M$ là số ký hiệu của bảng chữ cái nguồn; $H(X)$ và $macron(L)$ phải có cùng đơn vị trước khi lấy tỉ số. Với nguồn nhị phân có các bit độc lập, $P(1)=0.2$ và $P(0)=0.8$, ta có:

$ H(X) = -0.8 log_2(0.8) - 0.2 log_2(0.2) approx 0.721928. $ <eq-binary-entropy>

Khi ghép $m$ bit liên tiếp thành một ký hiệu mở rộng, xác suất của khối là tích các xác suất bit. Vì các bit độc lập, entropy của khối bằng $m$ lần entropy của một bit:

$
  H_m = m H(X), quad R_m = macron(L)_m / m, quad eta_m = H_m / macron(L)_m times 100%.
$ <eq-block>

Đơn vị của $macron(L)_m$ là bit mã/khối; đơn vị của $R_m$ là bit mã/bit nguồn. Cần phân biệt chúng với chiều dài `length(hcode)` đo được trên một bản tin cụ thể. Tần suất của một bản tin ngắn không nhất thiết trùng với phân bố xác suất dùng để thiết kế bộ mã.

== Điều kiện mô phỏng và cách đọc kết quả

Hệ thống trong đề chỉ gồm mã hóa và giải mã nguồn; không có khối gây lỗi kênh. Phía phát và phía thu dùng cùng bảng mã, cùng thứ tự bit `left-msb` và cùng quy ước ghép khối. Với bậc 3, phía thu biết chiều dài gốc $n$ để bỏ đúng số bit đệm sau giải mã.

Nguồn ngẫu nhiên được giữ nguyên $n=10$ và $p=0.2$ như đề bài. Lệnh bổ sung `rng(, 'twister')` cố định trạng thái bộ sinh để có thể lặp lại kết quả và so sánh hai bậc trên cùng một chuỗi. Chuỗi thu được trong lần chạy kiểm chứng là `0100010000`; việc cố định bộ sinh không thay đổi xác suất thiết kế của nguồn.
