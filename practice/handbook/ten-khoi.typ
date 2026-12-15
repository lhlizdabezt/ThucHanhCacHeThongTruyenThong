#import "config.typ": pale, tbl

#let thong-tin-khoi = (
  "Sine Wave": ([Nguồn sóng sin], [Khối trong Simulink › Sources. Nhập biên độ, pha, tần số góc và thời gian mẫu.]),
  "Constant": ([Nguồn giá trị hằng], [Điền `Constant value`. Cổng ra đưa giá trị hằng vào khối cộng, trừ hoặc nhánh thử.]),
  "Pulse Generator": ([Nguồn xung điều khiển], [Đọc kiểu Time based hay Sample based trước khi nhập chu kỳ, độ rộng và trễ.]),
  "Bernoulli Binary Generator": ([Nguồn bit ngẫu nhiên], [Nhập xác suất xuất bit 0, thời gian mẫu và số bit mỗi khung.]),
  "Repeating Sequence": ([Nguồn chuỗi lặp theo mốc thời gian], [Nhập hai dãy Time values và Output values. Quan sát bit sau khối đổi nhịp.]),
  "Repeating Sequence Stair": ([Nguồn chuỗi lặp bậc thang], [Nhập dãy mức cố định và thời gian giữ mỗi mức.]),
  "Add": ([Bộ cộng], [Đặt `List of signs = ++` cho hai ngõ cộng. Cổng 1 ở trên khi khối hướng sang phải.]),
  "Sum": ([Bộ cộng đại số], [Đặt chuỗi dấu đúng thứ tự cổng. Ví dụ `+-` cho hiệu cổng 1 trừ cổng 2.]),
  "Subtract": ([Bộ trừ], [Cổng 1 là dấu cộng, cổng 2 là dấu trừ. Dùng để trừ mức DC hoặc lấy hiệu hai nhánh.]),
  "Product": ([Bộ nhân], [Dùng hai cổng với dấu `**`. Có thể thêm một bản ở phát và một bản ở thu.]),
  "Gain": ([Bộ nhân hệ số], [Nhập một hệ số trong ô `Gain`, chẳng hạn 2 để khôi phục biên độ.]),
  "Divide": ([Bộ chia], [Đưa tín hiệu vào cổng tử và hằng chuẩn hóa vào cổng mẫu.]),
  "Derivative": ([Bộ lấy đạo hàm], [Đặt ngay sau dây FM trong cấu hình đạo hàm của bài giảng.]),
  "Discrete Transfer Fcn": ([Hàm truyền rời rạc], [Nhập tử số, mẫu số, trạng thái đầu và thời gian mẫu khi dựng sai phân.]),
  "Math Function": ([Khối hàm toán học], [Chọn `square` để bình phương hoặc `magnitude^2` khi đo công suất.]),
  "Mean": ([Bộ lấy trung bình], [Dùng bản hỗ trợ `Running mean` cho phép đo tích lũy công suất.]),
  "Delay": ([Bộ trễ theo mẫu], [Nhập số mẫu trễ trên đúng dây đang được so sánh.]),
  "Digital Filter Design": ([Bộ lọc số], [Biểu tượng có thể mang chữ Filter Designer. Tìm theo tên khối ở cột giữa.]),
  "Analog Filter Design": ([Bộ lọc tương tự], [Dùng để khôi phục PCM hoặc TDM. Trường tần số biên của bài dùng rad/s.]),
  "Raised Cosine Transmit Filter": ([Bộ lọc cosin nâng phía phát], [Đặt roll-off, chiều dài bộ lọc và số mẫu mỗi ký hiệu ở ngõ ra.]),
  "Raised Cosine Receive Filter": ([Bộ lọc cosin nâng phía thu], [Đặt roll-off khớp phía phát, kiểm tra hệ số giảm mẫu và trễ.]),
  "Sample and Hold": ([Bộ lấy mẫu và giữ], [Cổng dữ liệu nhận tín hiệu. Cổng kích nhận xung, thường chọn sườn lên.]),
  "Zero-Order Hold": ([Bộ giữ mẫu bậc không], [Giữ từng giá trị đến mốc lấy mẫu kế tiếp theo `Sample time`.]),
  "Rate Transition": ([Bộ chuyển nhịp mẫu], [Nhập `Output port sample time` theo nhịp của dây đi ra.]),
  "Buffer": ([Bộ gom mẫu thành khung], [Nhập cỡ khung và độ chồng lấp. Dùng ở đầu nhận nhóm bit.]),
  "Unbuffer": ([Bộ trải khung thành chuỗi mẫu], [Nối vector vào và quan sát từng mẫu hoặc từng bit ở dây ra.]),
  "Switch": ([Bộ chọn một trong hai ngõ dữ liệu], [Cổng 1 và 3 là dữ liệu. Cổng 2 ở giữa nhận xung chọn.]),
  "Vector Concatenate": ([Bộ ghép véc-tơ], [Số cổng vào bằng số luồng. Thứ tự cổng từ trên xuống quyết định thứ tự khung.]),
  "Multiport Selector": ([Bộ tách véc-tơ nhiều ngõ], [Chọn `Rows`, nhập vùng chỉ số của từng luồng theo đúng cổng ra.]),
  "Uniform Encoder": ([Bộ lượng tử và mã hóa đều], [Nhập Peak, số bit và kiểu mã có dấu hoặc không dấu.]),
  "Uniform Decoder": ([Bộ giải lượng tử đều], [Nhập cùng Peak và số bit với bên phát. Đưa số nguyên có đúng dấu vào cổng dữ liệu.]),
  "Integer to Bit Converter": ([Bộ đổi số nguyên thành véc-tơ bit], [Đặt số bit, thứ tự MSB/LSB và cách diễn giải dấu ở đầu phát.]),
  "Bit to Integer Converter": ([Bộ đổi véc-tơ bit thành số nguyên], [Đặt số bit, thứ tự và dấu khớp bên phát. Chọn kiểu nguyên cho Uniform Decoder.]),
  "FM Modulator Passband": ([Bộ điều biến FM dải qua], [Nhập tần số mang và độ lệch theo Hz, pha ban đầu theo rad.]),
  "BPSK Modulator Baseband": ([Bộ điều biến BPSK dải gốc], [Nhập pha tham chiếu theo đề. Pha ảnh hưởng ánh xạ bit sang dấu.]),
  "BPSK Demodulator Baseband": ([Bộ giải điều biến BPSK dải gốc], [Dùng cùng pha tham chiếu ở đầu phát. Chọn Hard decision khi cần bit 0/1.]),
  "QPSK Modulator Baseband": ([Bộ điều biến QPSK dải gốc], [Chọn kiểu vào bit, thứ tự Gray và pha, rồi đưa ngõ phức sang khâu tách I/Q.]),
  "QPSK Demodulator Baseband": ([Bộ giải điều biến QPSK dải gốc], [Dùng cùng thứ tự chòm sao và pha với khối phát. Chọn ngõ ra bit.]),
  "Complex to Real-Imag": ([Bộ tách phần thực và ảo], [Chọn Real hoặc hai ngõ. Khi tách hai ngõ, I ở trên và Q ở dưới.]),
  "Real-Imag to Complex": ([Bộ ghép phần thực và ảo], [Nối tổng I vào cổng thực, tổng Q vào cổng ảo. Với BPSK, phần ảo bằng 0.]),
  "Integrate and Dump": ([Bộ cộng tích lũy theo cửa sổ], [Nhập số mẫu trong một bit hoặc một ký hiệu và độ lệch mẫu.]),
  "Relay": ([Bộ quyết định hai ngưỡng], [Điền ngưỡng bật, ngưỡng tắt và hai mức ra 1/0 theo mô hình.]),
  "AWGN Channel": ([Kênh nhiễu trắng Gauss cộng], [Chọn Variance, Eb/No hoặc Es/No. Nhập công suất tại đúng điểm đưa vào kênh.]),
  "Binary Symmetric Channel": ([Kênh nhị phân đối xứng], [Đặt xác suất lật bit. Bật Output error vector khi đề yêu cầu quan sát mẫu lỗi.]),
  "Binary Linear Encoder": ([Bộ mã hóa khối tuyến tính], [Nhập ma trận sinh G. Đưa khung tin đủ chiều dài vào cổng dữ liệu.]),
  "Binary Linear Decoder": ([Bộ giải mã khối tuyến tính], [Nhập cùng G. Đặt bảng giải mã theo yêu cầu đề.]),
  "Convolutional Encoder": ([Bộ mã hóa chập], [Nhập Trellis structure và Operation mode. Véc-tơ ra giữ thứ tự các đa thức sinh.]),
  "Viterbi Decoder": ([Bộ giải mã Viterbi], [Nhập cùng trellis, kiểu quyết định và Traceback depth. Căn trễ trước khi đo.]),
  "Find Delay": ([Bộ đo độ trễ giữa hai chuỗi], [Nối chuỗi mốc đến `sRef`, chuỗi cần căn đến `sDel`.]),
  "Error Rate Calculation": ([Bộ đếm lỗi và tính BER], [Nối dãy phát đến `Tx`, dãy thu đến `Rx`. Nhập Receive delay theo đơn vị mẫu của dãy.]),
  "Scope": ([Cửa sổ xem dạng sóng theo thời gian], [Mỗi cổng nhận một dây quan sát. Đọc các vệt theo thứ tự cổng đã nối.]),
  "Spectrum Analyzer": ([Bộ phân tích phổ], [Đo tại đúng dây, dùng đúng tần số lấy mẫu và đơn vị của trục phổ.]),
  "Constellation Diagram": ([Cửa sổ chòm sao], [Nối tín hiệu phức dải gốc trước hoặc sau AWGN để so điểm thu.]),
  "Probe": ([Khối đọc thuộc tính tín hiệu], [Bật đọc Sample time và nối vào đúng dây mẫu, khung hoặc dây bit.]),
  "Display": ([Khối hiển thị giá trị], [Nối sau bộ đo để đọc số lỗi, BER, trễ hoặc công suất.]),
)

#let ten-khoi(name) = raw(name)

#let doi-chieu-khoi(trong: false, ..names) = {
  let entries = names.pos().map(name => {
    let (role, english) = if type(name) == str {
      (thong-tin-khoi.at(name).first(), name)
    } else {
      (name.at(0), name.at(1))
    }
    [#role (#ten-khoi(english))]
  })
  let legend = [
    #set text(size: 11.5pt)
    #set par(first-line-indent: 0pt, justify: false, leading: 0.30em)
    *Tên khối cần tìm* #h(0.4em) #entries.join([ · ])
  ]
  if trong {
    v(3pt)
    legend
  } else {
    block(width: 100%, inset: (x: 7pt, y: 3.5pt), fill: pale, stroke: 0.45pt + luma(70%), sticky: true, legend)
  }
}

#let bang-ten-khoi(names, caption) = {
  let rows = names.map(name => {
    let row = thong-tin-khoi.at(name)
    (row.first(), strong(name), row.last())
  }).flatten()
  tbl(table(
    columns: (1.24fr, 1.45fr, 2.41fr),
    fill: (_, y) => if y == 0 { pale },
    inset: (x: 5pt, y: 3pt),
    table.header([Tên gọi tiếng Việt], [Gõ đúng tên khối], [Cổng hoặc tham số cần nhận ra]),
    ..rows,
  ), caption)
}
