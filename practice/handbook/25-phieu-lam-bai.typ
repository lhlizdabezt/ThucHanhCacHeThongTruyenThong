#import "config.typ": answer-grid, answer-lines, ink, tab

= Phiếu làm bài và vẽ dạng sóng <phieu-lam-bai>

#block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  Họ tên #box(line(length: 6.7cm)) #h(10pt) MSSV #box(line(length: 2.7cm)) #h(10pt) Đề #box(line(length: 1.55cm))
]

#tab(
  (1.5fr, 3fr),
  table.header([Phần cần ghi], [Số liệu và đơn vị]),
  [Nguồn, tần số mẫu, bước giải],
  [#v(15pt)],
  [Nhịp bit, nhịp ký hiệu hoặc khung],
  [#v(15pt)],
  [Tần số biên lọc, độ trễ thu],
  [#v(15pt)],
  [Số lỗi và số bit đã so sánh],
  [#v(15pt)],
)

*Biểu thức và phép thế số.*
#answer-lines(8)

*Sơ đồ hoặc dạng sóng.* Ghi tên và đơn vị trục, biên độ, mốc bit hoặc khe.
#scale(x: 100%, y: 165%, reflow: true, answer-grid(columns: 24, rows: 6))
#v(6pt)
#scale(x: 100%, y: 165%, reflow: true, answer-grid(columns: 24, rows: 6))
