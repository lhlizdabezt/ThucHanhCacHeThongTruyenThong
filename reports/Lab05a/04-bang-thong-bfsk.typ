#import "config.typ": *

= Băng thông của tín hiệu BFSK

Từ mô hình hai nhánh của Phần 3, đặt một `Raised Cosine Transmit Filter` trên nhánh dữ liệu $b(t)$ và một khối cùng loại trên nhánh dữ liệu bù $1-b(t)$ trước khi nhân với hai sóng mang. Cấu hình ban đầu dùng $r=1$, độ dài lọc 10 ký hiệu, 10 mẫu ngõ ra trên ký hiệu và hệ số khuếch đại bổ sung bằng 1.

#capture(
  "bfsk-user-model-filter",
  [Mô hình khảo sát băng thông BFSK có hai bộ lọc phát, tương ứng Hình 5.8 của bài thực hành.],
)

Hai bộ lọc phải có cùng hệ số roll-off và cùng thông số thời gian. Đường nhánh dưới tạo dữ liệu bù bằng cách cộng $-1$ rồi nhân $-1$, tức $-(b(t)-1)=1-b(t)$; không dùng một nguồn bit ngẫu nhiên độc lập cho nhánh này.

#configuration(
  "cfg-tx-bfsk-r1",
  [Thông số bộ lọc phát nhánh trên của BFSK ở trường hợp roll-off bằng 1; nhánh dữ liệu bù được đặt cùng cấu hình.],
  width: 85%,
)

== Câu 1. Nhận xét phổ và so sánh với BFSK chưa lọc

#step(1, [Quan sát tín hiệu dải gốc sau bộ lọc phát.])
`Spectrum Analyzer1` quan sát ngõ ra bộ lọc nhánh trên ở tốc độ 10.000 mẫu/s. Với $r=1$, vùng phổ chính kéo dài từ 0 đến gần 1 kHz trên ảnh một phía, sau đó suy giảm rõ. Nhánh dưới dùng cùng bộ lọc và cùng tốc độ ký hiệu nên có cùng giới hạn băng thông, dù chi tiết phổ của một chuỗi hữu hạn không nhất thiết trùng từng điểm.

#capture(
  "bfsk_58_spectrum1_r1",
  [Phổ dải gốc BFSK sau bộ lọc phát với r = 1; mép vùng chính gần 1 kHz.],
)

#step(2, [Quan sát phổ tổng sau hai bộ nhân.])
Sau điều chế, hai vùng phổ chính được đưa lên quanh 10 kHz và 15 kHz. Với băng thông dải gốc một phía 1 kHz, hai vùng mong muốn lần lượt gần 9–11 kHz và 14–16 kHz. Khoảng giữa hai vùng không chứa một nhánh điều chế thứ ba.

#capture(
  "bfsk_58_spectrum2_r1",
  [Phổ BFSK với r = 1: hai cụm chính quanh 10 kHz và 15 kHz; còn các ảnh phổ ngoài cụm mong muốn.],
)

#step(3, [So sánh với phổ chưa lọc ở Câu 6, Phần 3.])
Bộ lọc làm sườn chuyển tiếp của tín hiệu điều khiển mềm hơn, giúp các vùng phổ chính có giới hạn rõ hơn và giảm phần phổ do chuyển mức đột ngột. Các đỉnh quanh 10 kHz và 15 kHz vẫn tồn tại vì tần số hai sóng mang không đổi.

Ảnh phổ tổng còn thể hiện các cụm phụ ở ngoài hai vùng mong muốn. Cũng như OOK, ngõ ra lọc phát ở 10 kHz được giữ mẫu khi đưa đến bộ nhân làm việc ở 100 kHz nên có ảnh phổ của quá trình chuyển tốc độ. Vì vậy, ảnh đo không chứng minh tín hiệu thực thi bị giới hạn tuyệt đối trong khoảng 9–16 kHz. Khoảng này là băng thông bao lý thuyết của hai cụm BFSK cần khảo sát; phần ngoài băng phải được nhận xét riêng.

== Câu 2. Tính băng thông BFSK với roll-off bằng 1

#step(1, [Ghi các đại lượng đã xác định.])
Tốc độ ký hiệu là $R_s=1000$ baud; hai sóng mang là $f_1=10$ kHz và $f_2=15$ kHz; độ dịch tần là $Delta f="2,5"$ kHz. Theo công thức của bài thực hành:
$ W_("SSB") = (1+r) R_s/2, $
$ W_("DSB") = (1+r) R_s + 2 Delta f. $

#step(2, [Tính băng thông dải gốc một phía của mỗi nhánh.])
$
  W_("SSB") = (1+1) times 1000/2
  = 1000 " Hz" = 1 " kHz".
$

Phổ dải gốc một phía kết thúc gần 1 kHz, phù hợp vùng chuyển tiếp quan sát được trên `Spectrum Analyzer1`. Nếu hiển thị hai phía thì mỗi nhánh có dải tương ứng từ $-1$ đến $+1$ kHz.

#step(3, [Tính băng thông bao dải qua.])
$
  W_("DSB") = (1+1) times 1000 + 2 times 2500
  = 7000 " Hz" = 7 " kHz".
$

#step(4, [Kiểm tra bằng hai mép phổ ngoài cùng.])
Vì $f_1<f_2$, mép ngoài thấp nhất là mép dưới của nhánh 10 kHz và mép ngoài cao nhất là mép trên của nhánh 15 kHz:
$ f_("thấp") = f_1-W_("SSB") = 10-1 = 9 " kHz", $
$ f_("cao") = f_2+W_("SSB") = 15+1 = 16 " kHz", $
$ W_("DSB") = f_("cao")-f_("thấp") = 16-9 = 7 " kHz". $

Hai cách tính cho cùng kết quả. Hai cụm chính trong ảnh phổ nằm gần các khoảng 9–11 kHz và 14–16 kHz nên các mép ngoài phù hợp với phép tính. Băng thông bao 7 kHz bao gồm cả khoảng cách giữa hai cụm; không cộng riêng hai độ rộng 2 kHz rồi kết luận băng thông theo công thức của đề bằng 4 kHz.

== Câu 3. Tính lại băng thông khi roll-off bằng 0,5

#step(1, [Thay hệ số roll-off trên cả hai nhánh.])
Đặt `Rolloff factor = 0.5` ở cả hai `Raised Cosine Transmit Filter`. Giữ nguyên $R_s=1000$ baud, $f_1=10$ kHz, $f_2=15$ kHz và $Delta f="2,5"$ kHz.

#step(2, [Tính băng thông dải gốc.])
$
  W_("SSB") = (1+"0,5") times 1000/2
  = 750 " Hz" = "0,75" " kHz".
$

#step(3, [Tính băng thông bao dải qua.])
$
  W_("DSB") = (1+"0,5") times 1000 + 2 times 2500
  = 6500 " Hz" = "6,5" " kHz".
$

#step(4, [Kiểm tra vị trí các mép phổ.])
Nhánh 10 kHz có vùng mong muốn 9,25–10,75 kHz; nhánh 15 kHz có vùng mong muốn 14,25–15,75 kHz. Hai mép ngoài và độ rộng bao là:
$ f_("thấp") = 10-"0,75" = "9,25" " kHz", $
$ f_("cao") = 15+"0,75" = "15,75" " kHz", $
$ f_("cao")-f_("thấp") = "15,75"-"9,25" = "6,5" " kHz". $

#step(5, [So sánh với trường hợp roll-off bằng 1.])
Băng thông dải gốc mỗi nhánh giảm 250 Hz; băng thông bao dải qua giảm từ 7 xuống 6,5 kHz. Do khoảng cách hai sóng mang giữ nguyên 5 kHz, tỷ lệ giảm băng thông bao là:
$ (7000-6500)/7000 times 100% approx "7,14"%. $

#capture(
  "bfsk_58_spectrum1_r05",
  [Phổ dải gốc BFSK khi r = 0,5; vùng chuyển tiếp thu hẹp về gần 0,75 kHz.],
)
#capture(
  "bfsk_58_spectrum2_r05",
  [Phổ dải qua BFSK khi r = 0,5; băng thông bao hai cụm mong muốn là 6,5 kHz.],
)
