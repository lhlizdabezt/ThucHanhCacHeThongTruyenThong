#import "config.typ": tab, tbl, step
#import "hinh-ly-thuyet.typ": tree

= Bài 6. Mã hóa nguồn Huffman <huffman>

Bài giảng yêu cầu lập bảng mã bằng cách ghép hai xác suất nhỏ nhất, dùng các hàm Huffman của MATLAB để kiểm tra và mở rộng nguồn nhị phân lên khối hai và ba bit. Dưới đây dùng cùng thứ tự bit và bảng mã ở cả hai đầu. [9, tr. 1–3]

== Cách làm tay và cách trình bày

+ Liệt kê từng ký hiệu với xác suất tương ứng rồi kiểm tra tổng bằng 1. Với nhóm $m$ bit độc lập, mỗi mẫu nhóm có xác suất bằng tích xác suất các bit trong nhóm.
+ Chọn hai nút còn lại có xác suất nhỏ nhất. Ghi tổng của chúng, đưa nút mới trở lại danh sách, rồi sắp lại. Thực hiện đến nút gốc có xác suất 1.
+ Gán 0 và 1 cho hai nhánh của từng nút. Đọc đường từ gốc tới lá để lấy từ mã. Khi hai nút bằng xác suất, giữ một quy tắc xếp nhất quán. Cách gán nhánh hoặc đổi thứ tự nút đồng xác suất có thể cho bảng khác với cùng độ dài trung bình.
+ Mã hóa bằng cách nối từ mã theo thứ tự ký hiệu xuất hiện. Giải mã bằng cách đọc từ gốc đến lá, chép ký hiệu tìm được, rồi quay lại gốc. Không từ mã nào là tiền tố của từ mã khác vì tất cả từ mã kết thúc tại lá.

Với $p_i$ là xác suất và $ell_i$ là độ dài của từ mã thứ $i$, viết đủ công thức và đơn vị ở phần tính hiệu suất.

$
  macron(L) = sum_i p_i ell_i, quad H=-sum_i p_i log_2 p_i, quad eta = H / macron(L) times 100%.
$

Với $H_m$ và $macron(L)_m$ đều tính cho một nhóm $m$ bit nguồn, $eta_m=H_m/macron(L)_m times 100%$. Khi so sánh theo một bit nguồn, dùng $macron(L)_m/m$. Độ dài luồng mã của một bản tin đã cho bằng tổng độ dài các từ mã *xuất hiện trong bản tin đó*.

== Phần 1, câu 1. Bảng mã bảy ký hiệu

Các xác suất giảm dần là $0","34$, $0","23$, $0","19$, $0","10$, $0","07$, $0","06$, $0","01$. Mỗi dòng dưới đây ghi đúng hai nút nhỏ nhất tại thời điểm ghép.

#tbl(tab((.52fr, 2.32fr, 1.33fr),
  table.header([Lần], [Hai nút được ghép], [Nút mới]),
  [1], [6 và 7], [$0","06+0","01=0","07$],
  [2], [5 và (6, 7)], [$0","07+0","07=0","14$],
  [3], [4 và (5, 6, 7)], [$0","10+0","14=0","24$],
  [4], [3 và 2], [$0","19+0","23=0","42$],
  [5], [(4, 5, 6, 7) và 1], [$0","24+0","34=0","58$],
  [6], [Hai nhóm còn lại], [$0","42+0","58=1$],
), [Sáu lần ghép của nguồn bảy ký hiệu trong Bài 6])

#figure(tree(
  (("00",[1]), ("0100",[5]), ("01010",[6]), ("01011",[7]),
    ("011",[4]), ("10",[2]), ("11",[3])),
  ("":"1", "0":"0,58", "00":"0,34", "01":"0,24", "010":"0,14",
    "0100":"0,07", "0101":"0,07", "01010":"0,06", "01011":"0,01",
    "011":"0,10", "1":"0,42", "10":"0,23", "11":"0,19"),
), caption: [Cây mã Huffman, theo thứ tự gán nhánh cho kết quả kiểm tra bằng MATLAB])

Ký hiệu 4 nằm trên đường $0 arrow.r 1 arrow.r 1$, nên đáp án là *`011`*. Bảng mã đầy đủ theo thứ tự 1 đến 7 là `00`, `10`, `11`, `011`, `0100`, `01010`, `01011`. Kiểm tra bằng các lệnh của bài giảng. [9, tr. 1]

```matlab
symbols = 1:7;
prob = [0.34 0.23 0.19 0.10 0.07 0.06 0.01];
[dict,L] = huffmandict(symbols,prob);
disp(dict{4,2})
disp(L)
```

Dòng kết quả lần lượt cho `0 1 1` và chiều dài trung bình $L=2","45$ bit/ký hiệu. Ví dụ $0","34 times 2+0","23 times 2+0","19 times 2+0","10 times 3+0","07 times 4+0","06 times 5+0","01 times 5=2","45$.

== Phần 1, câu 2. Nối từ mã và giải mã bản tin

Với $P(1)=P(2)=0","1$ và $P(3)=0","8$, ghép 1 và 2 thành nút $0","2$, rồi ghép với 3. Theo bảng MATLAB đã kiểm tra, $1 arrow.r "11"$, $2 arrow.r "10"$ và $3 arrow.r "0"$. Với chuỗi phát `3 3 1 3 3 3 3 3 2 3`, viết lần lượt
$
  "0" thin "0" thin "11" thin "0" thin "0" thin "0" thin "0" thin "0" thin "10" thin "0"
  arrow.r "001100000100".
$

Khi đọc luồng thu, hai bit 0 đầu tiên cho hai ký hiệu 3, hai bit `11` tiếp theo cho ký hiệu 1. Tiếp tục đọc từng bit 0 hoặc cặp 10–11 theo cây, thu lại đúng 10 ký hiệu. Đoạn lệnh dưới đây thực hiện đúng các bước kiểm tra ở bài giảng. [9, tr. 2]

```matlab
sig = [3 3 1 3 3 3 3 3 2 3];
symbols = [1 2 3];
p = [0.1 0.1 0.8];
dict = huffmandict(symbols,p);
disp(dict)
hcode = huffmanenco(sig,dict);
dhsig = huffmandeco(hcode,dict);
disp(hcode)
disp(dhsig)
disp(isequal(sig,dhsig))
```

Lệnh `huffmandict` tạo bảng gồm cột ký hiệu và cột từ mã. `huffmanenco` tra từng ký hiệu rồi nối bit. `huffmandeco` tách các từ mã bằng cùng bảng. MATLAB in mã `001100000100`, chuỗi thu `3 3 1 3 3 3 3 3 2 3` và giá trị đúng `1`. Độ dài trung bình là $0","1 times 2+0","1 times 2+0","8 times 1=1","2$ bit/ký hiệu.

== Phần 2. Xác suất mở rộng bậc 2 và bậc 3

Gọi $p=P(1)=0","2$ và $q=P(0)=1-p=0","8$. Khi ghép nhóm, bit bên trái được đọc là MSB. Quy ước nhãn là giá trị nhóm ở hệ 10 cộng 1. Ví dụ, `010` có giá trị 2 nên mang nhãn 3. Bảng xác suất phải đi cùng thứ tự nhãn, kể cả khi ta liệt kê nhãn 5 trước nhãn 4 trong bậc 3.

#tbl(tab((1fr, 1fr, 1.55fr, 1fr, .75fr),
  table.header([Nhóm], [Nhãn], [Xác suất], [Từ mã], [Độ dài]),
  [00], [1], [$q^2=0","64$], [0], [1],
  [01], [2], [$q p=0","16$], [100], [3],
  [10], [3], [$p q=0","16$], [11], [2],
  [11], [4], [$p^2=0","04$], [101], [3],
), [Mở rộng bậc 2 theo bảng đã kiểm tra trên MATLAB])

Bậc 2 ghép nút `11` với `01` được $0","20$, rồi ghép với `10` được $0","36$. Ghép nút này với `00` được 1. Khi một trong hai nút $0","16$ được ghép trước, nhóm đó có mã dài 3 bit trong bảng này.

#figure(tree(
  (("0",[00]), ("100",[01]), ("101",[11]), ("11",[10])),
  ("":"1", "0":"0,64", "1":"0,36", "10":"0,20", "11":"0,16",
    "100":"0,16", "101":"0,04"),
), caption: [Cây mã mở rộng bậc 2, với nhãn lá viết ở dạng nhóm bit nguồn])

#tbl(tab((1fr, 1fr, 1.55fr, 1fr, .75fr),
  table.header([Nhóm], [Nhãn], [Xác suất], [Từ mã], [Độ dài]),
  [000], [1], [$q^3=0","512$], [0], [1],
  [001], [2], [$q^2 p=0","128$], [110], [3],
  [010], [3], [$q p q=0","128$], [101], [3],
  [100], [5], [$p q^2=0","128$], [100], [3],
  [011], [4], [$q p^2=0","032$], [11110], [5],
  [101], [6], [$p q p=0","032$], [11101], [5],
  [110], [7], [$p^2 q=0","032$], [11100], [5],
  [111], [8], [$p^3=0","008$], [11111], [5],
), [Mở rộng bậc 3 theo bảng đã kiểm tra trên MATLAB])

Bậc 3 ghép `111` với `011` được $0","040$ và ghép `110` với `101` được $0","064$. Hai nút này tạo $0","104$. Ghép $0","104$ với `001` được $0","232$, đồng thời ghép `100` và `010` được $0","256$. Hai nhóm $0","232$ và $0","256$ cho $0","488$. Bước cuối ghép với $0","512$.

#figure(tree(
  (("0",[000]), ("100",[100]), ("101",[010]), ("110",[001]),
    ("11100",[110]), ("11101",[101]), ("11110",[011]), ("11111",[111])),
  ("":"1", "0":"0,512", "1":"0,488", "10":"0,256", "100":"0,128",
    "101":"0,128", "11":"0,232", "110":"0,128", "111":"0,104",
    "1110":"0,064", "11100":"0,032", "11101":"0,032", "1111":"0,040",
    "11110":"0,032", "11111":"0,008"),
), caption: [Cây mã mở rộng bậc 3, đọc từng đường từ gốc để phục hồi nhóm bit])

== Phần 2, câu 1 và 3. Chương trình gõ trong ca thi

Đề bài dùng `binornd` để sinh bit, `reshape` để ghép nhóm, `bi2de` và `de2bi` chuyển theo quy ước MSB. Với bậc 2 có thể giữ $n=10$ như giáo trình. Với bậc 3, nếu đề cho $n$ chia hết cho 3 thì dùng đúng $n$ đó. Nếu đề cố định $n=10$ hoặc cho sẵn chuỗi dài 10, ghi rõ thêm 2 bit 0 ở cuối và chỉ giữ 10 bit đầu sau giải mã. Hai phép ghép nhóm trong giáo trình có thể viết gọn bằng chuyển vị và `reshape` như dưới đây. [9, tr. 2–3]

```matlab
n = 10;
p = 0.2;
q = 1-p;
m = 2; % Đổi thành 3 khi làm mở rộng bậc 3.
x = binornd(1,p,[1 n]);
% Khi đề cho chuỗi cụ thể, gán x theo đề và n = numel(x).

pad = mod(-n,m);
xp = reshape([x zeros(1,pad)],m,[]).';
sig = bi2de(xp,'left-msb').'+1;

if m == 2
    symbols = [1 2 3 4];
    prob = [q*q q*p p*q p*p];
else
    symbols = [1 2 3 5 4 6 7 8];
    prob = [q*q*q q*q*p q*p*q p*q*q ...
            q*p*p p*q*p p*p*q p*p*p];
end

[dict,L] = huffmandict(symbols,prob);
hcode = huffmanenco(sig,dict);
dhsig = huffmandeco(hcode,dict);
xph = de2bi(dhsig-1,m,'left-msb');
xpad = reshape(xph.',1,[]);
xh = xpad(1:n);

H = -sum(prob.*log2(prob));
eta = 100*H/L;
disp(dict)
disp(x)
disp(sig)
disp(hcode)
disp(xh)
disp([L H eta])
disp(isequal(x,xh))
```

+ `pad` là số bit đệm tối thiểu để chiều dài mới chia hết cho `m`. `xp` có một hàng cho mỗi khối. Ví dụ hàng `[0 1 0]` đọc theo thứ tự đã phát.
+ `bi2de` tính giá trị thập phân của mỗi hàng. Cộng 1 để khớp nhãn. Mảng `symbols` và `prob` cùng vị trí. Khi viết bảng bậc 3, giữ cặp nhãn 5 ↔ `100` và nhãn 4 ↔ `011` trong đúng hàng.
+ `de2bi` nhận nhãn đã trừ 1 và chiều rộng `m`. Giá trị 0 vì vậy trả đúng `00` hoặc `000`. Chuyển vị và `reshape` nối mỗi hàng theo thứ tự thời gian, rồi `xh(1:n)` lấy đúng độ dài nguồn.
+ Các lệnh `disp` cho thấy bảng, chuỗi nguồn, nhãn, chuỗi mã, chuỗi khôi phục, rồi các chỉ tiêu. Chỉ nhận kết quả đúng khi `isequal` cho `1`. Nếu nguồn được sinh ngẫu nhiên, luồng bit đầu vào có thể đổi ở lần chạy khác.

== Phần 2, câu 2 và 3. Đối chiếu đầu ra và tính hiệu suất

Dùng một chuỗi cụ thể `0100010000` để kiểm tra bằng tay và trên MATLAB. Nếu đang luyện với đoạn chương trình trên, gán `x = [0 1 0 0 0 1 0 0 0 0]` ngay sau dòng tạo nguồn. Các bước sau cho cùng kết quả.

#tbl(tab((.82fr, 1.3fr, .94fr, 1.45fr, 1.1fr),
  table.header([Bậc], [Nhóm nguồn], [Nhãn], [Các từ mã nối tiếp], [Sau giải mã]),
  [2], [01 00 01 00 00], [2 1 2 1 1], [100 0 100 0 0], [0100010000],
  [3], [010 001 000 000], [3 2 1 1], [101 110 0 0], [010001000000],
), [Kết quả tính và chạy MATLAB với cùng chuỗi 10 bit])

Ở bậc 2, luồng mã là `100010000`, dài 9 bit. Ở bậc 3, luồng mã là `10111000`, dài 8 bit. Bỏ 2 bit 0 đệm của hàng bậc 3 trả về `0100010000`. Cả hai trường hợp kiểm tra bằng nhau đều cho `1`.

$
  H_1 &= -0","8 log_2(0","8) - 0","2 log_2(0","2) approx 0","7219281, \
  H_2 &= 2 H_1 approx 1","4438562, quad H_3 = 3 H_1 approx 2","1657843.
$
$
  macron(L)_2 &= 0","64 times 1 + 0","16 times 3 + 0","16 times 2 + 0","04 times 3 = 1","56, \
  macron(L)_3 &= 0","512 times 1 + 3 times 0","128 times 3 \
              &quad + (3 times 0","032 + 0","008) times 5 = 2","184.
$
$
  eta_2 &= (1","4438562)/(1","56) times 100% approx 92","5549%, \
  eta_3 &= (2","1657843)/(2","184) times 100% approx 99","1659%.
$

Chiều dài trung bình trên mỗi bit nguồn giảm từ $1","56/2=0","78$ xuống $2","184/3=0","728$ bit mã/bit nguồn. Đây là so sánh trên các khối đầy đủ với xác suất thiết kế của nguồn. Trên bản tin ngắn, phải tính riêng các từ mã thực sự xuất hiện và ghi lại số bit đệm.

Nếu nhãn đúng mà bit thu sai, kiểm tra `left-msb` và chuyển vị trước `reshape`. Cắt chuỗi thu về $n$ bit. Khi đổi cách gán nhánh, đối chiếu lại độ dài từ mã và điều kiện tiền tố.
