#import "config.typ": *

= Mã hóa khối tuyến tính <ma-khoi>

== Câu 1. Thiết lập nguồn 1 bit/s <khoi-c1>

Mô hình ở Hình 7.1 của giáo trình #lec gom các bit nguồn thành khối 3 bit, mã hóa thành 6 bit và giải mã trên đường truyền lý tưởng. Nguồn xuất từng bit, nên chu kỳ mẫu $T_s$ cũng là thời gian của một bit nguồn. Gọi $R_b$ là tốc độ bit nguồn, $N_f$ là số mẫu mỗi khung và $T_f$ là thời gian một khung. Với một bit trên mỗi mẫu, ta có
$ T_f = N_f T_s, quad R_b = N_f/T_f = 1/T_s. $ <eq-rate>
Để đạt $R_b = 1 thin "bit/s"$, đặt $T_s = 1 thin "s"$ và giữ `Samples per frame` bằng 1. Đặt xác suất bit 0 bằng $0","5$ để hai giá trị 0 và 1 đồng xác suất. Giá trị khởi tạo nguồn 67 giúp tái lập chuỗi khi so sánh hai tốc độ. Thời gian dừng của cả hai phép chạy không nhiễu là $1000 thin "s"$.

```simulink
Bernoulli Binary Generator
  Sample time = 1 s
  Samples per frame = 1
  Probability of zero = 0.5
  Initial seed = 67
Stop time = 1000 s
```

#photo(
  "khung-ma-1.png",
  [Mô hình mã khối $(6,3)$ ở tốc độ nguồn $1 thin "bit/s"$],
  alt: "Nguồn Bernoulli nối bộ đệm, mã hóa và giải mã tuyến tính, với các nhánh Scope và đo lỗi.",
) <h-khoi1>

#gallery(
  [Cấu hình nguồn Bernoulli ở hai tốc độ không nhiễu],
  (
    ("nguon-1", [$1 thin "bit/s"$, chu kỳ mẫu $1 thin "s"$]),
    ("nguon-2", [$2 thin "bit/s"$, chu kỳ mẫu $0","5 thin "s"$]),
  ),
) <h-nguon-khoi>

#pagebreak(weak: true)
== Câu 2. Chức năng các khối và cơ sở giải mã <khoi-c2>

Khối `Buffer` gom ba bit liên tiếp thành vectơ $m = (m_1,m_2,m_3)$ và chuyển một khung đến bộ mã hóa sau mỗi $3T_s$. Khung toàn 0 lúc khởi tạo được bỏ qua khi chọn từ mã để đối chiếu.

Khối `Binary Linear Encoder` tính $U = m G$ theo modulo 2. Theo giáo trình #lec, ma trận sinh có dạng $G = [P | I_3]$, với $P$ gồm ba cột kiểm tra và $I_3$ là ma trận đơn vị cấp 3.
$
  G = mat(delim: "[", 1, 1, 0, 1, 0, 0; 0, 1, 1, 0, 1, 0; 1, 0, 1, 0, 0, 1), quad U = m G.
$ <eq-g>
Với $U = (p_1,p_2,p_3,m_1,m_2,m_3)$, ba bit đầu là bit kiểm tra. Ký hiệu $⊕$ chỉ phép cộng modulo 2.
$ (p_1,p_2,p_3) = (m_1 ⊕ m_3, m_1 ⊕ m_2, m_2 ⊕ m_3). $ <eq-parity>

Khối `Binary Linear Decoder` dùng cùng $G$ và `Decoding table = 0` để lập bảng giải mã. Với từ thu $r$, khối tính đặc trưng (syndrome) $s$ bằng $H = [I_3 | P^T]$. Vì $G H^T = P ⊕ P = 0$, từ mã hợp lệ có đặc trưng bằng 0.
$
  H = mat(delim: "[", 1, 0, 0, 1, 0, 1; 0, 1, 0, 1, 1, 0; 0, 0, 1, 0, 1, 1),
  quad s = r H^T.
$ <eq-h>
Đặc trưng của lỗi đơn tại vị trí $i$ bằng cột thứ $i$ của $H$, viết ở dạng hàng. Bộ giải mã lật bit theo mẫu tra được rồi lấy ba bit cuối. Các khối `Unbuffer` nối tiếp hóa vectơ để hiển thị từng bit trên `Scope`.

#gallery(
  [Cấu hình các khối mã hóa và giải mã tuyến tính],
  (
    ("khoi-hoa", [Ma trận sinh tại bộ phát]),
    ("khoi-giai", [Ma trận sinh và mục lập bảng giải mã tại bộ thu]),
  ),
) <h-khoi-codec>

#pagebreak(weak: true)
#heading(level: 3, numbering: none)[Bảng đặc trưng và giới hạn sửa lỗi]

#tbl(
  layout(
    (1.26fr, 1fr, 1fr),
    table.header([*Vị trí lỗi*], [*Mẫu lỗi*], [*Đặc trưng*]),
    [Không lỗi],
    [000000],
    [000],
    [1],
    [100000],
    [100],
    [2],
    [010000],
    [010],
    [3],
    [001000],
    [001],
    [4],
    [000100],
    [110],
    [5],
    [000010],
    [011],
    [6],
    [000001],
    [101],
  ),
  [Đặc trưng của mẫu không lỗi và sáu mẫu lỗi đơn],
) <b-syndrome>

Duyệt các khối tin từ $001$ đến $111$ cho trọng số từ mã lần lượt là $3, 3, 4, 3, 4, 4, 3$. Vì hiệu modulo 2 giữa hai từ mã cũng là một từ mã, khoảng cách Hamming nhỏ nhất bằng trọng số khác 0 nhỏ nhất, tức $d_"min"=3$. Mọi lỗi một hoặc hai bit đều cho đặc trưng khác 0. Bộ giải mã chỉ bảo đảm sửa lỗi đơn vì hai bit lỗi có thể cho cùng đặc trưng với một mẫu lỗi đơn.

#gallery(
  [Cấu hình ghép khung và tách luồng bit của mã khối],
  (
    ("khoi-dem", [`Buffer` gom 3 bit, độ chồng lấp bằng 0]),
    ("khoi-tach", [`Unbuffer1` có điều kiện đầu bằng 0]),
  ),
) <h-khoi-buffer>

#pagebreak(weak: true)
== Câu 3. Dạng sóng của một từ mã ở 1 bit/s <khoi-c3>

Chọn khối dữ liệu đầy đủ đầu tiên trong mô phỏng, $m = (1,1,1)$. Ba bit kiểm tra tính theo @eq-parity lần lượt là $1 ⊕ 1 = 0$. Ghép ba bit kiểm tra với ba bit nguồn cho kết quả
$ m = (1,1,1) quad arrow.r.double quad U = (0,0,0,1,1,1). $ <eq-111>
Tốc độ mã là $R_c = k/n = 3/6 = 1/2$. Sáu bit mã được nối tiếp trong cùng thời lượng $3T_s$ của một khối tin. Vì vậy,
$
  R_"mã" = R_b/R_c = 2 thin "bit/s", quad
  T_"bit mã" = 1/R_"mã" = 0","5 thin "s".
$ <eq-khoi-1>

Trên @h-word-1, ba bit nguồn thuộc khoảng từ $0$ đến $3 thin "s"$. Từ mã xuất hiện từ $3$ đến $6 thin "s"$, ở mức 0 trong $1","5 thin "s"$ đầu và mức 1 trong $1","5 thin "s"$ sau. Chuỗi giải mã trong cùng khung là $111$. Khối `Find Delay` đo trễ 3 mẫu nguồn, tương ứng $3 thin "s"$. Sau khi bù trễ, mô phỏng ghi nhận 0 lỗi trên 998 bit được so sánh.

#photo(
  "word-1.png",
  [Dạng sóng khối đầu tiên ở $1 thin "bit/s"$, trích từ dữ liệu mô phỏng],
  alt: "Nguồn 111 từ 0 đến 3 giây, từ mã 000111 và chuỗi giải mã 111 từ 3 đến 6 giây.",
) <h-word-1>

#photo(
  "scope-khoi-1.png",
  [Cửa sổ `Scope` ở $1 thin "bit/s"$, với tín hiệu nguồn ở trên và tín hiệu mã nối tiếp ở dưới],
  alt: "Hai tín hiệu nhị phân quan sát trên Scope, bit mã có thời gian bằng nửa bit nguồn.",
) <h-scope-1>

#pagebreak(weak: true)
#heading(level: 3, numbering: none)[Quan sát bổ sung ở tốc độ 1 bit/s]

Trên @h-khoi-1-zoom, có thể đọc trực tiếp độ lệch $3 thin "s"$ giữa hai cạnh tương ứng của nguồn và chuỗi giải mã. @h-khoi-1-thu mở rộng cửa sổ quan sát, cho thấy hai vệt chuyển mức theo cùng một mẫu. Vệt dưới xuất hiện muộn hơn vệt nguồn vì bộ đệm phải gom đủ ba bit trước khi phát một khung.

#photo(
  "bo-sung/khoi-1-zoom.png",
  [Phóng to các cạnh tương ứng của nguồn và chuỗi giải mã ở $1 thin "bit/s"$],
  alt: "Hai vệt bậc thang trên Scope để đọc chênh lệch thời gian giữa các cạnh tương ứng.",
) <h-khoi-1-zoom>

#photo(
  "bo-sung/khoi-1-thu.png",
  [Hai vệt nguồn và giải mã trước khi bù trễ ở $1 thin "bit/s"$],
  alt: "Vệt trên là bit nguồn. Vệt dưới là bit giải mã trễ ba mẫu nguồn.",
) <h-khoi-1-thu>

#pagebreak(weak: true)
== Câu 4. Dạng sóng của một từ mã ở 2 bit/s <khoi-c4>

Giữ `Samples per frame` bằng 1, giảm `Sample time` từ $1 thin "s"$ xuống $0","5 thin "s"$. Theo @eq-rate, tốc độ nguồn tăng lên $2 thin "bit/s"$. Cấu hình $G$ và giá trị khởi tạo nguồn được giữ nguyên, nên khối đầu tiên vẫn là $111$ và từ mã vẫn là $000111$. Chu kỳ của khối tin và của mỗi bit mã là
$
  T_"khối" = 3 times 0","5 = 1","5 thin "s",
  quad R_"mã" = 2/(1/2) = 4 thin "bit/s",
  quad T_"bit mã" = 0","25 thin "s".
$ <eq-khoi-2>

Trong @h-word-2, nguồn giữ mức 1 từ $0$ đến $1","5 thin "s"$. Từ mã bắt đầu ở $1","5 thin "s"$ và đổi từ 0 sang 1 tại $2","25 thin "s"$. Sáu bit mã kết thúc ở $3 thin "s"$, tức mỗi đoạn 3 bit kéo dài $0","75 thin "s"$. Dạng sóng có cùng thứ tự bit với @h-word-1, với các khoảng thời gian giảm một nửa. Bộ thu vẫn trễ 3 mẫu nguồn, tương ứng $1","5 thin "s"$, và ghi nhận 0 lỗi trên 1998 bit sau bù trễ.

#photo(
  "word-2.png",
  [Dạng sóng khối đầu tiên ở $2 thin "bit/s"$, trích từ dữ liệu mô phỏng],
  alt: "Nguồn 111 từ 0 đến 1,5 giây. Từ mã 000111 và chuỗi giải mã 111 từ 1,5 đến 3 giây.",
) <h-word-2>

#photo(
  "scope-khoi-2.png",
  [Cửa sổ `Scope` ở $2 thin "bit/s"$, với tín hiệu nguồn ở trên và tín hiệu mã nối tiếp ở dưới],
  alt: "Ảnh Scope của nguồn và mã khối ở tốc độ nguồn 2 bit mỗi giây.",
) <h-scope-2>

#pagebreak(weak: true)
#heading(level: 3, numbering: none)[Kiểm tra đầu ra ở tốc độ 2 bit/s]

Thông số nguồn ở @h-nguon-khoi(b) là cấu hình dùng cho lần chạy này. Trên @h-khoi-2-model, khối `Display` ghi lần lượt BER, số lỗi và tổng số bit so sánh. Khối hiển thị dưới ghi trễ 3 mẫu. @h-khoi-2-thu cho thấy độ lệch theo thời gian giữa nguồn và chuỗi giải mã trên `Scope`.

#photo(
  "bo-sung/khoi-2-mo-hinh.png",
  [Mô hình ở $2 thin "bit/s"$ và kết quả đo 0 lỗi trên 1998 bit],
  alt: "Sơ đồ mã khối với đầu ra đo BER bằng 0, tổng 1998 bit và trễ bằng 3 mẫu.",
) <h-khoi-2-model>

#photo(
  "bo-sung/khoi-2-thu.png",
  [Hai vệt nguồn và giải mã trước khi bù trễ ở $2 thin "bit/s"$],
  alt: "Hai vệt Scope ở tốc độ 2 bit mỗi giây để đối chiếu chuỗi thu và chuỗi nguồn.",
) <h-khoi-2-thu>

#pagebreak(weak: true)
== Câu 5. Mô hình qua kênh nhị phân đối xứng <khoi-c5>

Theo Hình 7.2 của giáo trình #lec, đặt `Sample time` của nguồn bằng $1/1000 thin "s"$ và `Samples per frame` bằng 1. Bộ phát gom 3 bit nguồn trong $3 thin "ms"$ và phát 6 bit mã trong cùng khoảng thời gian, nên tốc độ bit qua kênh là $2000 thin "bit/s"$, tương ứng $0","5 thin "ms"$ mỗi bit mã.

Tại `Binary Symmetric Channel`, đặt `Error probability` bằng $0","01$ và bật `Output vector error`. Vectơ lỗi $e=(e_1,...,e_6)$ ghi vị trí các bit bị lật. Với một từ mã $U$, tín hiệu thu và đặc trưng thỏa
$ r = U ⊕ e, quad s = r H^T = (U ⊕ e) H^T = e H^T. $ <eq-bsc>

Khối `Buffer` phía thu gom đủ 6 bit mã đã qua kênh trước khi giải mã. Vì cả phía phát và phía thu đều gom một khung, chuỗi ra trễ tổng cộng 6 mẫu nguồn, tức $6 thin "ms"$. Tại thời điểm dừng $1 thin "s"$ của mô hình, khối `Display1` trong @h-bsc-model ghi 1 lỗi trên 995 bit đã so sánh. Lần chạy dùng để trích các đồ thị chi tiết kéo dài đến $20 thin "s"$ với cùng cấu hình nguồn và kênh. Kết quả cuối lần chạy này là 14 lỗi trên 19 995 bit.

#photo(
  "bsc-model.png",
  [Mô hình mã khối qua BSC và các nhánh lấy tín hiệu quan sát],
  alt: "Nguồn, bộ mã khối, kênh BSC, bộ giải mã, Scope và các khối đo độ trễ, lỗi bit.",
) <h-bsc-model>

#tbl(
  layout(
    (1.4fr, 1fr, 1.65fr),
    table.header([*Đại lượng*], [*Giá trị*], [*Vị trí thiết lập hoặc đọc*]),
    [Chu kỳ mẫu nguồn],
    [$1 thin "ms"$],
    [Nguồn Bernoulli],
    [Cỡ khung phía phát],
    [3 bit nguồn],
    [Bộ đệm trước bộ mã hóa],
    [Xác suất lật bit],
    [$0","01$],
    [Kênh BSC, khởi tạo 42],
    [Cỡ khung phía thu],
    [6 bit mã],
    [Bộ đệm trước bộ giải mã],
    [Trễ đưa vào phép đo BER],
    [6 mẫu nguồn],
    [Khối đo tỉ lệ lỗi bit],
  ),
  [Thông số chính của mô hình kênh nhị phân đối xứng],
) <b-bsc>

#pagebreak(weak: true)
#heading(level: 3, numbering: none)[Cấu hình phát, thu và đồng bộ BSC]

Ở @h-bsc-channel, nguồn được đặt ở $1000 thin "bit/s"$ và cổng vectơ lỗi của BSC được bật để đưa riêng dấu vị trí lỗi lên `Scope`. Hai mức cấu hình đệm thể hiện ở @h-bsc-buffer. @h-bsc-delay cho thấy `Delay` dịch tín hiệu nguồn để vẽ vệt đối chiếu, còn `Receive delay` căn thẳng hai chuỗi trong phép đo BER. Cả hai dùng giá trị 6 mẫu nguồn.

#gallery(
  [Cài đặt nguồn và kênh BSC xuất vectơ lỗi],
  (
    ("bsc-nguon", [Nguồn có chu kỳ mẫu $1 thin "ms"$]),
    ("bsc-kenh", [BSC có xác suất lỗi $0","01$ và khởi tạo 42]),
  ),
) <h-bsc-channel>

#gallery(
  [Cỡ khung ở hai đầu của mô hình BSC],
  (
    ("bsc-dem-phat", [Bộ đệm phát gom 3 bit nguồn]),
    ("bsc-dem-thu", [Bộ đệm thu gom 6 bit mã]),
  ),
) <h-bsc-buffer>

#gallery(
  [Cấu hình bù 6 mẫu nguồn cho đối chiếu và đo BER],
  (
    ("bsc-tre-doi-chieu", [Khối `Delay` trên đường tham chiếu]),
    ("bsc-tre-ber", [Khối `Error Rate Calculation`]),
  ),
) <h-bsc-delay>

#pagebreak(weak: true)
== Câu 6. Khung có một bit lỗi <khoi-c6>

Chọn khối tin thứ 12, tính từ khối nguồn đầu tiên và bỏ khung khởi tạo. Khối tin $011$ nằm trong khoảng $33$ đến $36 thin "ms"$. Từ @eq-parity, các bit kiểm tra là $(1,1,0)$, nên $U = (1,1,0,0,1,1)$. Trong khoảng $36$ đến $39 thin "ms"$, ngõ ra lỗi của BSC cho $e = (1,0,0,0,0,0)$, tức bit mã thứ nhất bị lật.
$ r = (1,1,0,0,1,1) ⊕ (1,0,0,0,0,0) = (0,1,0,0,1,1). $ <eq-r-1>
Theo @eq-bsc, $s = (1,0,0)$. Đối chiếu @b-syndrome, đặc trưng này chỉ vị trí 1 trong bảng lỗi đơn. Bộ giải mã lật lại bit thứ nhất và nhận
$ hat(U) = (0,1,0,0,1,1) ⊕ (1,0,0,0,0,0) = (1,1,0,0,1,1). $ <eq-corr-1>

Ba bit cuối của $hat(U)$ là $011$, khớp với chuỗi bit giải mã quan sát trong khoảng $39$ đến $42 thin "ms"$ ở @h-bsc-word-1. Dạng sóng cho thấy tín hiệu phát và thu chỉ khác tại khe bit mã đầu tiên, từ $36$ đến $36","5 thin "ms"$. Kết quả phù hợp với khả năng sửa lỗi đơn của mã $(6,3)$.

#photo(
  "bsc-word-1.png",
  [Năm tín hiệu ứng với khung $011$ có một bit lỗi tại vị trí 1],
  alt: "Dữ liệu mô phỏng: nguồn 011, mã 110011, lỗi 100000, thu 010011, giải mã 011.",
) <h-bsc-word-1>

#pagebreak(weak: true)
== Câu 7. Khung có ít nhất hai bit lỗi <khoi-c7>

Chọn khối tin thứ 34, $m = (1,1,0)$, xuất hiện từ $99$ đến $102 thin "ms"$. Theo @eq-parity, ba bit kiểm tra là $(1,0,1)$, nên $U = (1,0,1,1,1,0)$. Trong khung phát kế tiếp từ $102$ đến $105 thin "ms"$, ngõ ra lỗi cho $e = (0,1,0,0,1,0)$. Các bit mã thứ 2 và thứ 5 bị lật.
$ r = (1,0,1,1,1,0) ⊕ (0,1,0,0,1,0) = (1,1,1,1,0,0). $ <eq-r-2>
Gọi $h_i$ là cột thứ $i$ của $H$, viết ở dạng hàng. Khi đó
$ s = h_2 ⊕ h_5 = (0,1,0) ⊕ (0,1,1) = (0,0,1) = h_3. $ <eq-s-2>
Đặc trưng khác 0 cho biết từ thu có lỗi. Vì nó trùng mẫu lỗi đơn ở vị trí 3, bộ giải mã lật bit thứ 3, dẫn đến
$ hat(U) = (1,1,1,1,0,0) ⊕ (0,0,1,0,0,0) = (1,1,0,1,0,0). $ <eq-corr-2>

Từ $hat(U)=110100$ là từ mã hợp lệ của $100$. Ở @h-bsc-word-2, ba bit giải mã trong khoảng $105$ đến $108 thin "ms"$ đúng bằng $100$, khác $110$ tại bit thông tin thứ 2. Bộ thu đã phát hiện lỗi qua đặc trưng, nhưng sửa nhầm vì hai lỗi cho cùng đặc trưng với một mẫu lỗi đơn. Đây là giới hạn bảo đảm sửa sai của mã có $d_"min" = 3$.

#photo(
  "bsc-word-2.png",
  [Năm tín hiệu ứng với khung $110$ có hai bit lỗi tại vị trí 2 và 5],
  alt: "Dữ liệu mô phỏng: nguồn 110, mã 101110, lỗi 010010, thu 111100, giải mã 100.",
) <h-bsc-word-2>

#pagebreak(weak: true)
#heading(level: 3, numbering: none)[Đối chiếu tín hiệu trên Scope]

Hai ảnh dưới đây ghi lại cách quan sát lỗi trên mô hình BSC. Trong @h-bsc-scope-1, xung ở ô thứ ba đánh dấu một bit mã bị lật. Trong @h-bsc-scope-2, hai xung lỗi xuất hiện ở ô thứ ba. Ở ô thứ sáu, tín hiệu sai lệch khác 0 khi chuỗi giải mã khác chuỗi nguồn đã bù trễ.

#photo(
  "bsc-scope-single.png",
  [Ảnh `Scope` minh họa một xung lỗi trên ngõ ra vectơ lỗi],
  alt: "Ảnh Scope gốc với một xung lỗi nhìn thấy trên trục thứ ba.",
) <h-bsc-scope-1>

#photo(
  "bsc-scope-double.png",
  [Ảnh `Scope` minh họa tình huống có hai xung lỗi và sai lệch sau giải mã],
  alt: "Ảnh Scope gốc có hai xung trên kênh vectơ lỗi và sai lệch ở ngõ giải mã.",
) <h-bsc-scope-2>

#pagebreak(weak: true)
#heading(level: 3, numbering: none)[Cửa sổ Scope bổ sung của kênh BSC]

Trong cửa sổ @h-bsc-no-pulse, vệt lỗi ở ô thứ ba giữ mức 0 trong toàn bộ đoạn đang hiển thị. Ngược lại, @h-bsc-two-pulses ghi được hai lần vệt này lên mức 1. Cần căn theo thời lượng $3 thin "ms"$ của khung mã trước khi đếm lỗi trong từng từ mã. Hai khung dùng để tính và kiểm tra giải mã đã được đánh dấu riêng ở @h-bsc-word-1 và @h-bsc-word-2.

#photo(
  "bo-sung/bsc-cua-so-khong-xung.png",
  [Đoạn quan sát BSC có vệt lỗi giữ mức 0],
  alt: "Trong vùng thời gian đang quan sát, ô thứ ba của Scope không có xung lỗi.",
) <h-bsc-no-pulse>

#photo(
  "bo-sung/bsc-cua-so-hai-xung.png",
  [Đoạn quan sát BSC có hai xung trên vệt lỗi],
  alt: "Hai xung được nhìn thấy trên vệt lỗi ở ô thứ ba trong một cửa sổ Scope.",
) <h-bsc-two-pulses>
