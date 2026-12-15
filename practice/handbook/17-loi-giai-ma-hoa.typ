#import "phieu-loi-giai.typ": nhac-de
#import "config.typ": tab, tbl
#import "hinh-ly-thuyet.typ": tree, nrz

#pagebreak(weak: true)
== L23. Huffman bậc 2 với chuỗi phát cho trước <giai-l23>
#nhac-de("23")

Dùng trình tự chuẩn bị nhóm và kiểm tra chuỗi thu ở @lap-huffman. Tắt sinh ngẫu nhiên khi đề đã cho bản tin cố định.

=== Câu 1. Nhóm, mã hóa và giải mã bằng MATLAB

Chia chuỗi `001101100100` từ trái sang phải, mỗi lần đúng hai bit, được `00 | 11 | 01 | 10 | 01 | 00`. Với `left-msb`, các giá trị cơ số 10 là 0, 3, 1, 2, 1, 0. Cộng 1 để khớp miền nhãn `1:4`, thu dãy `1 4 2 3 2 1`. Dùng bộ lệnh đã học ở Bài 6. [9, tr. 2–3]

```matlab
x = [0 0 1 1 0 1 1 0 0 1 0 0];
p = 0.30;
q = 1-p;
xp = reshape(x,2,[]).';
symbols = 1:4;
prob = [q*q q*p p*q p*p];
[dict,L] = huffmandict(symbols,prob);
sig = bi2de(xp,'left-msb').'+1;
hcode = huffmanenco(sig,dict);
dhsig = huffmandeco(hcode,dict);
xph = de2bi(dhsig-1,2,'left-msb');
xh = reshape(xph.',1,[]);
H = -sum(prob.*log2(prob));
eta = 100*H/L;
disp(xp); disp(dict); disp(sig);
disp(hcode); disp(xh);
disp([L H eta]); disp(isequal(x,xh));
```

Mỗi hàng của `xp` là một từ hai bit. Ở thu, trừ 1 trước khi chạy `de2bi` để đưa nhãn về giá trị gốc. Hai đối số `2` và `'left-msb'` bảo đảm mỗi hàng có đủ hai bit và cùng thứ tự với đầu phát.

Kết quả chạy trên R2025b cho chuỗi mã theo nhóm `1 | 001 | 000 | 01 | 000 | 1`, viết liền là *`1001000010001`*. Bộ giải mã trả lại dãy nhãn `1 4 2 3 2 1`, rồi khôi phục đủ `001101100100`. `isequal` báo 1. Khi so với phép làm tay, dùng chung bảng gán mã ở cả hai đầu.

=== Câu 2. Xác suất, cây mã và bảng mã

Hai bit nguồn độc lập. Đặt $q=0","7$ và $p=0","3$. Xác suất của các nhóm `00`, `01`, `10`, `11` lần lượt là $q^2=0","49$, $q p=0","21$, $p q=0","21$ và $p^2=0","09$. Ghép theo thứ tự sau.

#tbl(tab((.7fr,2.1fr,1.1fr),
  table.header([Lượt], [Hai nút được ghép], [Tổng]),
  [1], [`11` và `01`], [$0","09+0","21=0","30$],
  [2], [`10` và nút lượt 1], [$0","21+0","30=0","51$],
  [3], [`00` và nút lượt 2], [$0","49+0","51=1$],
), [Các lượt ghép Huffman bậc 2 ở đề L23])

#figure(tree(
  (("000",[01]),("001",[11]),("01",[10]),("1",[00])),
  ("":"1","0":"0,51","00":"0,30","000":"0,21","001":"0,09","01":"0,21","1":"0,49"),
), caption: [Một cây Huffman bậc 2 với bốn nhóm ở lá])

Đọc từ gốc đến lá được `00 → 1`, `01 → 000`, `10 → 01`, `11 → 001`. Không có từ mã nào là tiền tố của từ mã còn lại. Khi giải mã, bắt đầu ở gốc, đọc đến lúc chạm một lá, ghi hai bit nguồn ở lá rồi quay lại gốc. Nếu chọn thứ tự khác ở hai nút có trọng số 0,21 hoặc đổi nhánh 0 và 1, dạng chuỗi mã có thể thay đổi.

#pagebreak(weak: true)
=== Câu 3–4. Chỉ tiêu và chiều dài bản tin cụ thể

$
  H_2 &= -0","49 log_2(0","49)-2(0","21)log_2(0","21)-0","09 log_2(0","09) \
      &approx 1","762582 " bit/khối", \
  macron(L)_2 &= 0","49 times 1+0","21 times 3+0","21 times 2+0","09 times 3 \
             &= 1","81 " bit mã/khối", \
  eta_2 &= (1","762582)/(1","81) times 100% approx 97","38021%.
$

Trên Casio, nhập log cơ số 10 của từng xác suất rồi chia từng hạng cho $log_10(2)$, hoặc dùng mẫu log cơ số 2 ở mục @casio. Kết quả trung bình là $1","81/2=0","905$ bit mã/bit nguồn. Bản tin đã cho có luồng mã dài $1+3+3+2+3+1=13$ bit, nhiều hơn 12 bit gốc một bit. Hai kết quả mô tả hai đối tượng khác nhau: trung bình theo xác suất của nguồn và độ dài của chính dãy đầu vào sáu nhóm.

#pagebreak(weak: true)
== L24. Huffman bậc 3 và khôi phục khi có đệm <giai-l24>
#nhac-de("24")

Dùng @lap-huffman với nhóm ba bit. Ghi riêng độ dài nguồn và số bit đệm rồi mới tạo các nhãn.

=== Câu 1. Chạy chương trình và xác nhận từng tầng dữ liệu

Độ dài đầu vào $n=11$. Để đủ khối bậc 3, thêm một bit 0 ở cuối, thu `101001101100`. Bốn hàng khối lần lượt là `101`, `001`, `101` và `100`. Đổi cơ số được 5, 1, 5, 4, nên dãy nhãn là `6 2 6 5`. Theo thứ tự xác suất quen dùng của Bài 6, nhập vectơ nhãn `[1 2 3 5 4 6 7 8]` để giá trị xác suất đi đúng với nhóm bit. [9, tr. 2–3]

```matlab
x = [1 0 1 0 0 1 1 0 1 1 0];
n = numel(x);
p = 0.40;
q = 1-p;
xp = reshape([x 0],3,[]).';
symbols = [1 2 3 5 4 6 7 8];
prob = [q*q*q q*q*p q*p*q p*q*q ...
        q*p*p p*q*p p*p*q p*p*p];
[dict,L] = huffmandict(symbols,prob);
sig = bi2de(xp,'left-msb').'+1;
hcode = huffmanenco(sig,dict);
dhsig = huffmandeco(hcode,dict);
xp_rx = de2bi(dhsig-1,3,'left-msb');
xpad = reshape(xp_rx.',1,[]);
xh = xpad(1:n);
disp(xp); disp(sig); disp(dict);
disp(hcode); disp(xpad); disp(xh);
disp(isequal(x,xh));
```

R2025b trả về luồng mã `111 011 111 001`, ghép lại là *`111011111001`*. Sau giải mã được `101001101100`. Giữ 11 bit đầu được *`10100110110`*, đúng bản tin nguồn. `isequal(x,xpad)` báo 0 do hai dãy dài khác nhau. `isequal(x,xh)` báo 1.

Nếu dữ liệu khác có độ dài cho trước $n$, hãy đếm số bit còn thiếu để nhóm cuối đủ ba bit rồi nối đúng số bit 0 đó. Với chuỗi chia hết cho ba, không thêm một nhóm toàn 0. Cách này giữ đúng số nhóm từ tính toán đến khi tra bảng mã.

=== Câu 2. Bảng xác suất và các lượt ghép

#tbl(tab((.8fr,.8fr,1.8fr,1fr),
  table.header([Nhóm], [Nhãn], [Xác suất], [Từ mã đã kiểm tra]),
  [000], [1], [$0","6^3=0","216$], [10],
  [001], [2], [$0","6^2 times 0","4=0","144$], [011],
  [010], [3], [$0","6^2 times 0","4=0","144$], [010],
  [100], [5], [$0","6^2 times 0","4=0","144$], [001],
  [011], [4], [$0","6 times 0","4^2=0","096$], [0000],
  [101], [6], [$0","6 times 0","4^2=0","096$], [111],
  [110], [7], [$0","6 times 0","4^2=0","096$], [110],
  [111], [8], [$0","4^3=0","064$], [0001],
), [Xác suất và bảng từ mã theo đúng thứ tự nhãn của đề L24])

Ghép `111` với `011` được $0","160$. Ghép `101` với `110` được $0","192$. Ghép `001` với `010` được $0","288$. Ghép `100` với nút $0","160$ được $0","304$. Ghép nút $0","192$ với `000` được $0","408$. Ghép hai nút $0","288$ và $0","304$ được $0","592$. Cuối cùng, ghép $0","408+0","592=1$. Nhánh gốc 0 có trọng số $0","592$, nhánh gốc 1 có trọng số $0","408$. Đọc lần lượt theo gốc–lá để được bảng trên.

#figure(tree(
  (("0000",[011]),("0001",[111]),("001",[100]),("010",[010]),
   ("011",[001]),("10",[000]),("110",[110]),("111",[101])),
  ("":"1","0":"0,592","00":"0,304","000":"0,160","0000":"0,096","0001":"0,064",
   "001":"0,144","01":"0,288","010":"0,144","011":"0,144","1":"0,408",
   "10":"0,216","11":"0,192","110":"0,096","111":"0,096"),
), caption: [Cây Huffman bậc 3 khớp bảng mã đã kiểm chứng ở đề L24])

=== Câu 3–4. Hiệu suất và số bit dùng trên dây

$
  H_3 &= -0","216 log_2(0","216)-3(0","144)log_2(0","144) \
      &quad -3(0","096)log_2(0","096)-0","064 log_2(0","064) \
      &approx 2","912852 " bit/khối", \
  macron(L)_3 &= 0","216 times 2 + (3 times 0","144 + 2 times 0","096) times 3 \
              &quad +(0","096+0","064) times 4 = 2","944 " bit mã/khối".
$

Chia $2","912852$ cho $2","944$ rồi nhân 100 được $eta_3 approx 98","94198%$. Số bit mã trên mỗi bit nguồn theo mô hình nguồn độc lập là $2","944/3 approx 0","981333$. Riêng bản tin đang xét dùng bốn từ mã ba bit, tức 12 bit trên đường mã. Một bit 0 thêm vào nguồn làm tròn nhóm cuối và bị cắt đi sau giải mã.

#pagebreak(weak: true)
== L25. Mã khối qua BSC và đặc trưng bằng 0 <giai-l25>
#nhac-de("25")

Dùng @lap-ma-khoi để lắp đầy đủ cổng BSC, Buffer, Decoder và phép đo trễ. Với mẫu lỗi cho trước, kiểm tra độc lập đặc trưng bằng tay.

=== Câu 1. Lắp mô hình và kiểm tra nhịp

+ Đặt `Bernoulli Binary Generator` một mẫu/khung, `Sample time = 1/750` s. Nối `Buffer` với cỡ 3 và độ chồng 0. Gõ ma trận `[[1 1 0; 0 1 1; 1 0 1] eye(3)]` tại `Binary Linear Encoder` và chọn cùng ma trận ở khối giải mã với tham số `Decoding table = 0`. Đường từ mã của mỗi khung có 6 bit.
+ Nối `Unbuffer` → `Binary Symmetric Channel` với `Error probability = 0.03` và bật ngõ ra vectơ lỗi. Tiếp theo nối `Buffer` cỡ 6 → `Binary Linear Decoder` → `Unbuffer`. Giữ đúng thứ tự ba bit kiểm tra trước, ba bit tin sau theo $G$ đã cho. Có thể dùng mô hình Hình 7.2 trong chương @ma-sua-sai để đối chiếu các cổng. [10, tr. 4–5]
+ Đưa vào Scope các vệt tin phát, từ mã trước BSC, vị trí lỗi, từ mã bị lỗi và tin thu. Đưa tin phát và tin thu vào `Find Delay` để đối chiếu độ lệch theo mẫu. Trong `Error Rate Calculation` nối đúng Tx/Rx và bù trễ theo số mẫu tin đo được.
+ Chạy với solver rời rạc bước $1/1500$ s. Trong lần kiểm chứng 5 s, trễ đo là 6 mẫu nguồn, tương ứng $8$ ms. Bộ đếm đã căn trễ cho 20 lỗi trong 3745 bit tin, tức BER khoảng $0","00534045$ cho lần chạy đó. Giá trị $0","03$ là xác suất lật một bit mã đặt ở BSC. BER đầu ra được đo trên dòng bit tin sau giải mã.

Tính thời gian một bit nguồn $T_b=1/750 approx 1","33333$ ms. Mỗi khung dài $3 T_b=4$ ms. Trên đầu ra nối tiếp có $6$ bit mỗi 4 ms, nên $R_"mã"=1500$ bit/s và mỗi bit mã dài $1/1500$ s, khoảng $0","666667$ ms.

=== Câu 2–4. Tra đặc trưng và sửa theo từng mẫu lỗi

$m=(0,1,0)$ lấy đúng hàng 2 của $G$, nên $U=011010$. Với quy ước của bài giảng,
$
  H &= [I_3 | P^T]
     = mat(delim:"[",1,0,0,1,0,1;0,1,0,1,1,0;0,0,1,0,1,1), \
  r &= U⊕e, quad s=r H^T=e H^T.
$

Các cột của $H$, viết như chuỗi ba bit theo thứ tự, là `100`, `010`, `001`, `110`, `011` và `101`. Với mỗi vị trí có lỗi, lấy cột tương ứng rồi XOR tất cả các cột ấy. Máy Casio có thể nhập hai dãy trong chế độ nhị phân và dùng `xor` để kiểm tra cả phép tính từ thu lẫn đặc trưng.

#tbl(tab((1fr,1fr,.8fr,1.45fr,1fr),
  table.header([Mẫu lỗi $e$], [Từ thu $r$], [Đặc trưng], [Quyết định và từ mã sau xử lý], [Tin đầu ra]),
  [000100], [011110], [110], [Lật bit 4 → 011010], [010],
  [100001], [111011], [001], [Lật bit 3 → 110011], [011],
  [101001], [110011], [000], [Chấp nhận 110011], [011],
), [Ba phép tính với cùng từ mã phát 011010])

Mẫu lỗi thứ nhất chỉ lật vị trí 4. Cột 4 là `110`, nên lật lại đúng bit và lấy được `010` ở ba vị trí cuối.

Mẫu lỗi thứ hai lật vị trí 1 và 6. Đặc trưng là `100` XOR `101` bằng `001`, trùng cột của lỗi đơn bit 3. Nếu bộ giải mã giả định một lỗi thì nó lật bit 3 của `111011` và xuất `011`. Bit tin thứ ba còn sai so với `010`.

Mẫu lỗi thứ ba lật các vị trí 1, 3 và 6. Cộng các cột `100` XOR `001` XOR `101` cho `000`. Mẫu lỗi `101001` cũng là từ mã hợp lệ ứng với tin `001`. Vì $r=011010⊕101001=110011$ là một từ mã hợp lệ khác, bộ thu chấp nhận và xuất `011`. Với $d_"min"=3$, trường hợp này minh họa một lỗi ba bit có thể thoát khỏi kiểm tra đặc trưng. Xem các giới hạn sửa lỗi đơn ở @ma-sua-sai.

#pagebreak(weak: true)
== L26. Mã chập đổi đa thức sinh <giai-l26>
#nhac-de("26")

Dùng @lap-ma-chap với bộ đa thức và bảng nguồn của đề L26. Nhập cùng trellis mới ở hai đầu và xem ba cổng Scope theo thứ tự tin, bit mã và bit thu.

=== Câu 1. Nguồn thử, trellis và chuỗi khối

+ Dùng `Repeating Sequence` với `Time values = (0:32)/32` và `Output values = [1 0 1 0 1 1 zeros(1,26) 1]`. Sau nguồn là `Rate Transition` đặt $1/32$ s. Các mốc từ 0 đến $5/32$ s phát sáu bit đề cho. Các mốc $6/32$ và $7/32$ s phát hai bit đuôi, phần sau giữ 0 trong khung 1 s. Mức 1 ở mốc 1 s mở đầu lượt lặp tiếp theo.
+ Vì hệ số từ $x^0$ đến $x^2$ của $G_1$ là 110 và của $G_2$ là 111, ta có $110_2=6_8$ và $111_2=7_8$. Nhập `poly2trellis(3,[6 7])` ở cả `Convolutional Encoder` và `Viterbi Decoder`. Dùng mã hóa liên tục, trạng thái ban đầu 0, xuất đủ hai bit mã theo thứ tự đã cho.
+ Sau Encoder nối `Unbuffer` để quan sát đường bit mã rồi dùng `Buffer` cỡ 2 và độ chồng 0 trước Viterbi. Bộ giải mã chọn `Hard decision`, `Traceback depth = 10`, chế độ liên tục. Nối Scope ở ba điểm: bit tin sau đổi nhịp, bit mã nối tiếp, bit sau Viterbi. Dùng solver rời rạc bước $1/64$ s. [10, tr. 5–6]
+ Đặt trục Scope 0–250 ms để đọc riêng tám bit đầu và 16 bit mã. Mở dài hơn để thấy tín hiệu đã giải mã. Khi cần xem số đo trễ theo `Find Delay` của Hình 7.3, có thể chạy 8 s rồi phóng lại cửa sổ đầu.

=== Câu 2. Quy tắc XOR và bảng tám bước

Gọi $a$ là bit trễ một nhịp và $b$ là bit trễ hai nhịp, tính trước khi dịch. Khi nhận $u$, ta có $(v_1,v_2)=(u⊕a,u⊕a⊕b)$ và trạng thái sau dịch là $(u,a)$. Ví dụ bước 3 có $u=1$ và thanh ghi `01`, do đó $(v_1,v_2)=(1⊕0,1⊕0⊕1)=(1,0)$, trạng thái mới `10`.

#tbl(tab((.8fr,1.1fr,1.2fr,1fr,1.2fr),
  table.header([Bước], [Bit vào], [Trước dịch], [Cặp mã], [Sau dịch]),
  [1], [1], [00], [11], [10],
  [2], [0], [10], [11], [01],
  [3], [1], [01], [10], [10],
  [4], [0], [10], [11], [01],
  [5], [1], [01], [10], [10],
  [6], [1], [10], [00], [11],
  [7], [0 đuôi], [11], [10], [01],
  [8], [0 đuôi], [01], [01], [00],
), [Quá trình chuyển trạng thái ở đề L26])

Tin `101011` sinh `11 11 10 11 10 00`, nối tiếp thành *`111110111000`*. Hai bit đuôi sinh thêm `10 01`, đưa hai tầng nhớ trở về 0. Cả đoạn là *`1111101110001001`*. Tốc độ là $32/(1/2)=64$ bit/s. Chu kỳ bit tin là $31","25$ ms, chu kỳ bit mã là $15","625$ ms.

=== Câu 3–4. Dạng sóng và mốc so sánh ở thu

#let l26-times-a = ((0,[0]), (2,[62,5]), (4,[125]), (6,[187,5]), (8,[250]))
#let l26-times-b = ((0,[0]), (4,[62,5]), (8,[125]), (12,[187,5]), (16,[250]))
#figure(stack(
  nrz((1,0,1,0,1,1,0,0), [Mức bit vào], ticks:l26-times-a, unit:[ms], show-slots:true),
  nrz((1,1,1,1,1,0,1,1,1,0,0,0,1,0,0,1), [Mức hai ngõ mã nối tiếp], ticks:l26-times-b, unit:[ms], show-slots:true),
  spacing: 6pt,
), caption: [Tám bit đầu và mười sáu bit mã, hai bit đuôi bắt đầu ở 187,5 ms])

Cặp `Unbuffer`–`Buffer` theo sơ đồ Hình 7.3 góp một chu kỳ bit tin và Viterbi liên tục ở độ sâu 10 góp mười chu kỳ. Tổng trễ đo trên cấu hình này là 11 mẫu nguồn. Căn sau đoạn $11/32=0","34375$ s để kiểm tra tin thu đầu tiên. Nối bit tin vào Tx, bit đã giải mã vào Rx, nhập 11 vào `Receive delay` để tính BER theo chuỗi đã căn. Thử không nhiễu trong 8 s cho bit thu đầu `101011` ở đúng vị trí đã bù trễ và 0 lỗi trên 246 bit được so sánh. Đổi cách ghép khung có thể làm số mẫu trễ thay đổi, nên đọc lại `Find Delay` sau khi đổi sơ đồ.
