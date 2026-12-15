#import "../config.typ": practice-standalone, paper-head, answer-lines

#let title = [PCM hằng số có dấu và không dấu]
#let questions = [
  Dựng hệ PCM cho nguồn hằng, lấy mẫu 10 kHz, lượng tử đều trong miền $[-2;2]$ V với 64 mức. Dùng thứ tự MSB trước. Lần lượt thử đầu vào −0,83 V và 1,21 V ở hai chế độ không dấu và có dấu.

  + *(5 điểm)* Dựng một mô hình gồm phát PCM và khôi phục mức điện áp. Ghi thông số xung, chuyển nhịp, lượng tử, hai bộ chuyển đổi bit và khối gom từ mã. Nêu các tín hiệu cần đưa lên Scope.
  + *(2 điểm)* Tính số bit, bước lượng tử, chu kỳ lấy mẫu, tốc độ bit và thời gian một bit trên đường truyền.
  + *(2 điểm)* Lập bảng bốn phép thử. Với mỗi phép thử, tìm giá trị chuẩn hóa theo giáo trình, khoảng lượng tử chứa điện áp, mã nguyên và từ mã thật ở bộ phát.
  + *(1 điểm)* Tính điện áp do `Uniform Decoder` trả về trong mỗi trường hợp. Giải thích cách đọc từ mã có dấu của mẫu âm.
]

#let paper = [
  #paper-head("L15", title)
  #questions

  #answer-lines(13)
]

#show: practice-standalone
#paper
