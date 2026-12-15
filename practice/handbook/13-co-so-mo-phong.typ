#import "config.typ": tab, tbl
#import "hinh-ly-thuyet.typ": nrz

= Bài 1. Lấy mẫu, đọc phổ và lọc số <bai-mot>

Bài này củng cố thao tác được dùng trong các mô hình AM, FM, PCM và điều biến số. Đề cương HK1/26–27 bắt đầu từ Bài 2. Các kết quả sau bám theo phần thực hành của Bài 1. [1], [4, tr. 5–7]

== Nguồn sin 1 kHz và cách đổi chu kỳ mẫu

+ *Câu 1.* Nối nguồn sóng sin (`Sine Wave`) kiểu thời gian vào cửa sổ dạng sóng (`Scope`). Đặt biên độ 2 V, bias 0, $omega=2pi times 1000$ rad/s, pha 0, chu kỳ mẫu $T_s=1/10000=100$ µs. Chu kỳ sin là 1 ms, có 10 mẫu. Vẽ trục $t$ theo ms, mức theo V. Mẫu lớn nhất là $2sin(2pi/5) approx 1","9021$ V.
+ *Câu 2.* Dùng $x[n]=2sin(2pi f n T_s)$ và thay từng chu kỳ. Ở $T_s=1/(2f)=0","5$ ms, $x[n]=2sin(pi n)=0$ với $n$ nguyên. Vệt mức gần 0 là kết quả hai mẫu của mỗi chu kỳ đều rơi vào điểm qua 0. Ở $T_s=1/(5f)=0","2$ ms, các mức trong một chu kỳ lần lượt là $0$, $1","9021$, $1","1756$, $-1","1756$, $-1","9021$ V. Ở $T_s=1/(15f) approx 0","066667$ ms có 15 mẫu, mức dương cao nhất $2sin(8pi/15) approx 1","9890$ V. Khi vẽ cả ba trường hợp, giữ nguyên chu kỳ 1 ms và chỉ đổi khoảng cách giữa các bậc.
+ Khi đặt tham số mô hình, dùng $f_s>2f_"max"$ để tránh trường hợp sát biên trong bài. Trên Scope phóng đúng từng khoảng mẫu để nhìn được bậc, rồi so tương quan với mẫu lý thuyết.

#figure(image("figures/bai1-sine-10mau.png", width: 100%),caption:[Dạng sóng sin 1 kHz trong Bài 1, nguồn 2 V và 10 mẫu mỗi chu kỳ])

== Nguồn Bernoulli và ý nghĩa xác suất 0

+ *Câu 1.* Đặt nguồn bit ngẫu nhiên (`Bernoulli Binary Generator`), xác suất 0 bằng 0,5, `Samples per frame = 1`, `Sample time = 1/10` s. Nối `Scope`. Mỗi bậc 0 hoặc 1 dài 0,1 s. Vẽ chuỗi đọc từ Scope, ghi rõ nó phụ thuộc giá trị khởi tạo. Hình dưới minh họa thời điểm giữ và đổi mức qua năm bit.
+ *Câu 2.* Đặt lần lượt xác suất 0 bằng 0, 0,5 và 1. Khi bằng 0, đầu ra luôn là 1. Khi bằng 1, đầu ra luôn là 0. Khi bằng 0,5, về dài hạn hai tần suất gần nhau. Nếu đổi lần chạy, tỷ lệ mẫu của một đoạn ngắn có thể khác 0,5.
+ *Câu 3.* Để đạt $10$ kbit/s với một mẫu trên bit, đặt $T_s=1/10000=0","0001$ s, tức 100 µs.

#figure(nrz((1,0,0,1,0),[Mức bit],ticks: ((0,[0]),(1,[0,1]),(2,[0,2]),(3,[0,3]),(4,[0,4]),(5,[0,5]))),caption:[Vệt bit minh họa cho nguồn 10 bit/s, mỗi khoảng 0,1 s])

== Đo phổ và mạch nhân

+ *Phân tích sin.* Đặt nguồn `Sine Wave` 1 V, $f=1$ kHz, pha 0, $T_s=1/10000$ s. Nối bộ phân tích phổ (`Spectrum Analyzer`) với nhịp vào 10 kHz. Bật bộ đệm đầu vào nếu phiên bản khối có tùy chọn như bài giảng. Phổ một phía có đỉnh 1 kHz, hai phía có hai vạch đối xứng ±1 kHz. Với Bias 0, nguồn lý tưởng có DC bằng 0.
+ *Mạch nhân, Câu 1.* Chia một nguồn vào cả hai ngõ của bộ nhân (`Product`). Chọn $T_s=100$ µs, vì tần số cao nhất sau nhân là 2 kHz và $10000>2 times 2000$ Hz. Với $A=1$, $f=1000$ Hz, $phi=0$,
  $
    y(t)&=sin^2(2000pi t)=(1-cos(4000pi t))/2.
  $
+ *Câu 2.* Vẽ dạng không âm có chu kỳ $0","5$ ms. Tại $t=0$, 0,1, 0,2, 0,3 và 0,4 ms, lần lượt thay vào $sin^2(2000 pi t)$ để được $0$, $0","3455$, $0","9045$, $0","9045$, $0","3455$. Đến 0,5 ms, mức về 0 và chu kỳ lặp lại. Vẽ phổ biên độ một phía với một vạch 0 Hz biên độ 0,5 và một vạch 2 kHz biên độ 0,5. Dấu âm của hệ số cos chỉ quy ước pha. Khi vẽ phổ hai phía thì hai vạch ±2 kHz có biên độ mỗi vạch 0,25.
+ *Câu 3.* Có hai thành phần nếu kể cả DC, tại 0 và 2 kHz. Thành phần dao động duy nhất của đầu ra là 2 kHz.

#figure(image("figures/bai1-product.png", width: 100%),caption:[Dạng sóng của tích hai ngõ cùng nguồn sin trong Bài 1])

== Lọc FIR Hamming và cách đọc độ lợi

+ *Câu 1–2.* Thêm hai `Sine Wave` kiểu Time based, biên độ 1 V, Bias và pha 0, cùng $T_s=1/30000$ s. Nhập `2*pi*1000` và `2*pi*3000` ở ô tần số góc. Nối nguồn 1 kHz đến cổng 1 và nguồn 3 kHz đến cổng 2 của `Add` dấu `++`. Rẽ ngõ Add sang `Spectrum Analyzer1` và vào `Digital Filter Design`. Nối ngõ lọc đến `Spectrum Analyzer2`. Dùng solver rời rạc bước `1/30000` s. Phổ dương trước lọc có hai vạch 1 và 3 kHz theo biểu thức $x(t)=sin(2000pi t)+sin(6000pi t)$.
+ *Câu 3.* Trong `Digital Filter Design` chọn `Lowpass` → `FIR` → `Window Hamming`, đặt `Specify order = 10`, bật `Scale Passband`, nhập `Fs = 30000` Hz, `Fc = 1500` Hz. Áp dụng cấu hình rồi mở đồ thị đáp ứng biên độ. Vẽ đoạn quanh 0 dB ở tần số thấp, đoạn chuyển tiếp rộng và mức suy giảm mạnh hơn khi vượt 3 kHz.
+ *Câu 4.* Đặt con trỏ lần lượt ở 1, 1,5 và 3 kHz, đọc độ lợi theo dB. Với cấu hình chuẩn hóa tại DC, độ lợi tuyến tính ở các điểm này xấp xỉ $0","918783$, $0","825714$, $0","455537$. Ví dụ, $20log_10(0","455537) approx -6","829519$ dB. Giữ nguyên thiết lập lọc khi di chuyển con trỏ.
+ *Câu 5.* Đo phổ sau lọc với cùng nhịp. Vạch 1 kHz còn khoảng $0","9188$ V, vạch 3 kHz còn khoảng $0","4555$ V theo độ lợi tính được và các nguồn có biên độ 1 V. Quan sát hai vạch; tần số 3 kHz suy giảm mạnh hơn. Đọc biên độ tại vùng đã qua quá độ.
+ *Câu 6.* Đổi bậc lần lượt thành 15, 20 và 30, giữ nguyên $F_s,F_c$ và cửa sổ. Áp dụng từng lần rồi chép đáp ứng mới. Từ bậc 10 lên 30, mức ở 3 kHz giảm từ khoảng $-6","83$ dB xuống $-39","04$ dB. Mức ở 1 kHz cũng giảm. Ghi cả hai để đánh giá khả năng phân tách.

#tbl(tab((.84fr,1.2fr,1.26fr,1.2fr),
  table.header([Bậc], [Tại 1 kHz (dB)], [Tại 1,5 kHz (dB)], [Tại 3 kHz (dB)]),
  [10], [−0,735743], [−1,663409], [−6,829519],
  [15], [−1,394826], [−3,167677], [−13,401338],
  [20], [−1,968407], [−4,513014], [−20,613847],
  [30], [−2,258271], [−5,828228], [−39,039202],
), [Độ lợi của các bộ lọc theo cấu hình Bài 1, đối chiếu trên MATLAB R2025b])

#figure(
  stack(spacing: 5pt,
    align(center)[#image("figures/bai1-fir10.png", width: 61%) #parbreak() (a) Bậc 10],
    align(center)[#image("figures/bai1-fir30.png", width: 94%) #parbreak() (b) Bậc 30],
  ),
  caption:[Đáp ứng biên độ trong Digital Filter Design với cùng tần số lấy mẫu và tần số cắt],
)
