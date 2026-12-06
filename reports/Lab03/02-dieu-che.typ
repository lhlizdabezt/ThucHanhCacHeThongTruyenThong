#import "config.typ": *
= Điều chế FM

== Câu 1. Phương trình tín hiệu đầu ra

#step(1, [Xác định tín hiệu thông tin và tần số góc sóng mang.])
$ m(t)=V_m sin(2 pi f_m t)=sin(1000 pi t), quad omega_c=2 pi f_c=10000 pi. $
Ở đây $t$ tính bằng giây, $m(t)$ tính bằng V và $omega_c$ tính bằng rad/s. Theo phương trình (1) của giáo trình, tần số góc tức thời là
$ omega(t)=omega_c+2 pi k_f m(t). $
Chia hai vế cho $2 pi$ cho ta
$ f_i(t)=f_c+k_f m(t)=5000+1000 sin(1000 pi t) quad "(Hz)". $ <fi>

#step(2, [Tính tích phân của tín hiệu thông tin theo đúng cận từ 0 đến t.])
$
  I(t)=integral_0^t m(tau) dif tau
  = (V_m)/(2 pi f_m)[1-cos(2 pi f_m t)]
  = (1-cos(1000 pi t))/(1000 pi).
$
Hằng số $1$ xuất hiện do cận dưới bằng 0. Bỏ hằng số này làm thay đổi pha ban đầu của tín hiệu, nên không được tự ý bỏ khi yêu cầu pha ban đầu là 0 rad.

#step(3, [Thay vào phương trình (3) của giáo trình.])
$ y_("FM")(t)=V_c cos[omega_c t+2 pi k_f I(t)]. $
#note([Kết quả với độ lệch tần số 1 kHz], [$
  y_("FM")(t)=cos[10000 pi t+2(1-cos(1000 pi t))] quad "(V)".
$])
Hệ số của phần pha biến thiên bằng $k_f V_m/f_m=2$. Đây là hệ số tính trực tiếp từ phương trình giáo trình; báo cáo không sử dụng khai triển hàm Bessel để suy ra biên độ phổ.

#capture(
  "mod1000_model",
  [Sơ đồ điều chế FM được xuất từ mô hình Simulink: tín hiệu gốc, đầu ra FM và hai điểm đo phổ.],
)

== Câu 2. Phổ đầu ra tại Spectrum Analyzer1

#step(1, [Nhận diện vị trí của tín hiệu thông tin trên miền tần số.])
Tín hiệu hình sin 500 Hz cho hai đỉnh đối xứng tại $+500$ và $-500$ Hz khi chọn phổ hai phía. Đó là phổ ở đầu vào bộ điều chế.
#shot(
  "075924",
  [Phổ hai phía của tín hiệu thông tin hình sin 500 Hz trong buổi thực hành.],
)

#step(2, [Đọc phổ FM và khoảng cách giữa các vạch.])
Phổ đầu ra có nhiều vạch quanh $+5$ kHz và cụm đối xứng quanh $-5$ kHz. Khoảng cách giữa các vạch liên tiếp bằng tần số tín hiệu thông tin:
$ Delta f_("vạch")=f_m=500 quad "Hz". $
Các vị trí quan sát được quanh cụm tần số dương gồm 3,5; 4; 4,5; 5; 5,5; 6 và 6,5 kHz. Đỉnh tại 5 kHz không nhất thiết cao nhất; năng lượng được phân bố sang các vạch bên khi pha thay đổi theo tín hiệu thông tin.
#shot(
  "075932",
  [Phổ FM tại Spectrum Analyzer1: các vạch cách nhau 500 Hz quanh hai cụm ±5 kHz.],
)

#step(3, [Nhận xét giới hạn của phép đo.])
Đầu ra là tín hiệu thực nên phổ hai phía đối xứng. Biên độ các đỉnh phụ thuộc độ lệch tần số và cách ước lượng phổ. Vệt giữa các đỉnh trên ảnh là kết quả quan sát hữu hạn của bộ phân tích; không thể coi mọi điểm của vệt này là một thành phần điều chế riêng. Tần số tức thời từ 4 đến 6 kHz cũng không phải là giới hạn cứng của phổ FM. Các vạch bên có thể nằm ngoài khoảng đó.

#shot("085040", [Phổ thông tin ở lần chạy sau: vị trí ±500 Hz giữ nguyên.])
#shot(
  "083904",
  [Ảnh phổ FM bổ sung trong mô hình thu, trước khâu đạo hàm và bình phương.],
)

== Câu 3. Dạng sóng tại Scope và sự thay đổi tần số

#step(1, [Tính tần số nhỏ nhất, lớn nhất và chu kỳ tương ứng.])
Vì $-1 <= sin(1000 pi t) <= 1$, từ @fi suy ra
$ f_("min")=4000 quad "Hz", quad f_("max")=6000 quad "Hz". $
$
  T_("max")=1/4000=250 quad "µs", quad T_("min")=1/6000 approx 166,67 quad "µs".
$
Khi tín hiệu thông tin dương, các dao động FM dày hơn; khi tín hiệu thông tin âm, các dao động thưa hơn. Biên độ vẫn nằm trong khoảng ±1 V.

#figure(
  tab(
    (2.5cm, 2.5cm, 3cm, 1fr),
    [*$t$ (ms)*],
    [*$m(t)$ (V)*],
    [*$f_i(t)$ (Hz)*],
    [*Ý nghĩa*],
    [0],
    [0],
    [5.000],
    [Tần số trung tâm.],
    [0,5],
    [1],
    [6.000],
    [Dao động dày nhất.],
    [1],
    [0],
    [5.000],
    [Đi qua mức trung tâm.],
    [1,5],
    [-1],
    [4.000],
    [Dao động thưa nhất.],
    [2],
    [0],
    [5.000],
    [Bắt đầu chu kỳ thông tin kế tiếp.],
  ),
  kind: table,
  caption: [Tần số tức thời tại các mốc trong một chu kỳ 2 ms.],
  supplement: [Bảng],
)

#shot(
  "080008",
  [Scope thực hành: tín hiệu thông tin và tín hiệu FM trên cùng trục thời gian.],
)
#capture(
  "mod1000_Scope",
  [Scope xuất trực tiếp từ mô hình điều chế, cửa sổ thời gian 10 ms.],
)

#step(2, [Đối chiếu biên độ với nhịp dao động.])
Biên độ đỉnh của FM không đi theo đường bao của sóng thông tin. Thông tin nằm trong sự thay đổi của tần số, nên cần phóng lớn trục thời gian để nhìn thấy số dao động trong từng đoạn. Với $f_s=50$ kHz, tần số tức thời lớn nhất 6 kHz thấp hơn $f_s/2=25$ kHz; trong mỗi chu kỳ cao tần có khoảng 8 đến 12,5 mẫu. Đường nối các mẫu trong Scope có thể làm đỉnh trông thấp hơn 1 V nếu thời điểm lấy mẫu không trùng đỉnh.

== Câu 4. Hoàn thiện chương trình MATLAB điều chế

Trong câu này, đề ấn định $k_f=2000$ Hz/V. Các đại lượng đầu vào còn lại giữ nguyên. Độ lệch tần số trở thành 2 kHz với biên độ thông tin 1 V.
#step(1, [Điền các giá trị thời gian, tín hiệu thông tin và sóng mang.])
$ T_s=20 dot 10^(-6) quad "s", quad 0 <= t <= 0,1 quad "s". $
$ V_m=1, quad f_m=500, quad V_c=1, quad f_c=5000, quad omega_c=10000 pi. $
$ m(t)=sin(1000 pi t), quad x_c(t)=cos(10000 pi t). $

#step(2, [Xác định tín hiệu trong khoảng tích phân và kết quả tích phân.])
Tại mỗi thời điểm $t_i$, khoảng tích phân là $0 <= tau <= t_i$ và tín hiệu được tích phân là $m(tau)=sin(1000 pi tau)$. Đại lượng tích phân trong đề tương ứng với
$
  "TP"(t_i)=integral_0^(t_i) sin(1000 pi tau) dif tau
  = (1-cos(1000 pi t_i))/(1000 pi).
$

#step(3, [Lập biểu thức đầu ra cho độ nhạy tần số mới.])
$ y_("FM",2)(t)=cos[10000 pi t+4(1-cos(1000 pi t))]. $
$
  f_(i,2)(t)=5000+2000 sin(1000 pi t), quad 3000 <= f_(i,2)(t) <= 7000.
$
Để biểu diễn bằng Simulink, đặt `Frequency deviation (Hz)` thành 2000 trong khối điều chế, nối tín hiệu thông tin và đầu ra vào Scope. Khối điều chế thực hiện quan hệ pha tích phân của giáo trình. Phần tích phân số của thuật toán là cách tính gần đúng cùng đại lượng, nên cần so sánh theo cùng cận tích phân và pha ban đầu.

#capture(
  "fixed2000_Scope",
  [Scope ở trường hợp độ lệch 2 kHz: vùng dao động dày và thưa rõ hơn trường hợp 1 kHz.],
)

#note(
  [Đối chiếu hai trường hợp],
  [Độ lệch 1 kHz dùng cho câu 1-3; độ lệch 2 kHz dùng cho câu 4. Tín hiệu thông tin luôn có chu kỳ 2 ms. Hai trường hợp không được dùng chung phương trình đầu ra chỉ vì có cùng sóng mang 5 kHz.],
)

=== Hoàn thiện từng phép toán trong chương trình

#step(4, [Tính tích phân số và xử lý mẫu đầu tiên.])
Trong đoạn mã dưới đây, `TP` biểu diễn tích phân của tín hiệu thông tin, chưa nhân với $2 pi k_f$. Hàm `trapz(to,mtt)` tính gần đúng tích phân đó bằng quy tắc hình thang [4]. Vì vậy đối số của hàm cos phải là `omegac*t(i)+2*pi*kf*TP`. Nếu đưa $2 pi k_f$ vào `TP` thì phải bỏ hệ số này bên ngoài để tránh nhân hai lần.

Tại $t=0$, tích phân trên khoảng có độ dài bằng 0 bằng 0. Nhánh `i == 1` đặt `TP = 0` và bảo đảm $y_("FM")(0)=V_c=1$ V. Các thời điểm còn lại giữ vòng lặp và các biến `to`, `mtt`, `TP` như trong đề.

#step(5, [Vẽ đủ ba tín hiệu theo khoảng thời gian của giáo trình.])
Ba ô đồ thị lần lượt biểu diễn tín hiệu thông tin, sóng mang chưa điều chế và tín hiệu FM. Giới hạn thời gian 0-0,01 s chứa năm chu kỳ thông tin; giới hạn biên độ ±1,2 V cho phép quan sát rõ tín hiệu biên độ 1 V. Đoạn mã hoàn chỉnh là:

Kiểm tra trên MATLAB R2025b cho 5.001 mẫu và sai lệch lớn nhất khoảng $0,002605$ V so với biểu thức giải tích.

#matlab-listing("matlab/Lab03_Cau4_DieuChe.m")

#capture(
  "matlab_mod_result",
  [Kết quả chạy chương trình MATLAB của câu 4 phần điều chế: tín hiệu thông tin 500 Hz, sóng mang 5 kHz và tín hiệu FM với độ lệch 2 kHz, quan sát trong khoảng 0-10 ms.],
)
