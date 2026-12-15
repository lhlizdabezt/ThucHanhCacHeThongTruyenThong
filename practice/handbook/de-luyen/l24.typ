#import "../config.typ": practice-standalone, paper-head, answer-lines

#let title = [Huffman bậc 3 và khôi phục khi có đệm]
#let questions = [
  Nguồn nhị phân độc lập có $P(1)=0","40$. Mã hóa chuỗi `10100110110` theo bậc 3 của Bài 6, ưu tiên bit trái làm MSB. Nếu thiếu bit ở khối cuối, thêm bit 0 bên phải. Cho phía thu biết độ dài ban đầu.

  + *(5 điểm)* Viết và chạy chương trình MATLAB. Hiển thị ma trận nhóm, nhãn theo cơ số 10 cộng 1, bảng mã, dãy mã hóa, dãy khôi phục có đệm và dãy tin cuối cùng.
  + *(2 điểm)* Lập bảng xác suất tám ký hiệu, ghi các cặp trọng số được ghép theo thứ tự. Xác định cách tra từ gốc đến lá và cách giải mã luồng bit.
  + *(2 điểm)* Tính entropy của khối, độ dài trung bình, hiệu suất và số bit mã trung bình trên một bit nguồn.
  + *(1 điểm)* Cho biết số bit đệm và cách phát hiện lỗi lập trình giữ thừa chúng. Cho biết chiều dài luồng mã của đúng bản tin này.
]

#let paper = [
  #paper-head("L24", title)
  #questions

  #answer-lines(12)
]

#show: practice-standalone
#paper
