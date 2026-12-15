#import "@preview/mitex:0.2.7": mitex
#import "config.typ": tab, tbl

= Casio fx-580VN X và các phép kiểm tra tại bàn thi <casio>

== Chuẩn bị chế độ và hiển thị

+ Nhấn *ON* để bật. Nhấn *MENU*, dùng các phím mũi tên chọn *Tính toán* và xác nhận bằng phím *=*. Đây là chế độ dùng cho tần số, chu kỳ, phân số, logarit và BER.
+ Chọn *SHIFT* → *MENU (SETUP)* → *1 (Input/Output)* → *1 (MathI/MathO)* để dùng phím mẫu phân số và xem kết quả theo $pi$. Sau đó chọn *SHIFT* → *MENU (SETUP)* → *2 (Angle Unit)* → *2 (Radian)*. Kiểm tra chỉ báo R. Khi đề cho góc theo độ, ở bước cuối chọn *1 (Degree)* và kiểm tra chỉ báo D.
+ Chọn *SHIFT* → *MENU (SETUP)* → *3 (Dạng số)* → *3 (Norm)* → *2 (Norm 2)*. Nhấn *S$⇔$D* khi cần đổi giữa phân số chính xác và thập phân. Với BER rất nhỏ có thể dùng *3 (Dạng số)* → *2 (Sci)*, rồi chọn số chữ số có nghĩa muốn hiển thị.
+ Khi nhập số nhỏ, dùng phím *×10^x* để nhập số mũ và phím *(-)* để nhập dấu âm của số mũ. Ví dụ, nhập $10^(-4)$ dưới dạng *1 → ×10^x → (-) → 4*. Muốn nhập $pi$, nhấn *SHIFT* rồi *×10^x*. Khi gõ mẫu phân số hoặc lũy thừa, nhấn *→* để đưa con trỏ ra khỏi ô trước khi nhập đoạn tiếp theo.

Các thao tác bàn phím dựa trên hướng dẫn fx-580VN X của Casio [11]. Tên mục có thể hiển thị bằng tiếng Việt hoặc tiếng Anh tùy ngôn ngữ đã cài.

== Tần số, thời gian và số mẫu

Đưa số về Hz, bit/s và giây trước khi tính. Trong khối `Sine Wave` chuẩn của Simulink, trường `Frequency (rad/sec)` dùng $omega=2 pi f$. Các khối điều biến có trường `Carrier frequency (Hz)` thì nhập trực tiếp giá trị theo Hz.

#mitex(`\omega=2\pi f,\qquad T=\frac{1}{f},\qquad N=\frac{T_b}{T_s}=\frac{f_s}{R_b}.`)

#tbl(tab(
  (1.38fr, 2.10fr, 1.12fr),
  table.header([Mục cần tính], [Thao tác trong chế độ Tính toán], [Kết quả mẫu]),
  [Chu kỳ ứng với $6$ kHz], [Bấm *1 ÷ 6000 =*. Bấm *S$⇔$D* nếu đang thấy phân số. Muốn ghi theo ms, bấm *Ans × 1000 =*.], [$T=0","166667$ ms],
  [Tần số góc của $6$ kHz], [Bấm *2 × SHIFT ×10^x × 6000 =*. Xem hàng chứa $pi$ trước khi đổi sang thập phân.], [$omega=12000 pi$ rad/s],
  [Bước lấy mẫu $f_s=48$ kHz], [Bấm *1 ÷ 48000 =*, sau đó *Ans × 1000000 =* để đổi sang µs.], [$20","833333$ µs],
  [Số mẫu trong một bit], [Với $240$ kHz và $2$ kbit/s, bấm *240000 ÷ 2000 =*.], [$120$ mẫu/bit],
  [Mức mã PCM], [Với $N=8$ bit, bấm *2*, phím lũy thừa, *8*, *→*, *=*.], [$256$ mức],
  [Tần số tức thời FM], [Với $f_c=3000$ Hz và $Delta f=1000$ Hz, bấm *3000 − 1000 =*, rồi *3000 + 1000 =*.], [$2000$ và $4000$ Hz],
  [BER và phần trăm], [Bấm *5 ÷ 49991 =*. Nếu đề hỏi phần trăm, tiếp tục *Ans × 100 =*.], [$1","00018 times 10^(-4)$, hay $0","0100018%$],
), [Các phép tính số thường gặp khi thiết lập mô hình hoặc viết tự luận])

Nếu hệ số mẫu trên một bit được dùng làm tham số nguyên của `Integrate and Dump`, chọn $f_s$ để $f_s/R_b$ là số nguyên. Với QPSK, dùng thời gian một ký hiệu $T_"sym" = 2T_b$ khi khối cộng theo ký hiệu. Bấm thêm *2 × 120 =* nếu trường hợp QPSK giữ nguyên cả $R_b$ và $f_s$ trong ví dụ trên.

== Giá trị lượng giác và dB

+ Để kiểm tra một mẫu, thay $t$ vào đối số rồi bấm cos trong chế độ Radian. Ví dụ tại $t=1/(4 f_c)$, bấm *cos(*, nhập *2 × π × 6000 × (1 ÷ (4 × 6000))* rồi đóng ngoặc của cos và bấm *=*. Kết quả bằng 0 trong sai số tính toán.
+ Để kiểm tra tỉ số ở thang dB của máy thu hoặc kênh, nhập *10 × log(2) =* với phím *log* cơ số 10, được $3","01030$ dB. Nếu nhập theo chiều ngược, bấm *10*, phím lũy thừa, nhập *(4 ÷ 10)*, bấm *→* rồi *=*, được $2","51189$ cho mức $4$ dB. Đây là các tỉ số công suất hoặc năng lượng cùng loại.
+ Với hai bit trên một ký hiệu QPSK, chênh lệch giữa $E_s\/N_0$ và $E_b\/N_0$ là $10 log_10 2$ dB. Ví dụ nhập mức $5$ dB ở chế độ $E_s\/N_0$ thì $E_b\/N_0=5-3","01030 approx 1","98970$ dB. Kiểm tra nhãn trường trước khi thay số.

== Entropy và hiệu suất Huffman

+ Trong chế độ Tính toán, nhập đối số dương của logarit. Có thể dùng mẫu log có hai ô: nhấn phím log cơ số bất kỳ, nhập *2* ở ô cơ số, bấm *→*, nhập *0.8* ở ô đối số, bấm *→* để thoát rồi *=*. Kết quả $log_2 0","8 approx -0","3219281$.
+ Cách thuận tiện khi nhân nhiều hạng là dùng phím log cơ số 10 rồi chia. Nhập biểu thức hoàn chỉnh theo thứ tự `(-)(0.8×log(0.8)+0.2×log(0.2))÷log(2)` với *(-)* là phím dấu âm. Kết quả $H approx 0","7219281$ bit/bit nguồn.
+ Với khối hai bit, bấm *2 × Ans =* để lấy entropy của khối. Bấm *Ans ÷ 1.56 × 100 =* để được $92","5549%$. Nếu làm bậc 3, tính lại entropy của một bit rồi dùng *3 × Ans =* và *Ans ÷ 2.184 × 100 =*. Kết quả $99","1659%$.
+ Khi đếm các nhóm đồng xác suất, nhập *3 → SHIFT → ÷ (nCr) → 2 → =* để tính số cách đặt hai bit 1 trong ba vị trí. Mỗi nhóm cụ thể vẫn tính xác suất bằng tích xác suất theo các bit của nhóm, chẳng hạn $P(101)=0","2 times 0","8 times 0","2=0","032$.

== Nhị phân, bát phân và cộng modulo 2

+ Nhấn *MENU* và chọn *Hệ cơ số N* (*Base-N*). Nhấn phím *log (BIN)* có nhãn xanh BIN. Đây là phím log thập phân nằm cạnh *ln*. Nhập *1 1 0 1 =* rồi kiểm tra chỉ báo *Bin*.
+ Nhấn *ln (OCT)*, đọc phần cuối là *15*. Vì đây là hệ 8, kết quả phải ghi $1101_2=15_8$. Nhấn *x² (DEC)* sẽ thấy *13* là giá trị thập phân của cùng số. Chuyển lại *BIN*, dùng *AC* rồi lần lượt nhập `1010` và `0100`, xác nhận từng số rồi chọn *OCT* để được `12` và `4`. Viết đủ bốn hệ số trên giấy dù máy bỏ số 0 ở đầu.
+ Trong *Base-N* ở chế độ BIN, nhập `101`, nhấn *OPTN*, chọn *xor* trong danh sách, nhập `011` rồi bấm *=*. Kết quả cuối là `110` vì XOR thực hiện riêng từng vị trí. Khi chuyển về *Tính toán*, nhập biểu thức số thực bình thường.
+ Để tìm số dư của một tổng nguyên dương, tính tổng trước. Với $1+1+1=3$, nhập *3*, nhấn *ALPHA* rồi phím *mẫu phân số* có nhãn đỏ *÷R*, nhập *2*, nhấn *=*. Đọc *R=1*. Khi tổng bằng 0 hoặc 1, kết quả modulo 2 chính là tổng đó. Khi thực hiện từng phần tử của tích $r H^T$, chỉ cộng các tích có hệ số bằng 1, rồi lấy phần dư sau khi đã tính xong tổng.

Quy tắc đọc nhanh cho các cổng cộng trong bộ mã là tổng số bit 1 chẵn cho đầu ra 0 và lẻ cho đầu ra 1. Viết đủ thứ tự các bit đầu ra theo $G_1, G_2, G_3$ trước khi nối chuỗi.

== Lập bảng các mẫu liên tiếp

+ Để tính các mức của Đề mẫu 1, đặt *Radian*. Nhấn *SHIFT* → *MENU (SETUP)* → *▼* → *▼* → *1 (Table)* → *1* để chỉ nhập $f(x)$. Sau đó nhấn *MENU*, chọn *Bảng giá trị* (*Table*) rồi bấm *=*.
+ Ở dòng $f(x)$, nhập `sin(π × x ÷ 16)`. Để gõ biến $x$, nhấn *ALPHA* và phím có chữ $x$ màu đỏ. Đóng ngoặc và bấm *=*. Nhập *Start = 0*, *End = 5*, *Step = 1*, bấm *=* sau từng giá trị. Cột $x$ là số thứ tự mẫu. Cột $f(x)$ lần lượt cho 0; 0,19509; 0,38268; 0,55557; 0,70711 và 0,83147 V. Chép mức trước khi làm tròn để tránh dồn sai số. Với luồng 6 kHz, sửa số 16 thành 4 và đọc các dòng 0, 1, 2.
+ Khi lập bảng cho PCM, thay đối số của sin bằng góc trên một mẫu. Ví dụ L16 có 12 mẫu/chu kỳ và biên độ 0,8 V. Nhập `0.8 × sin(2 × π × x ÷ 12)`, dùng $x=0$ đến 3, bước 1. Nhận các mức 0; 0,4; 0,69282 và 0,8 V. Chuyển về *Tính toán* để tìm khoảng lượng tử.

== Kiểm tra một cột của đặc trưng mã khối

Với `r = 011111` của L09, ba cột của $H^T$ là ba hàng đã viết dưới dạng véc-tơ trong lời giải. Tính từng tích vô hướng trên tập số nguyên rồi lấy dư theo 2. Máy hỗ trợ ma trận tối đa $4 times 4$, nên có thể chia mỗi tích độ dài 6 thành hai tích độ dài 3. Với bài chỉ có số 0 và 1, nhập trực tiếp tổng các phần tử cần cộng thường nhanh hơn.

+ Lấy cột thứ hai của $H^T$ là `010110`. Ba vị trí có hệ số 1 là 2, 4 và 5. Chép lần lượt bit ở đúng vị trí của $r$, rồi bấm `1 + 1 + 1 =`. Kết quả nguyên là 3. Nhập `3 ÷R 2 =` để đọc số dư 1. Đây là bit đặc trưng thứ hai.
+ Với cột thứ nhất, vị trí 1, 4 và 6 cho $0+1+1=2$, dư 0. Với cột thứ ba, vị trí 3, 5 và 6 cho $1+1+1=3$, dư 1. Viết $s="011"$, so bảng cột để xác định vị trí 5. Nếu phép chia chẵn hiện thương nguyên, ghi phần dư 0.
+ Để thử với ma trận con, vào *MENU* → *Matrix*, chọn *MatA*, kích thước *1 × 3*, nhập ba bit đầu của $r$, bấm *=* sau từng ô. Nhấn *AC* → *OPTN* → *1 (Define Matrix)* → *MatB*, chọn *3 × 1* và nhập ba hệ số cột tương ứng. Nhấn *AC*, dùng *OPTN* để chèn *MatA*, nhấn *×*, chèn *MatB* rồi nhấn *=*. Cộng với tích của ba vị trí còn lại rồi lấy dư khi chia 2.

== Đổi mức PCM sang từ bit và kiểm tra lại

+ Với mẫu −0,4 V, miền $[-1;1]$ V và 8 bit, chọn *Tính toán*. Bấm *2 ÷ 256 =* để nhận bước $0","0078125$ V. Tiếp tục nhập `((-0.4)+1)÷(2÷256)` bằng phím dấu âm ở ô −0,4, rồi bấm *=*. Kết quả $76","8$ nằm từ 76 đến dưới 77, nên chọn khoảng thứ 76.
+ Vào *Base-N*, chọn *DEC* bằng phím *x²*, nhập *76 =*. Nhấn *log (BIN)*. Lấy đúng 8 chữ số cuối, được `01001100`. Dùng cùng phép kiểm tra cho mẫu +0,3 V với chỉ số 166, được `10100110`.
+ Khi khối dùng mã có dấu và cho $q=-52$, trở lại *Tính toán* và bấm *256 − 52 =* để được 204. Vào *Base-N*, chọn DEC, nhập *204 =* rồi chọn BIN, đọc `11001100`. Để đọc ngược, nhập từ bit trong BIN, chuyển sang DEC nhận 204 rồi trừ 256. Bit đầu bằng 0 thì đọc giá trị DEC trực tiếp.

#metadata(none) <casio-cuoi>
