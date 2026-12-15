#import "../config.typ": practice-standalone, paper-head, answer-lines, answer-grid

#let title = [Mã khối tuyến tính qua BSC]
#let questions = [
  Dùng $G=[P | I_3]$ ở Bài 7. Các hàng của $P$ lần lượt là `110`, `011`, `101`. Nguồn 1000 bit/s, BSC có xác suất lỗi $0","01$ và khối tin cần kiểm tra là `101`.

  + *(5 điểm)* Lắp mô hình, ghi các cỡ khung và các ngõ Scope. Tính thời gian khung và tốc độ bit mã. Nêu cách đo trễ trước khi tính BER.
  + *(2 điểm)* Tính $U$ và $H$. Với lỗi ở bit mã thứ 5, tính $r$, đặc trưng, phép sửa và chuỗi tin thu.
  + *(2 điểm)* Với lỗi đồng thời ở bit 1 và 2, nhận xét đầu ra của giải mã lỗi đơn, cho kết quả cụ thể.
  + *(1 điểm)* Vẽ hoặc lập bảng năm vệt từ nguồn đến thu của trường hợp lỗi đơn trên cửa sổ ba khung liên tiếp.
]

#let paper = [
  #paper-head("L09", title)
  #questions

  #answer-lines(4)
  #v(5pt)
  #answer-grid()
]

#show: practice-standalone
#paper
