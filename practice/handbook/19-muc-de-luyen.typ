#import "config.typ": pale, tbl

= Chỉ mục 30 đề luyện <muc-luc-de>

Mỗi đề luyện có 10 điểm và dùng mốc 35 phút. Cột *Trang đề* dẫn đến phiếu để tự làm. Cột *Trang lời giải* ghi trọn khoảng trang chứa dữ kiện, thao tác trên máy và bài giải. Các số tính từ bìa ngoài.

#let exam-rows = (
  ("01", [DSB-FC, phổ và nhân đồng bộ]),
  ("02", [FM, điều chế và giải điều chế]),
  ("03", [TDM hai luồng chia khe 2:1]),
  ("04", [PCM–TDM ba luồng, từ 6 bit]),
  ("05", [OOK và đối chiếu với BPSK]),
  ("06", [BFSK, tích lũy và băng thông]),
  ("07", [QPSK, nhịp ký hiệu và đọc BER]),
  ("08", [Huffman, đối chiếu hai bậc mở rộng]),
  ("09", [Mã khối qua BSC, lỗi đơn và lỗi kép]),
  ("10", [Mã chập và đối chiếu hiệu năng]),
  ("11", [DSB-SC, ảnh hưởng của sai pha ở thu]),
  ("12", [SSB, chọn dải biên và kiểm tra phổ]),
  ("13", [AM qua AWGN, công suất và SNR]),
  ("14", [FM, tín hiệu tin khác biên độ đơn vị]),
  ("15", [PCM có dấu và không dấu]),
  ("16", [PCM một luồng, lấy mẫu và Probe]),
  ("17", [PCM–TDM hai luồng khác số bit/từ]),
  ("18", [PCM–TDM ba luồng, kiểm tra lệch khung]),
  ("19", [OOK, giải điều chế và căn trễ thu]),
  ("20", [BFSK, quyết định bằng hai tích lũy]),
  ("21", [BPSK, ánh xạ pha và quyết định]),
  ("22", [QPSK, hai nhánh thu và phép đo BER]),
  ("23", [Huffman bậc 2, chuỗi phát cho trước]),
  ("24", [Huffman bậc 3, kiểm tra bit đệm]),
  ("25", [Mã khối qua BSC, đặc trưng bằng 0]),
  ("26", [Mã chập đổi đa thức sinh và Viterbi]),
  ("27", [OOK qua AWGN, bit 0 có xác suất cao]),
  ("28", [BFSK qua AWGN, đổi thứ tự tần số]),
  ("29", [PCM–TDM ba luồng, kích thước từ khác nhau]),
  ("30", [Mã chập ba ngõ ra, có bit đuôi]),
)
#let exam-table(rows) = {
  let cells = rows.map(item => {
    let id = item.at(0)
    let de = label("de-l" + id)
    let giai = label("giai-l" + id)
    (
      link(de)[L#id],
      item.at(1),
      context link(de, str(locate(de).page())),
      context {
        let first = locate(giai).page()
        let last = if id == "30" {
          locate(<giai-l30-cuoi>).page()
        } else {
          let next = str(int(id) + 1)
          if next.len() == 1 { next = "0" + next }
          locate(label("giai-l" + next)).page() - 1
        }
        link(giai, if first == last { str(first) } else { str(first) + "–" + str(last) })
      },
    )
  }).flatten()
  tbl(table(
    columns: (.70fr, 3.1fr, .8fr, 1fr),
    inset: (x: 5pt, y: 2.3pt),
    fill: (_, y) => if y == 0 or y == 11 or y == 23 { pale },
    table.header([Mã đề], [Nội dung chính], [Trang đề], [Trang lời giải]),
    ..cells,
  ), [Chỉ mục đề trắng và lời giải L01–L30 theo số trang của bản tổng])
}
#exam-table(exam-rows)

#metadata(none) <muc-luc-de-cuoi>
