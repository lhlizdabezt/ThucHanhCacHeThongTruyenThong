#import "../config.typ": practice-standalone, paper-head, answer-lines, answer-grid

#let title = [FM với nguồn 2 V và thu đường bao]
#let questions = [
  Cho $m(t)=2sin(2 pi times 625t)$ V, $f_c=8$ kHz, $V_c=1$ V, độ nhạy $k_f=750$ Hz/V và $f_s=80$ kHz. Quan sát đến 0,08 s. Trước khối FM dải qua, chuẩn hóa tín hiệu tin về biên độ 1.

  + *(5 điểm)* Dựng khâu phát và thu FM bằng đạo hàm, bình phương, giữ mẫu và lọc theo Bài 3. Ghi các tham số phát, xung giữ mẫu, cấu hình FIR thu và ba điểm kiểm tra nguồn, FM và tín hiệu giải điều chế.
  + *(2 điểm)* Tính độ lệch cực đại, khai triển pha và viết biểu thức FM đã thế số. Tìm $f_i$ nhỏ nhất, lớn nhất và vẽ $f_i(t)$ trong một chu kỳ thông tin.
  + *(2 điểm)* Từ bình phương đạo hàm, chỉ ra các thành phần thấp cần giữ hoặc loại. Chọn tần số cắt 900 Hz, ghi giá trị chuẩn hóa của bộ lọc Butterworth bậc 12 trong khung mã của giáo trình.
  + *(1 điểm)* Với nguồn đã chuẩn hóa, sinh viên nhập 750 vào trường độ lệch tần số. Tính hai cực trị $f_i$ của lần chạy sai và chỉ ra tham số cần chỉnh.
]

#let paper = [
  #paper-head("L14", title)
  #questions

  #answer-lines(11)
  #v(5pt)
  #answer-grid()
]

#show: practice-standalone
#paper
