#import "config.typ": *

= Kết luận <ket-luan>

Ở mô hình mã khối $(6,3)$, khối tin $111$ cho từ mã $000111$ ở cả hai tốc độ nguồn $1$ và $2 thin "bit/s"$. Khi tăng gấp đôi tốc độ nguồn, thời gian mỗi bit mã giảm từ $0","5$ xuống $0","25 thin "s"$. Qua kênh nhị phân đối xứng có xác suất lật bit $0","01$, mẫu lỗi đơn được sửa đúng, còn mẫu hai lỗi được khảo sát làm bộ giải mã chọn nhầm từ mã. Phép tính đặc trưng giải thích trực tiếp cả hai kết quả.

Với mã chập $(7_"oct",5_"oct")$, lần theo bốn trạng thái cho dãy cặp $11,01,01,11,11$ ứng với $11001$, đúng với tín hiệu mô phỏng. Khi khảo sát BPSK qua AWGN, nhánh có Viterbi ghi nhận 5 lỗi trên $49 thin 991$ bit ở $4 thin "dB"$, còn nhánh không mã ghi nhận 673 lỗi trên $50 thin 001$ bit. Mức giảm BER quan sát được đi kèm hai bit mã cho mỗi bit tin và trễ của bộ giải mã Viterbi.

#heading(level: 1, numbering: none)[Tài liệu tham khảo] <tai-lieu>

#block[
  #set par(first-line-indent: 0pt)
  \[1\] Bộ môn Viễn thông và Mạng, “Bài 7: Mã hóa sửa sai,” _Giáo trình thực hành Các hệ thống truyền thông_, Khoa Điện tử – Viễn thông, Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM, 2026, tr. 1–7.
] <tai-lieu-lab07>

#block[
  #set par(first-line-indent: 0pt)
  \[2\] Bộ môn Viễn thông và Mạng, “Bài 5: Điều biến số,” _Giáo trình thực hành Các hệ thống truyền thông_, Khoa Điện tử – Viễn thông, Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM, 2026, tr. 7–11.
] <tai-lieu-lab05>
