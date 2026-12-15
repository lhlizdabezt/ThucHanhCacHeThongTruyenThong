#import "../config.typ": practice-standalone, paper-head, answer-lines

#let title = [Huffman bậc 2 với chuỗi phát cho trước]
#let questions = [
  Nguồn nhị phân độc lập có $P(1)=0","30$. Dùng dữ liệu `001101100100`. Ghép hai bit liên tiếp, bit đầu có trọng số cao hơn. Nhãn mỗi khối bằng giá trị của hai bit trong hệ 10 cộng 1.

  + *(5,5 điểm)* Dùng MATLAB và các hàm học ở Bài 6 để tạo bảng mã, mã hóa dãy đã cho và khôi phục ở thu. Ghi nhóm bit, dãy nhãn, chuỗi mã hóa và kết quả kiểm tra khôi phục.
  + *(1,5 điểm)* Tính bốn xác suất, trình bày đủ các lượt ghép nút và một bảng từ mã có thể giải mã duy nhất.
  + *(2 điểm)* Tính entropy của khối, chiều dài từ mã trung bình và hiệu suất. Ghi đúng đơn vị và số bit mã trung bình trên một bit nguồn.
  + *(1 điểm)* So chiều dài luồng mã với 12 bit gốc. Giải thích vì sao nhận xét trên dãy này có thể khác nhận xét từ độ dài trung bình.
]

#let paper = [
  #paper-head("L23", title)
  #questions

  #answer-lines(12)
]

#show: practice-standalone
#paper
