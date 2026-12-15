#import "../config.typ": practice-standalone, paper-head, answer-lines

#let title = [Huffman mở rộng với xác suất mới]
#let questions = [
  Nguồn nhị phân độc lập có $P(1)=0","25$. Chuỗi cần truyền là `0100010000`. Lấy MSB bên trái, nhãn bằng giá trị nhóm ở hệ 10 cộng 1.

  + *(3 điểm)* Lập bảng xác suất, ghi từng lần ghép và lập một bảng từ mã hợp lệ ở bậc 2.
  + *(3 điểm)* Làm tương tự ở bậc 3. Viết rõ thứ tự nhãn khi sử dụng bảng xác suất nhóm theo số bit 1.
  + *(2 điểm)* Mã hóa và giải mã chuỗi ở hai bậc. Ghi số bit đệm, thứ tự nhóm và luồng mã cụ thể.
  + *(2 điểm)* Tính entropy, độ dài trung bình trên khối, độ dài trung bình trên bit nguồn và hiệu suất. Nêu lệnh MATLAB để kiểm tra bản tin thu.
]

#let paper = [
  #paper-head("L08", title)
  #questions

  #answer-lines(8)
]

#show: practice-standalone
#paper
