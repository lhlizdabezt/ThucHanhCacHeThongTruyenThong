#import "config.typ": *
= Mục tiêu, thông số và cơ sở tính toán

== Phạm vi thực hành
Bài thực hành khảo sát chuỗi lấy mẫu, lượng tử hóa, mã hóa và khôi phục tín hiệu PCM; sau đó ghép hai và ba luồng PCM bằng phương pháp TDM. Nội dung và thứ tự câu hỏi bám theo giáo trình _Bài 4: Điều biến mã xung - Ghép kênh phân chia theo thời gian (PCM–TDM)_, bản cập nhật [1].

Thông báo điều chỉnh của giảng viên được áp dụng cho toàn bộ phần TDM: cả ba luồng có biên độ 1 V; tần số lần lượt là 3.000 Hz, 2.000 Hz và 1.000 Hz. Tần số lấy mẫu mỗi luồng vẫn là 8.000 Hz và mỗi mẫu được mã hóa bằng 5 bit không dấu. Các kết quả chính của câu hỏi dùng cấu hình này. Phần khảo sát bổ sung 8 bit được trình bày riêng theo nội dung thực hành đã được giảng viên cho phép.

#figure(
  tab(
    (1.45cm, 1fr, 1fr, 2.4cm),
    [*Phần*],
    [*Nguồn tín hiệu*],
    [*Lấy mẫu*],
    [*Mã hóa*],
    [1, câu 1–4],
    [Hằng số −0,4 V và 0,3 V],
    [8.000 Hz],
    [8 bit; 256 mức],
    [1, câu 5–6],
    [Sin 1 V, 3.000 Hz],
    [64.000 Hz],
    [5 bit; 32 mức],
    [2, câu 1–3],
    [Hai luồng 3.000 và 2.000 Hz],
    [8.000 Hz/luồng],
    [5 bit không dấu],
    [2, câu 4],
    [Thêm luồng 1.000 Hz],
    [8.000 Hz/luồng],
    [5 bit không dấu],
  ),
  kind: table,
  caption: [Thông số thực hiện theo từng nhóm câu hỏi.],
  supplement: [Bảng],
)

Giáo trình không yêu cầu lập trình tệp lệnh MATLAB ở bài này. Báo cáo trình bày mô hình khối, thông số trên giao diện, ảnh Scope và kết quả đo của MATLAB Simulink. Các khung có nhãn `MATLAB Simulink` là bảng thiết lập thao tác, không phải chương trình tính thay cho mô hình.

== Công thức của giáo trình
#step(1, [Xác định tốc độ lấy mẫu.])
Với $T_s$ là khoảng thời gian giữa hai mẫu liên tiếp, giáo trình định nghĩa:
$ f_s = 1/T_s, quad T_s=1/f_s. $ <eq-sampling>

Đối với tín hiệu giới hạn băng có tần số lớn nhất $f_("max")$, điều kiện lấy mẫu nêu trong giáo trình là $f_s >= 2 f_("max")$. Trong các cấu hình thực hiện ở đây, dùng $f_s > 2 f_("max")$ để tránh trường hợp đúng tại biên Nyquist.

#step(2, [Tính số bit và độ rộng khoảng lượng tử.])
Giới hạn biên độ là $V_p^-=-1 thin "V"$ và $V_p^+=1 thin "V"$. Với $L$ mức lượng tử:
$ n=log_2(L), quad L=2^n, quad Delta=(V_p^+-V_p^-)/L. $ <eq-quant>

Do đó, 256 mức ứng với 8 bit và $Delta=2/256="0,0078125" thin "V"$; 32 mức ứng với 5 bit và $Delta=2/32="0,0625" thin "V"$.

#step(3, [Chuẩn hóa giá trị đầu vào theo công thức không dấu.])
Công thức tại trang 2 của giáo trình là:
$ D_("out")=(V_("in")-V_p^-)/(V_p^+-V_p^-) (2^n-1). $ <eq-lecture-u>

Biểu thức này cho giá trị chuẩn hóa trước khi biểu diễn bằng một số nguyên. Khi đối chiếu Scope, cần kiểm tra thêm khoảng lượng tử chứa mẫu, kiểu số và thứ tự bit. Không thể để giá trị như 76,5 xuất hiện như một từ mã nguyên 8 bit.

#step(4, [Phân biệt biểu diễn có dấu.])
Giáo trình tách hai nửa miền điện áp và dùng các biểu thức:
$
  D_("out")^-=(V_("in")-V_p^-)/(-V_p^-) (2^(n-1)-1), quad V_("in")<0,
$ <eq-lecture-sneg>
$ D_("out")^+=V_("in")/V_p^+ (2^(n-1)-1), quad V_("in")>=0. $ <eq-lecture-spos>

Ở chế độ `Signed integer`, kết quả quan sát tại `Uniform Encoder` là số nguyên có dấu. Vì vậy, chỉ số chuẩn hóa trên nửa miền âm trong @eq-lecture-sneg cần được phân biệt với chính giá trị số nguyên âm ở cổng ra. Phần câu 4 đối chiếu riêng giá trị điện áp, mã nguyên và từ bit để tránh nhầm quy ước dấu.

#step(5, [Tính tốc độ bit.])
Theo giáo trình, tốc độ bit bằng tốc độ lấy mẫu nhân số bit trong một mẫu:
$ R_b=f_s n, quad T_b=1/R_b=T_s/n. $ <eq-bitrate>

Với $M$ luồng cùng $f_s$ và cùng $n$, một khung TDM chứa một từ mã của mỗi luồng. Trong mô hình không thêm bit đồng bộ hoặc bit bảo vệ:
$ N_("bit/khung")=M n, quad R_("TDM")=M f_s n. $ <eq-tdm>

Đây là phép cộng tốc độ của các luồng dựa trên @eq-bitrate. Tốc độ bit trên đường truyền khác với tần số của tín hiệu sin nguồn và khác với tốc độ lấy mẫu của từng luồng.
