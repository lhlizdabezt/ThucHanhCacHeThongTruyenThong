#import "config.typ": *

= Mã hóa nguồn mở rộng bậc 2

== Phần 2 – Câu 1: Giải thích từng dòng chương trình

Chương trình tạo 10 bit nhị phân độc lập với xác suất bit 1 bằng 0.2, ghép hai bit liên tiếp thành một ký hiệu, mã hóa Huffman rồi thực hiện các phép biến đổi ngược để khôi phục 10 bit. Dưới đây là chương trình của đề, bổ sung bộ sinh có trạng thái cố định và các lệnh tính chỉ tiêu để trả lời Câu 2.

#codefile("mo_rong_bac2")

#pagebreak()
Giải thích các lệnh theo thứ tự thực hiện:

#tbl(
  tab(
    (4.4cm, 1fr),
    [*Lệnh*],
    [*Tác dụng và kích thước dữ liệu*],
    [`clear all`],
    [Xóa các biến cũ trong vùng làm việc trước khi chạy chương trình.],
    [`rng(...)`],
    [Cố định bộ sinh ngẫu nhiên để tái lập kết quả; đây là lệnh bổ sung cho mục đích kiểm chứng.],
    [`n = 10`],
    [Đặt chiều dài chuỗi nguồn bằng 10 bit; số này chia hết cho 2.],
    [`p = 0.2`],
    [Đặt xác suất bit 1 bằng 0.2; xác suất bit 0 bằng 0.8.],
    [`binornd(1,p,[1 n])`],
    [Tạo véc-tơ hàng kích thước $1 times 10$ từ phân bố nhị thức với một phép thử, tức các bit Bernoulli.],
    [`x(1:2:n-1)`],
    [Lấy các bit ở vị trí 1, 3, 5, 7, 9, tạo một hàng có 5 phần tử.],
    [`x(2:2:n)`],
    [Lấy các bit ở vị trí 2, 4, 6, 8, 10, cũng có 5 phần tử.],
    [`reshape(...,n/2,2)`],
    [Nối nhóm vị trí lẻ với nhóm vị trí chẵn rồi điền theo cột thành ma trận $5 times 2$. Mỗi hàng chứa một cặp bit liên tiếp của `x`.],
    [`bi2de(xp,'left-msb')'`],
    [Chuyển mỗi hàng hai bit thành số nguyên 0–3 với bit trọng số lớn nhất ở bên trái; chuyển vị kết quả thành véc-tơ hàng.],
    [`sig = t + 1`],
    [Đổi miền giá trị 0–3 thành ký hiệu 1–4, khớp `symbols`.],
    [`symbols = [1 2 3 4]`],
    [Khai báo bốn ký hiệu mở rộng ứng với `00`, `01`, `10`, `11`.],
    [`prob = [...]`],
    [Nhân xác suất các bit độc lập để tạo phân bố của bốn cặp bit; tổng bằng 1.],
    [`huffmandict`],
    [Tạo bảng mã và chiều dài trung bình từ mô hình xác suất lý thuyết.],
    [`huffmanenco`],
    [Nối các từ mã của năm ký hiệu, tạo véc-tơ bit có chiều dài thay đổi.],
    [`huffmandeco`],
    [Khôi phục năm ký hiệu 1–4 bằng chính bảng mã phía phát.],
    [`th = dhsig - 1`],
    [Đổi các ký hiệu đã khôi phục về số nguyên 0–3.],
    [`de2bi(th,2,'left-msb')`],
    [Chuyển mỗi số nguyên thành đúng hai bit, tạo ma trận $5 times 2$ có cùng quy ước trọng số phía phát.],
    [`xh = zeros(1,n)`],
    [Cấp sẵn véc-tơ hàng 10 phần tử cho chuỗi bit thu.],
    [`for i = 1:1:n/2`],
    [Lặp qua năm hàng của ma trận bit sau giải mã.],
    [`xh(2*i-1)=xph(i,1)`],
    [Đưa bit cột 1 của hàng $i$ về vị trí lẻ $2i-1$.],
    [`xh(2*i)=xph(i,2)`],
    [Đưa bit cột 2 của cùng hàng về vị trí chẵn $2i$.],
    [`end`],
    [Kết thúc vòng lặp ghép lại chuỗi bit.],
    [`ok = isequal(x,xh)`],
    [Kiểm tra chuỗi thu đúng cả giá trị và kích thước của chuỗi phát; tương đương phép so sánh cuối trong đề.],
    [`H`, `eta`],
    [Tính entropy và hiệu suất từ `prob`, `L`; các lệnh bổ sung này phục vụ yêu cầu Câu 2.],
    [`disp(...)`],
    [Hiển thị chuỗi nguồn, chuỗi mã, chuỗi thu, kết quả kiểm tra và các chỉ tiêu.],
    inset: (x: 5pt, y: 2pt),
    align: left,
  ),
  [Giải thích đầy đủ chương trình tạo, mã hóa và khôi phục nguồn mở rộng bậc 2],
  breakable: true,
)

Phép `reshape` trong đề dựa trên cách MATLAB điền phần tử theo cột. Không thể thay phần bên trong bằng nguyên véc-tơ `x` mà vẫn giữ kích thước $5 times 2$: khi đó các hàng sẽ ghép bit cách nhau 5 vị trí, không còn là hai bit liên tiếp. Việc tách vị trí lẻ và chẵn trước khi định dạng chính là để giữ đúng thứ tự nguồn.

== Phần 2 – Câu 2: Các chuỗi ở từng bước

#step(1)[Ghi nhận chuỗi bit nguồn thực tế.]

Với trạng thái bộ sinh đã nêu, MATLAB tạo chuỗi:

#output("x = [0 1 0 0 0 1 0 0 0 0]")

Chuỗi này có 2 bit 1 trong 10 bit. Tần suất 0.2 trùng tham số nguồn trong lần chạy này; kết quả trùng nhau không phải điều kiện bắt buộc của phép sinh ngẫu nhiên.

#capture(
  "08-m2-source",
  [Chuỗi nguồn mười bit của lần chạy tái lập, trước khi ghép khối bậc 2],
)

#step(2)[Ghép cặp và đổi sang ký hiệu mở rộng.]

Chuỗi nguồn được chia thành năm cặp `01 | 00 | 01 | 00 | 00`. Phép đổi trọng số `left-msb` cho một cặp $(b_1,b_2)$ là $t=2b_1+b_2$; nhãn dùng trong bảng mã là $s=t+1$.

$
  x_p = mat(0, 1; 0, 0; 0, 1; 0, 0; 0, 0), quad
  t = vec(1, 0, 1, 0, 0)^T, quad
  "sig" = vec(2, 1, 2, 1, 1)^T.
$

Các véc-tơ trong biểu thức trên được viết có ký hiệu chuyển vị để biểu diễn hàng, đúng dạng của biến `t` và `sig` trong chương trình.

#capture(
  "09-m2-groups",
  [Năm cặp bit liên tiếp và nhãn ký hiệu sau phép cộng 1],
)

#step(3)[Tính xác suất và tạo bảng mã bậc 2.]

Vì các bit nguồn độc lập, xác suất của mỗi cặp bằng tích xác suất của hai bit:

$
  P(00) & = 0.8 times 0.8 = 0.64, \
  P(01) & = 0.8 times 0.2 = 0.16, \
  P(10) & = 0.2 times 0.8 = 0.16, \
  P(11) & = 0.2 times 0.2 = 0.04.
$

Trong đề, hai phần tử giữa của `prob` được viết `p*(1-p)` và `(1-p)*p`; do phép nhân giao hoán, cả hai đều bằng 0.16 và không làm thay đổi phân bố ứng với `01`, `10`.

#capture(
  "10-m2-prob",
  [Phân bố lý thuyết của bốn cặp bit; cặp 00 có xác suất lớn nhất],
)

Ghép 0.04 với một xác suất 0.16 được 0.20; ghép 0.20 với xác suất 0.16 còn lại được 0.36; ghép 0.36 với 0.64 được 1. MATLAB trả về bảng mã sau, trong đó hai cặp đồng xác suất `01` và `10` có độ dài khác nhau nhưng chiều dài trung bình vẫn được tính từ đúng bảng mã đang dùng.

#tbl(
  tab(
    (1.6cm, 2cm, 2.5cm, 2.5cm, 2cm),
    [*Ký hiệu*],
    [*Cặp bit*],
    [*Xác suất*],
    [*Từ mã*],
    [*Độ dài*],
    [1],
    [`00`],
    [0.64],
    [`0`],
    [1],
    [2],
    [`01`],
    [0.16],
    [`100`],
    [3],
    [3],
    [`10`],
    [0.16],
    [`11`],
    [2],
    [4],
    [`11`],
    [0.04],
    [`101`],
    [3],
  ),
  [Bảng mã Huffman của nguồn mở rộng bậc 2],
)

#capture(
  "11-m2-tree",
  [Cây Huffman bậc 2; nhãn lá là cặp bit nguồn và xác suất],
)

#step(4)[Tra mã của năm khối và nối bit.]

Với `sig = [2 1 2 1 1]`, tra bảng cho các từ mã `100 | 0 | 100 | 0 | 0`. Khi bỏ dấu phân cách:

#output("sig = [2 1 2 1 1]\nhcode = [1 0 0 0 1 0 0 0 0]\nlength(hcode) = 9")

#capture(
  "12-m2-encoded",
  [Chuỗi mã bậc 2 gồm 9 bit; hai khối 01 dùng 3 bit, ba khối 00 dùng 1 bit],
)

#step(5)[Giải mã rồi ghép lại chuỗi nguồn.]

Đọc chuỗi mã lần lượt theo cây cho `100 → 2`, `0 → 1`, `100 → 2`, `0 → 1`, `0 → 1`. Trừ 1 nhận `th = [1 0 1 0 0]`; chuyển về nhị phân thu lại các hàng `01`, `00`, `01`, `00`, `00`. Vòng lặp đặt từng hàng về các vị trí $2i-1$ và $2i$ của véc-tơ `xh`.

#output(
  "dhsig = [2 1 2 1 1]\nth = [1 0 1 0 0]\nxh = [0 1 0 0 0 1 0 0 0 0]\nok = 1",
)

#capture(
  "13-m2-recovered",
  [Chuỗi bit sau giải mã bậc 2 trùng chuỗi nguồn ở cả mười vị trí],
)

== Chiều dài trung bình và hiệu suất bậc 2

Thay xác suất và độ dài từ mã của nguồn mở rộng bậc 2 vào công thức chiều dài trung bình:

$
  macron(L)_2 & = 0.64 times 1 + 0.16 times 3 + 0.16 times 2 + 0.04 times 3 \
              & = 0.64 + 0.48 + 0.32 + 0.12 = 1.56 " bit/khối".
$

Mỗi khối chứa hai bit nguồn nên:

$ R_2 = 1.56 / 2 = 0.78 " bit mã/bit nguồn". $

Tính entropy trực tiếp từ bốn xác suất:

$
  H_2 & = -0.64 log_2(0.64) - 2 times 0.16 log_2(0.16) \
      & quad - 0.04 log_2(0.04) \
      & approx 1.443856 " bit/khối".
$

Giá trị này cũng bằng $2 H(X)$ với $H(X)$ ở @eq-binary-entropy. Hiệu suất bộ mã là:

$ eta_2 = 1.443856189775 / 1.56 times 100% approx 92.554884%. $

#result[*Kết quả lý thuyết bậc 2:* $macron(L)_2=1.56$ bit/khối; $R_2=0.78$ bit mã/bit nguồn; $eta_2 approx 92.554884%$.]

== Phân biệt chỉ tiêu lý thuyết và bản tin 10 bit

Bản tin đang xét có hai cặp `01` và ba cặp `00`, nên số bit mã thực tế là:

$ B_2 = 2 times 3 + 3 times 1 = 9 " bit". $

Chiều dài trung bình quan sát trên năm khối là $9/5=1.8$ bit/khối; tốc độ quan sát là $9/10=0.9$ bit mã/bit nguồn. Cả hai khác các giá trị lý thuyết 1.56 và 0.78 vì phân bố năm khối thực tế khác mô hình $(0.64,0.16,0.16,0.04)$.

So với việc truyền trực tiếp 10 bit gốc, chuỗi mã này giảm 1 bit, tức 10% số bit tải tin. Con số 10% là mức giảm của bản tin cụ thể, còn 92.554884% là hiệu suất lý thuyết của bộ mã. Không dùng hai đại lượng này thay cho nhau.
