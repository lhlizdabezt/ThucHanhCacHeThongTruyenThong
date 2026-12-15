#import "config.typ": tab, tbl
#import "hinh-ly-thuyet.typ": conv-taps, nrz
#import "ten-khoi.typ": doi-chieu-khoi

= Điền Đề mẫu 2. Mã chập $(3,1,4)$ <sample-chap-2>

Trang cuối có hai ô lưới để vẽ dạng sóng. Lời giải sử dụng giả thiết ban đầu ba tầng nhớ đều bằng 0, thứ tự nối tiếp là $v_1,v_2,v_3$, và mã hóa đúng sáu bit đã cho. [3, tr. 2–3]

== Câu 1. Vẽ sơ đồ mã hóa $(1$ điểm$)$

Cho $u_i$ là bit hiện tại. Gọi $a=u_(i-1)$, $b=u_(i-2)$, $c=u_(i-3)$. Ba thanh ghi dịch nối tiếp tạo $a,b,c$ và ba đa thức xác định các điểm lấy tín hiệu như sau.
$
  G_1(x)=1+x+x^3 &: v_1=u_i ⊕ a ⊕ c, \
  G_2(x)=1+x^2 &: v_2=u_i ⊕ b, \
  G_3(x)=x &: v_3=a.
$
Khi vẽ, nối $u_i$ vào chuỗi ba ô trễ $z^(-1)$. Lấy nhánh $u_i,a,c$ vào bộ cộng modulo 2 thứ nhất, lấy $u_i,b$ vào bộ cộng thứ hai, và nối $a$ trực tiếp ra ngõ thứ ba. Khi đã đọc ba ngõ ra, trạng thái kế tiếp là $(u_i,a,b)$.

#figure(conv-taps, caption: [Thanh ghi dịch và các cổng mã hóa. Chấm đen đánh dấu nút nối.])


== Câu 2. Dựng mô hình và tính chuỗi mã

=== Phần mô hình $(7$ điểm$)$

#doi-chieu-khoi("Repeating Sequence", "Rate Transition", "Convolutional Encoder", "Unbuffer", "Scope")

+ Tạo `Repeating Sequence` với các mốc `(0:6)/10` s và các mức `[1 0 1 1 0 0 1]`. Mức thứ bảy ở biên $0","6$ s khép chu kỳ nguồn. Chỉ chấm sáu bit trong khoảng $0 <= t < 0","6$ s. Nối `Rate Transition` và đặt chu kỳ ra `1/10` s. Quan sát nguồn *sau* khối đổi nhịp để thấy các đoạn giữ mức.
+ Viết các hệ số theo thứ tự hiện tại, trễ 1, trễ 2 và trễ 3. Ta được `1101`, `1010`, `0100`. Đổi lần lượt sang hệ 8 được `15`, `12`, `4`. Ở `Convolutional Encoder` nhập `poly2trellis(4,[15 12 4])`, chọn liên tục, khởi tạo trạng thái 0, giữ đủ ba đầu ra, không bật puncturing. [13]
+ Nối vectơ 3 bit ra `Unbuffer` để thành dòng nối tiếp. Nối nhánh nguồn sau `Rate Transition` và nhánh sau `Unbuffer` vào hai ngõ riêng của `Scope`. Cấu hình rời rạc bước cố định `1/30` s, xử lý một tác vụ. Đặt `Stop time = 0.6` s. So sánh mẫu ở đầu từng khe thay vì điểm đúng biên bắt đầu chu kỳ kế tiếp.

#figure(image("figures/de-mau-2-mo-hinh.png", width: 100%), caption: [Mô hình Đề mẫu 2 đã chạy trên R2025b. Hai nhánh ghi dữ liệu giúp đối chiếu nguồn tại 10 bit/s và mã tại 30 bit/s])

=== Phần tính tốc độ và chuỗi bit $(1$ điểm$)$

$
  R_c=k/n=1/3, quad R_b=10" bit/s", quad R_"mã"=10/(1/3)=30" bit/s".
$
Mỗi bit tin chiếm $T_b=0","1$ s. Ba bit mã phát trong đúng khoảng ấy, mỗi bit mã chiếm $T_"mã"=1/30$ s. Thay lần lượt các bit của `101100` vào quy tắc XOR của câu 1. Ở bước 2, $u_2=0$, trạng thái `100`, do đó $v_1=0⊕1⊕0=1$, $v_2=0⊕0=0$, $v_3=1$.

#tbl(tab((.55fr,.7fr,1.22fr,1.25fr,1.24fr),
  table.header([Bước], [Bit vào], [Trạng thái trước], [$v_1 v_2 v_3$], [Trạng thái sau]),
  [1], [1], [000], [110], [100],
  [2], [0], [100], [101], [010],
  [3], [1], [010], [100], [101],
  [4], [1], [101], [111], [110],
  [5], [0], [110], [111], [011],
  [6], [0], [011], [110], [001],
), [Tính đủ sáu bước cho chuỗi 101100])

Điền dưới Câu 2: *chuỗi sau mã hóa `110 101 100 111 111 110`*, viết liền *`110101100111111110`*, tốc độ *30 bit/s*. Mô hình đọc được đúng 18 mức trên khoảng $[0;0","6)$ s. Kết thúc sáu bit, thanh ghi còn `001`. Nếu đề khác yêu cầu về trạng thái 0 thì phải thêm ba bit đuôi 0 với bộ mã này và trình bày riêng các bộ ba phát thêm.

#pagebreak(weak: true)

== Câu 3. Hai ô đồ thị $(1$ điểm$)$

Trên cả hai đồ thị ghi trục ngang $t$ (s) từ 0 đến $0","6$ s, trục dọc “Mức bit” có 0 và 1. Ô trên vẽ sáu mức `1 0 1 1 0 0`, mỗi ô rộng $0","1$ s. Ô dưới chia mỗi $0","1$ s thành ba khe bằng nhau. Vẽ theo bảng, giữ ngang nếu hai bit kề nhau cùng mức. Các số nhỏ trong hình dùng để đếm đủ các khe khi chép vào giấy.

#let marks-a = ((0,[0]), (1,[0,1]), (2,[0,2]), (3,[0,3]), (4,[0,4]), (5,[0,5]), (6,[0,6]))
#let marks-b = ((0,[0]), (3,[0,1]), (6,[0,2]), (9,[0,3]), (12,[0,4]), (15,[0,5]), (18,[0,6]))
#figure(
  stack(
    nrz((1,0,1,1,0,0), [Mức bit nguồn], ticks: marks-a, amplitude-height: 44pt, show-slots: true),
    nrz((1,1,0,1,0,1,1,0,0,1,1,1,1,1,1,1,1,0), [Mức bit mã], ticks: marks-b, amplitude-height: 44pt, show-slots: true),
    spacing: 6pt,
  ),
  caption: [Dạng sóng điền vào hai ô của Đề mẫu 2. Hai đồ thị dùng cùng trục thời gian],
)



Khi kiểm tra ô trên, chỉ có ba lần đổi mức trong khoảng đang xét, tại $0","1$, $0","2$ và $0","4$ s. Ở ô dưới, đoạn mức 1 dài nhất kéo từ $0","3$ đến $17/30$ s vì có tám bit 1 nối tiếp. Sau đó vẽ bit 0 đến $0","6$ s. Các vạch chia mờ trong mỗi vệt giúp đếm đủ số khe dù đường mức có thể nằm ngang qua nhiều vạch.
