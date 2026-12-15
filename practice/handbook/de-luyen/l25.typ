#import "../config.typ": practice-standalone, paper-head, answer-lines

#let title = [Mã khối qua BSC và đặc trưng bằng 0]
#let questions = [
  Dùng mã $(6,3)$ của Bài 7 có $G=[P | I_3]$ với ba hàng của $P$ là `110`, `011`, `101`. Tốc độ nguồn 750 bit/s. Kênh BSC có xác suất lật một bit mã là $0","03$. Xét từ tin `010` và ba giả thiết mẫu lỗi riêng rẽ `000100`, `100001`, `101001`.

  + *(5,5 điểm)* Dựng mô hình phát, BSC và thu. Ghi cỡ khung, tốc độ bit sau nối tiếp, cấu hình cổng lỗi, các vệt cần xem và cách bù trễ để đo BER.
  + *(2 điểm)* Tính $U$ và viết $H$. Với mẫu lỗi thứ nhất, tìm từ thu, đặc trưng, vị trí lật lại và từ tin sau giải mã.
  + *(1,5 điểm)* Tính tương tự cho mẫu lỗi thứ hai. Cho biết bộ giải mã lỗi đơn sẽ xử lý thế nào và bit tin nào còn sai.
  + *(1 điểm)* Giải thích tại sao mẫu lỗi thứ ba có đặc trưng bằng 0. Cho biết từ tin mà bộ thu sẽ xuất.
]

#let paper = [
  #paper-head("L25", title)
  #questions

  #answer-lines(12)
]

#show: practice-standalone
#paper
