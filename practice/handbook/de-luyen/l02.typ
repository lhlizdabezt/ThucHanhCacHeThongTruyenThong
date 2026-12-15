#import "../config.typ": practice-standalone, paper-head, answer-lines

#let title = [Điều chế FM và giải điều chế]
#let questions = [
  Cho $m(t)=sin(2 pi times 400t)$ V, sóng mang $f_c=4$ kHz, $V_c=1$ V và $k_f=800$ Hz/V. Lấy mẫu $f_s=40$ kHz trong $0","1$ s.

  + *(4 điểm)* Dựng mô hình điều chế FM. Nối Scope để quan sát tin, sóng mang và tín hiệu FM. Ghi đơn vị cùng các tham số thiết lập.
  + *(2 điểm)* Tính tích phân thông tin đến $t$, viết $y_"FM"(t)$ với toàn bộ số đã thay. Tính độ lệch, giới hạn tần số tức thời và khoảng cách giữa các vạch phổ.
  + *(3 điểm)* Viết các dòng điều chế và giải điều chế bằng MATLAB theo Bài 3. Dùng Butterworth bậc 12, tần số cắt 600 Hz ở thu. Ghi các giá trị phải đổi khi dùng khung chữ của giáo trình.
  + *(1 điểm)* Vẽ hoặc mô tả đối chiếu ba vệt phía phát và một vệt sau bước bỏ DC và chỉnh mức.
]

#let paper = [
  #paper-head("L02", title)
  #questions

  #answer-lines(8)
]

#show: practice-standalone
#paper
