#import "config.typ": *
#import "results.typ": *
= Giải điều chế FM bằng tách sóng đường bao

== Cơ sở của chuỗi khối thu

#step(1, [Lấy đạo hàm để chuyển biến thiên tần số thành biến thiên biên độ.])
Đặt $theta(t)=omega_c t+2 pi k_f integral_0^t m(tau) dif tau$. Theo phương trình (4) của giáo trình:
$
  z_("FM")(t)=(dif y_("FM"))/(dif t)
  =-V_c[omega_c+2 pi k_f m(t)]sin theta(t).
$
Biên độ của tín hiệu đạo hàm phụ thuộc $m(t)$. Vì $f_c>k_f V_m$, tần số tức thời luôn dương trong cả hai trường hợp của bài.

#step(2, [Bình phương và tách phần tần số thấp.])
Sử dụng $sin^2 theta=(1-cos(2 theta))/2$, đúng như phương trình (5) của giáo trình:
$
  z_("FM")^2(t)=(V_c^2)/2 [omega_c+2 pi k_f m(t)]^2
  -(V_c^2)/2 [omega_c+2 pi k_f m(t)]^2 cos(2 theta(t)).
$
Gọi hạng thứ hai là $"HF"(t)$. Đây là thành phần cao tần được loại bằng lọc thông thấp. Với $m(t)=V_m sin(2 pi f_m t)$, khai triển phần còn lại theo phương trình (6):
$ z_("FM")^2(t)=C_0+A_1 sin(2 pi f_m t)-A_2 cos(4 pi f_m t)-"HF"(t), $
trong đó
$ C_0=(V_c^2 omega_c^2)/2+pi^2 k_f^2 V_c^2 V_m^2, $
$ A_1=2 pi k_f omega_c V_c^2 V_m, quad A_2=pi^2 k_f^2 V_c^2 V_m^2. $
Sau bình phương, ngoài DC còn có thành phần 500 Hz cần giữ và thành phần 1.000 Hz cần giảm. Bỏ qua hạng 1.000 Hz trước khi chọn bộ lọc sẽ đánh giá quá tốt kết quả giải điều chế.

#step(3, [Tính các hệ số trong mô hình lý tưởng liên tục.])
Với $V_c=V_m=1$, $omega_c=10000 pi$ và $k_f=1000$:
$ C_0=51 dot 10^6 pi^2 approx 5,0335 dot 10^8, $
$ A_1=20 dot 10^6 pi^2 approx 1,9739 dot 10^8, $
$ A_2=10^6 pi^2 approx 9,8696 dot 10^6. $
Nếu bộ lọc giữ hoàn toàn 500 Hz và loại hoàn toàn 1.000 Hz cùng cao tần, tín hiệu thu sau lọc là $q(t)=C_0+A_1 sin(2 pi f_m t)$. Phép căn chỉnh lý tưởng là
$ m_("thu")(t)=(q(t)-C_0)/(A_1)=sin(1000 pi t). $
Đơn vị của các hệ số trên là đơn vị tín hiệu sau bình phương đạo hàm, tương ứng V²/s²; các hệ số không phải biên độ điện áp của tín hiệu thông tin.

#shot(
  "085203",
  [Sơ đồ thu trong buổi thực hành: đạo hàm, bình phương, lấy mẫu, lọc, trừ hằng số và chia hệ số.],
)

== Câu 1. Thiết kế bộ lọc Digital Filter Design

#step(1, [Xác định dải cần giữ và thành phần cần chặn.])
Tín hiệu mong muốn có tần số 500 Hz; thành phần thấp không mong muốn gần nhất là $2f_m=1000$ Hz. Vì vậy chọn tần số cắt giữa hai giá trị:
$ 500 < f_("lọc") < 1000 quad "Hz". $
Giá trị sử dụng là $f_("lọc")=750$ Hz và $f_s=50000$ Hz. Tần số cắt chuẩn hóa theo Nyquist bằng
$ W_n=f_("lọc")/(f_s/2)=750/25000=0,03. $

#step(2, [Đối chiếu bộ lọc trong ảnh với bộ lọc thực sự lưu trong mô hình.])
Ảnh đầu buổi cho thấy bộ lọc Butterworth bậc 12; ảnh tiếp theo cho thấy FIR cửa sổ Hamming bậc 12. Cả hai ảnh đều đặt tần số cắt 750 Hz. Mô hình được lưu để kiểm tra hiện dùng FIR Hamming *bậc 330*, có 331 hệ số. Bậc bộ lọc cần được đọc từ mô hình đang chạy, không suy ra từ một ảnh cấu hình cũ.
#shot(
  "082533",
  [Cấu hình Butterworth bậc 12, tần số cắt 750 Hz và tần số lấy mẫu 50 kHz ở đầu buổi thực hành.],
  width: 82%,
)
#shot(
  "083337",
  [Cấu hình FIR Hamming bậc 12 trong quá trình thử nghiệm. Đây là cấu hình thử, khác bộ lọc bậc 330 lưu trong mô hình cuối.],
  width: 82%,
)

#step(3, [Kiểm tra hệ số truyền của bộ lọc được lưu.])
Với $b_r$ là các hệ số FIR, tín hiệu ra bộ lọc được tính bằng
$ q[n]=sum_(r=0)^330 b_r u[n-r]. $
Đáp ứng tại tần số $f$ được kiểm tra trực tiếp từ 331 hệ số của khối:
$ H(f)=sum_(r=0)^330 b_r exp(-j 2 pi f r/f_s). $
Đây là phép đối chiếu hệ số của bộ lọc số với từng thành phần đã xác định trong phương trình (6), không phải một phương pháp giải điều chế khác.

#figure(
  tab(
    (3cm, 3cm, 1fr),
    [*Tần số*],
    [*Độ lớn*],
    [*Nhận xét*],
    [500 Hz],
    [0,994463],
    [Thành phần thông tin được giữ gần như toàn bộ.],
    [750 Hz],
    [0,498025],
    [Điểm cắt của FIR cửa sổ xấp xỉ mức biên độ một nửa.],
    [1.000 Hz],
    [0,00231522],
    [Thành phần gấp đôi tần số giảm mạnh.],
  ),
  kind: table,
  caption: [Đáp ứng đo từ hệ số FIR bậc 330 trong mô hình.],
  supplement: [Bảng],
)

#step(4, [Tính trễ của FIR và giải thích lựa chọn bậc.])
FIR Hamming đối xứng có trễ tuyến tính tương ứng 165 mẫu:
$ tau_("FIR")=(330/2)T_s=165 dot 20 quad "µs"=3,3 quad "ms". $
Tần số 500 Hz tương ứng chu kỳ 2 ms. Trễ 3,3 ms vì vậy làm tín hiệu thu lệch pha rõ rệt trên Scope, dù tần số thu đúng. FIR bậc 12 có vùng chuyển tiếp rộng khi dùng cùng tần số lấy mẫu 50 kHz; cấu hình bậc 330 tạo sự phân biệt rõ hơn giữa 500 và 1.000 Hz, với chi phí là độ trễ dài hơn. Khi so sánh dạng sóng, phải xét độ trễ và bỏ đoạn quá độ khởi động.

== Câu 2. Phổ sau lọc tại Spectrum Analyzer2

#step(1, [Dự đoán phổ trước khi trừ DC.])
Đầu ra bộ lọc vẫn chứa thành phần DC lớn và cặp thành phần thông tin tại ±500 Hz. Thành phần ±1.000 Hz còn dư tùy mức suy giảm của bộ lọc; các cụm cao tần phải giảm mạnh. Spectrum Analyzer2 nằm *trước* khối `Add`, nên không được kết luận DC đã bị loại tại điểm đo này.

#shot(
  "083908",
  [Phổ sau lọc trong quá trình thực hành: đỉnh tại DC cùng các cụm còn dư.],
)
#shot(
  "085050",
  [Phổ sau lọc ở lần chạy sau, trước phép trừ DC. Các cụm cao tần còn lại cho thấy cần kiểm tra cấu hình đang dùng.],
)

#step(2, [Phân biệt phổ sau lọc với phổ đầu ra đã căn chỉnh.])
Spectrum Analyzer3 nằm sau `Divide`; điểm đo này dùng để đánh giá tín hiệu thu cuối. Nếu DC đã được trừ đúng, thành phần 500 Hz là thành phần chủ yếu; vẫn cần kiểm tra méo do 1.000 Hz và sai số của phép đạo hàm. Các ảnh thực hành có đỉnh DC lớn hoặc cụm cao tần không được dùng làm bằng chứng tín hiệu đã khôi phục hoàn toàn.
#shot(
  "085054",
  [Phổ ở điểm đo cuối trong mô hình thực hành, dùng để đối chiếu ảnh hưởng của hệ số căn chỉnh ban đầu.],
)

#step(3, [Đánh giá kết quả của mô hình đã kiểm tra.])
Trong bản dùng sai phân và FIR bậc 330, các phổ được chụp bổ sung trực tiếp từ Spectrum Analyzer. Việc loại DC được thực hiện sau lọc, còn việc giảm 1.000 Hz thuộc nhiệm vụ của FIR. Hai thao tác này xử lý hai thành phần khác nhau nên không thay thế lẫn nhau.

== Câu 3. Dạng sóng sau giải điều chế tại Scope1

#step(1, [Đọc kết quả của mô hình thực hành gốc.])
Hằng số trừ DC ban đầu là $1,942 dot 10^9$; hệ số chia trong mô hình được lưu là $7,2 dot 10^8$. Một số ảnh trước đó dùng $6 dot 10^8$. Đây là các giá trị căn chỉnh của từng lần thử, không bằng các hệ số lý tưởng liên tục đã tính ở mục 3.1.
#shot(
  "083939",
  [Scope thực hành khi chồng tín hiệu gốc với tín hiệu thu: có lệch pha và lệch mức DC.],
)
#shot(
  "084001",
  [Scope hai ô hiển thị riêng tín hiệu thông tin và tín hiệu thu trong quá trình điều chỉnh.],
)
#shot(
  "084730",
  [Ảnh Scope bổ sung cho thấy biên độ và mức nền còn khác tín hiệu gốc khi dùng hệ số căn chỉnh thử nghiệm.],
)

#step(2, [Xác định nguyên nhân sai lệch của khối đạo hàm.])
Đầu ra của khối FM trong mô hình là tín hiệu lấy mẫu. Khối `Derivative` liên tục nhận tín hiệu không khả vi tại các thời điểm cập nhật và phát cảnh báo khi mô phỏng. Với chuỗi xung lấy mẫu và khâu giữ mẫu tiếp theo, độ lớn sau bình phương còn phụ thuộc thời điểm solver đánh giá đạo hàm. Do đó không dùng một hệ số chia cố định để khẳng định mọi cấu hình đều có biên độ thu đúng.
#capture(
  "original_Scope1",
  [Scope1 xuất từ mô hình gốc với hệ số trừ và chia được cung cấp, bước solver 10 µs. Kết quả này được giữ để đối chiếu độ trễ và mức căn chỉnh.],
)

Với bước solver 10 µs trong lần kiểm tra, mô hình gốc cho DC sau lọc khoảng $1,9417 dot 10^9$, gần hằng số trừ đã đặt. Tín hiệu cuối có DC khoảng -0,000365 V và biên độ thành phần 500 Hz khoảng 1,0182 V. Kết quả này tốt hơn một số ảnh điều chỉnh ban đầu, nhưng cảnh báo đạo hàm vẫn tồn tại. Việc nhân xấp xỉ bốn lần ở đầu ra bình phương so với bản sai phân là do cách mô phỏng đạo hàm của tín hiệu lấy mẫu, không phải một hệ số mới của lý thuyết FM.

#step(3, [Hiện thực phép đạo hàm cho tín hiệu lấy mẫu.])
Theo phép tính $Delta u/Delta t$ ghi ngay trên biểu tượng khối đạo hàm, bản kiểm tra dùng
$ d[n]=(y_("FM")[n]-y_("FM")[n-1])/T_s. $
Thứ tự các khâu còn lại giữ theo sơ đồ giáo trình: bình phương $u[n]=d^2[n]$, lấy mẫu và giữ mẫu, Rate Transition, lọc FIR, trừ DC, chia hệ số. Sai phân là phép gần đúng của đạo hàm; hệ số sau bình phương phải được xác định lại trên chính kết quả của mô hình rời rạc.

#step(4, [Căn chỉnh tại chế độ xác lập.])
Đo đầu ra FIR từ 0,1 đến 0,2 s, tương ứng 50 chu kỳ thông tin, để tránh quá độ lúc khởi động. Từ thành phần DC và biên độ 500 Hz đo được, chọn
$ m_("thu")[n]=(q[n]-C_("đo"))/G_("đo"). $
Với độ lệch 1 kHz, DC đo được là #dc1 và hệ số chuẩn hóa biên độ là #gain1. Với độ lệch 2 kHz, hai giá trị tương ứng là #dc2 và #gain2. Các hệ số này được lưu trong các khối `Constant` của từng mô hình kiểm tra.
#capture(
  "fixed1000_model",
  [Bản kiểm tra với phép sai phân rời rạc, FIR bậc 330 và các hằng số căn chỉnh đo tại chế độ xác lập.],
)
#capture(
  "fixed1000_Scope1",
  [Scope1 của bản kiểm tra độ lệch 1 kHz: tín hiệu thông tin và tín hiệu thu đã căn chỉnh, còn độ trễ của chuỗi thu.],
)

#step(5, [Đánh giá tần số, biên độ và méo còn lại.])
Tần số cơ bản đầu ra đo được là 500 Hz. Biên độ thành phần cơ bản sau chuẩn hóa bằng 1 V theo cách xác định hệ số chia; đây không phải bằng chứng tín hiệu thu trùng từng mẫu với tín hiệu gốc. Tỷ số thành phần 1.000 Hz so với 500 Hz của bản 1 kHz là #harm1; bản 2 kHz là #harm2. Sai phân, lọc và Rate Transition đều ảnh hưởng pha hoặc dạng sóng. Trong hai ô Scope, tín hiệu thu vì vậy có thể lệch pha so với tín hiệu gốc dù cùng chu kỳ.

== Câu 4. Hoàn thiện chương trình MATLAB giải điều chế

#step(1, [Dùng đúng tín hiệu điều chế của câu 4 phần phát.])
$ y_("FM",2)(t)=cos[10000 pi t+4(1-cos(1000 pi t))]. $
Các đại lượng thời gian, thông tin và sóng mang vẫn theo mục 2.4. Đạo hàm của tín hiệu này là
$ theta_2(t)=10000 pi t+4(1-cos(1000 pi t)), $
$ z_2(t)=-[10000 pi+4000 pi sin(1000 pi t)] sin theta_2(t). $

#step(2, [Bình phương, lọc và xác định các hệ số liên tục.])
$ C_(0,2)=54 dot 10^6 pi^2 approx 5,3296 dot 10^8, $
$ A_(1,2)=40 dot 10^6 pi^2 approx 3,9478 dot 10^8, $
$ A_(2,2)=4 dot 10^6 pi^2 approx 3,9478 dot 10^7. $
#block(breakable: false)[
  Tỷ số thành phần 1.000 Hz trước lọc so với thành phần thông tin là
  $ (A_(2,2))/(A_(1,2))=0,1. $
]
Ở độ nhạy 1.000 Hz/V, tỷ số này bằng 0,05. Độ nhạy lớn hơn làm thành phần méo bậc hai trước lọc tăng tương đối, nên cần kiểm tra phổ đầu ra sau khi tăng độ lệch tần số.

#step(3, [Xác định các ô phép toán còn thiếu trong đề.])
#figure(
  tab(
    (3cm, 1fr),
    [*Đại lượng của đề*],
    [*Giá trị hoặc phép toán cần dùng*],
    [Thời gian lấy mẫu],
    [$T_s=1/50000$ s; $f_s=50000$ Hz.],
    [Tín hiệu trong tích phân],
    [$sin(2 pi dot 500 tau)$; cận $0$ đến $t_i$.],
    [Tích phân TP],
    [$(1-cos(1000 pi t_i))/(1000 pi)$.],
    [Đầu ra điều chế],
    [$cos(10000 pi t_i+2 pi dot 2000 dot "TP"(t_i))$.],
    [Đạo hàm],
    [Đạo hàm theo thời gian; với mẫu rời rạc dùng sai phân chia $T_s$.],
    [Bình phương],
    [$u[n]=d^2[n]$.],
    [Tần số cắt],
    [750 Hz, ký hiệu riêng $f_("lọc")$ để phân biệt sóng mang 5 kHz.],
    [Butterworth trong đề],
    [Bậc 12; thông thấp; $W_n=0,03$.],
    [Đầu vào bộ lọc],
    [Tín hiệu sau bình phương, không phải tín hiệu FM chưa đạo hàm.],
    [Loại DC và căn chỉnh],
    [Trừ trung bình; chia biên độ dương cực đại theo hai dòng chuẩn hóa của đề.],
  ),
  kind: table,
  caption: [Giá trị và phép toán để hoàn thiện chương trình giải điều chế của câu 4.],
  supplement: [Bảng],
)

#step(4, [Chuyển thứ tự phép toán sang Simulink và đối chiếu kết quả.])
Chọn độ lệch 2 kHz trong khối FM, đưa đầu ra qua phép sai phân, `Math Function` chọn `square`, khâu lấy mẫu và FIR. Tín hiệu ra FIR được trừ DC rồi chia hệ số để quan sát trên Scope1. Bản kiểm tra này dùng FIR Hamming đã xác minh ở câu 1; cấu hình Butterworth bậc 12 trong bảng là lựa chọn của thuật toán gốc và không được gọi là bộ lọc đã dùng cho ảnh FIR.

#capture(
  "fixed2000_model",
  [Chuỗi giải điều chế kiểm tra ở độ lệch 2 kHz, giữ cấu trúc thu của bài thực hành.],
)
#capture(
  "fixed2000_Scope1",
  [Tín hiệu thu ở độ lệch 2 kHz sau lọc và căn chỉnh biên độ.],
)

Trong đoạn quan sát mà đề chọn, chỉ số 4.500 đến 5.000 tương ứng khoảng 89,98 đến 99,98 ms nếu mẫu đầu tiên ứng với $t=0$. Khoảng 10 ms chứa năm chu kỳ của thông tin 500 Hz. Cần chọn đoạn đã xác lập và xem riêng từng tín hiệu để tránh nhầm độ trễ của lọc với sai tần số.

=== Hoàn thiện mã theo khung chương trình của đề

#step(5, [Lấy đạo hàm số và bình phương từng mẫu.])
Dùng `gradient(yFM,ts)` để xấp xỉ đạo hàm theo thời gian và giữ nguyên 5.001 phần tử của tín hiệu [5]. Bên trong vector, phép tính dùng hai mẫu lân cận; hai đầu dùng sai phân một phía. Cách này khác phép sai phân lùi của mô hình Simulink ở mục 3.4, nên không dùng chung hệ số căn chỉnh. Toán tử `.^2` bình phương từng phần tử của vector đạo hàm, đúng phép toán ở phương trình (5) của giáo trình.

#step(6, [Điền các tham số bộ lọc và kiểm tra cách hiện thực.])
Đặt `fc = 750` ở phần lọc, khi đó biến `fc` được dùng lại làm tần số cắt, còn tín hiệu sóng mang đã được tính trước với 5.000 Hz. Các ô còn thiếu của hai dòng lọc là:

```matlab
[b,a] = butter(12,fc/(fs/2),'low');
mDem = filter(b,a,yFM_bp);
```

Đây là cách hoàn thiện đúng cấu trúc mà đề đưa ra. Tuy nhiên, bộ lọc IIR bậc cao có thể gặp sai số số học khi hiện thực bằng một cặp đa thức `b`, `a`; MathWorks cũng lưu ý vấn đề này trong tài liệu hàm `butter` [3]. Chương trình hoàn chỉnh bên dưới giữ hai dòng của đề để đối chiếu, rồi tính lại đầu ra bằng các khâu bậc hai nối tiếp (SOS) của *cùng bộ lọc Butterworth bậc 12, tần số cắt 750 Hz*. Cách biểu diễn này không thay đổi phương pháp giải điều chế hoặc các thông số thiết kế. Ảnh Simulink của các câu trước vẫn thuộc bộ lọc FIR, không được dùng làm ảnh kết quả chạy chương trình Butterworth này.

#step(7, [Loại DC, chuẩn hóa và vẽ đúng đoạn mà đề yêu cầu.])
Hai dòng `mDem - mean(mDem)` và `mDem./max(mDem)` được giữ theo giáo trình. Trung bình và giá trị cực đại được tính trên toàn bộ vector 0-0,1 s, kể cả quá độ ban đầu. Vì vậy tín hiệu ở đoạn quan sát cuối có thể còn lệch DC nhỏ hoặc có biên độ đỉnh khác 1 V. Việc đo hệ số trên đoạn xác lập trong bản Simulink ở mục 3.4 là một cách căn chỉnh riêng, không phải kết quả của hai dòng chuẩn hóa toàn vector này.

Đoạn mã tự tạo lại tín hiệu FM của câu 4 phần phát, dùng đúng chỉ số 4.500-5.000 và vẽ đủ bốn ô theo mẫu đề. Chương trình hoàn chỉnh là:

#matlab-listing("matlab/Lab03_Cau4_GiaiDieuChe.m")

#capture(
  "matlab_demod_result",
  [Kết quả chạy chương trình MATLAB của câu 4 phần giải điều chế: tín hiệu thông tin, sóng mang, tín hiệu FM và tín hiệu thu sau Butterworth bậc 12, từ 89,98 đến 99,98 ms.],
)

#block(breakable: false)[
  Kiểm tra trên MATLAB R2025b: môđun cực lớn nhất là 0,98779 ở dạng SOS và 1,00634 khi tính từ đa thức `a`. Đầu ra SOS hữu hạn, cực đại dương sau chuẩn hóa bằng 1. Từ 0,05 s trở đi, biên độ thành phần 500 Hz khoảng 0,9383 V và DC khoảng 0,02234 V; phép căn chỉnh toàn vector còn chịu ảnh hưởng của quá độ ban đầu.
]
