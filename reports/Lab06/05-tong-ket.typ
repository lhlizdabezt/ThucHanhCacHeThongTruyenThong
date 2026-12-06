#import "config.typ": *

= Tổng hợp kết quả và kết luận

== Kết quả theo từng câu hỏi

#tbl(
  tab(
    (2.7cm, 1fr),
    [*Câu hỏi*],
    [*Kết quả chính*],
    [Phần 1, Câu 1],
    [Từ mã ký hiệu 4 là `011`, dài 3 bit; trùng ví dụ trong bài giảng và kết quả MATLAB.],
    [Phần 1, Câu 2],
    [Chuỗi mã `001100000100` dài 12 bit; giải mã đúng chuỗi `[3 3 1 3 3 3 3 3 2 3]`.],
    [Phần 2, Câu 1],
    [Giải thích toàn bộ chuỗi lệnh tạo nguồn, ghép khối, chuyển đổi trọng số, mã hóa, giải mã và ghép lại bit.],
    [Phần 2, Câu 2],
    [Nguồn `0100010000`; mã bậc 2 `100010000`; $macron(L)_2=1.56$ bit/khối; $eta_2 approx 92.554884%$.],
    [Phần 2, Câu 3],
    [Mã bậc 3 `10111000`; khôi phục đúng sau bỏ 2 bit đệm; $macron(L)_3=2.184$ bit/khối; $eta_3 approx 99.165947%$.],
  ),
  [Tổng hợp lời giải của năm câu hỏi trong Lab 06],
)

== Kiểm tra tính đúng của chương trình và số liệu

Các bảng mã được kiểm tra điều kiện tiền tố: không có từ mã nào là phần đầu của một từ mã khác. Chiều dài trung bình do `huffmandict` trả về được đối chiếu với tổng $sum_i p_i ell_i$ tính từ bảng mã. Tổng xác suất của mỗi nguồn bằng 1; các chuỗi sau giải mã trùng dữ liệu đầu vào.

Ngoài bản tin được trình bày, phép kiểm tra đã duyệt đủ $2^10=1024$ chuỗi nhị phân dài 10 bit ở mỗi bậc, tổng cộng 2048 trường hợp mã hóa–giải mã. Bậc 3 luôn thêm hai bit 0, sau đó chỉ giữ lại 10 bit gốc. Tất cả trường hợp khôi phục đúng. Phép kiểm tra này xác nhận thao tác ghép khối và bỏ đệm trong điều kiện không lỗi kênh, không thay thế việc đánh giá hiệu suất theo xác suất nguồn.

Hai chương trình nguồn bậc 2 và bậc 3 sử dụng cùng bộ sinh, cùng $p=0.2$ và cùng 10 bit nguồn. Các hình xác suất, cây mã, phân chia từ mã và đối chiếu chuỗi được xuất từ kết quả MATLAB của các phép tính đó. Những giá trị làm tròn trong bảng tổng hợp được tính từ số liệu đầy đủ, không làm tròn ở từng bước trung gian.

#pagebreak()
== Kết luận

Thuật toán Huffman tạo từ mã ngắn cho các ký hiệu có xác suất lớn và từ mã dài cho các ký hiệu ít xuất hiện. Cây mã và kết quả `huffmandict` ở Câu 1 thống nhất với ví dụ của bài giảng; quá trình `huffmanenco` và `huffmandeco` khôi phục chính xác dữ liệu khi dùng cùng bảng mã.

Với nguồn nhị phân độc lập có $P(1)=0.2$, mở rộng bậc 2 đạt 0.78 bit mã/bit nguồn và hiệu suất 92.554884%. Mở rộng bậc 3 đạt 0.728 bit mã/bit nguồn và hiệu suất 99.165947% trên các khối đầy đủ. Bảng mã tăng từ 4 lên 8 ký hiệu, đồng thời cần ghép và khôi phục ba bit cho mỗi khối.

Ở bản tin cụ thể của thí nghiệm, chuỗi mã bậc 2 dài 9 bit và bậc 3 dài 8 bit. Tuy nhiên, khi giữ chiều dài gốc 10 bit, hai bit đệm làm thay đổi phân bố của khối cuối bậc 3; số bit mã kỳ vọng của bản tin là 7.952 bit, so với 7.8 bit ở bậc 2. Vì vậy, đánh giá hiệu quả cần nêu rõ đang xét bộ mã trên khối đầy đủ hay đang xét bản tin hữu hạn có đệm.

#pagebreak()
#heading(numbering: none, outlined: true)[Tài liệu tham khảo]

#set par(first-line-indent: 0pt, spacing: 0.65em)

[1] Bộ môn Viễn thông và Mạng, Khoa Điện tử - Viễn thông, “Bài 6: Mã hóa nguồn Huffman,” tài liệu học phần Thực hành các hệ thống truyền thông, 2026, tr. 1–3.

[2] MathWorks, “#link("https://www.mathworks.com/help/comm/ref/huffmandict.html")[huffmandict],” tài liệu Communications Toolbox. Truy cập ngày 18 tháng 11 năm 2026. Chức năng và cách gọi hàm được đối chiếu thêm với bản MATLAB R2025b đang sử dụng.

[3] MathWorks, “#link("https://www.mathworks.com/help/comm/ref/huffmanenco.html")[huffmanenco],” tài liệu Communications Toolbox. Truy cập ngày 18 tháng 11 năm 2026.

[4] MathWorks, “#link("https://www.mathworks.com/help/comm/ref/huffmandeco.html")[huffmandeco],” tài liệu Communications Toolbox. Truy cập ngày 18 tháng 11 năm 2026.

[5] Khoa Điện tử - Viễn thông, Trường Đại học Khoa học Tự nhiên, “Hướng dẫn về khóa luận tốt nghiệp và đồ án tốt nghiệp,” mẫu báo cáo cập nhật tháng 8 năm 2023, mục I: Cách thức trình bày.
