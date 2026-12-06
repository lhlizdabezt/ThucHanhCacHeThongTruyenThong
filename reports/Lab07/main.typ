#import "config.typ": *
#import "@preview/codly:1.3.0": codly, codly-init

#set document(
  title: "Báo cáo Lab 07 – Mã hóa sửa sai",
  author: "Lương Hải Long",
  keywords: (
    "Mã hóa sửa sai",
    "Mã khối tuyến tính",
    "Mã chập",
    "Viterbi",
    "MATLAB Simulink",
  ),
)
#set page(paper: "a4", margin: (left: 2.5cm, right: 2cm, top: 2cm, bottom: 2cm))
#set text(
  font: "Times New Roman",
  size: 13pt,
  lang: "vi",
  fill: ink,
  top-edge: 0.8em,
  bottom-edge: -0.2em,
)
#set par(
  justify: true,
  leading: 0.5em,
  spacing: 0.75em,
  first-line-indent: (amount: 1.25cm, all: true),
  justification-limits: (
    tracking: (min: 0em, max: 0.01em),
    spacing: (min: 95%, max: 142%),
  ),
)
#set heading(numbering: "1.1.1")
#show heading: set par(first-line-indent: 0pt, justify: false)
#show heading: set text(size: 13pt)
#show heading.where(level: 1): it => block(
  width: 100%,
  below: 12pt,
  sticky: true,
)[
  #align(center, text(size: 16pt, weight: "bold")[
    #if it.numbering != none [#counter(heading).display(). ]#it.body
  ])
  #v(3pt)
  #align(center, line(length: 7cm, stroke: 0.65pt + blue))
]
#show link: set text(fill: blue)
#show link: underline
#show ref: set text(fill: blue)
#show outline: set par(first-line-indent: 0pt, justify: false)
#show math.equation: set text(font: "Cambria Math")
#set math.equation(numbering: "(1)")
#set figure(gap: 0.32em)
#set figure.caption(separator: [: ])
#show figure.caption: cap => [
  #set par(first-line-indent: 0pt, justify: true)
  #context text(size: 11pt)[
    #strong[#cap.supplement #cap.counter.display(
        cap.numbering,
      )]#cap.separator#cap.body
  ]
  #v(0.10cm)
]
#show table: set par(
  first-line-indent: 0pt,
  justify: false,
  leading: 0.27em,
  spacing: 0.2em,
)

#show: codly-init.with()
#codly(
  languages: (simulink: (name: "MATLAB Simulink", color: blue)),
  stroke: 0.55pt + rgb("#777777"),
  radius: 2pt,
  fill: luma(98%),
  inset: (x: 8pt, y: 3pt),
  display-icon: false,
  zebra-fill: none,
)
#show raw: set text(font: "Times New Roman", size: 0.93em)
#show raw.where(block: true): set par(
  first-line-indent: 0pt,
  leading: 0.27em,
  justify: false,
)
#show raw.where(block: false): it => box(
  fill: luma(96%),
  inset: (x: 2.5pt, y: 0.6pt),
  outset: (y: 1pt),
  stroke: 0.35pt + luma(87%),
  radius: 1.4pt,
)[#it]

#cover()
#pagebreak()

#set page(footer: folio("i"))
#counter(page).update(1)
#front-title[TÓM TẮT]
Bài thực hành khảo sát mã khối tuyến tính $(6,3)$ và mã chập $(7_"oct",5_"oct")$ bằng MATLAB Simulink. Với mã khối, kết quả mô phỏng ở hai tốc độ nguồn khớp với phép mã hóa modulo 2. Phép tính đặc trưng giải thích vì sao bộ thu sửa được lỗi đơn nhưng chọn nhầm từ mã trong trường hợp hai bit lỗi được khảo sát. Với mã chập, dạng sóng khớp với chuỗi tính từ sơ đồ trạng thái. Tại mức $E_b/N_0$ cài đặt bằng $4 thin "dB"$, hai nhánh BPSK có và không có mã chập lần lượt ghi nhận 5 và 673 bit lỗi trong phép đo $50 thin "s"$.

#v(0.75cm)
#front-title[MỤC LỤC]
#outline(title: none, depth: 2)

#v(0.5cm)
#front-title[CHỮ VIẾT TẮT]
#block[
  #set par(first-line-indent: 0pt)
  #table(
    columns: (2.2cm, 1fr),
    stroke: none,
    inset: (x: 4pt, y: 2.3pt),
    [*AWGN*], [Nhiễu trắng Gauss cộng],
    [*BER*], [Tỉ lệ lỗi bit],
    [*BPSK*], [Điều chế dịch pha nhị phân],
    [*BSC*], [Kênh nhị phân đối xứng],
  )
]

#pagebreak()
#front-title[DANH SÁCH HÌNH]
#{
  set par(leading: 0.27em, spacing: 0.20em)
  set text(size: 11pt)
  outline(title: none, target: figure.where(kind: image))
}
#v(0.5cm)
#front-title[DANH SÁCH BẢNG]
#{
  set par(leading: 0.32em, spacing: 0.30em)
  set text(size: 12pt)
  outline(title: none, target: figure.where(kind: table))
}
#pagebreak()

#set page(footer: folio("1"))
#counter(page).update(1)
#include "01-ma-khoi.typ"
#pagebreak()
#include "02-ma-chap.typ"
#pagebreak()
#include "03-ket-luan.typ"
