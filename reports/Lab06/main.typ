#import "config.typ": *
#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.10": *

#set document(
  title: "Báo cáo Lab 06 – Mã hóa nguồn Huffman",
  author: "Lương Hải Long",
  keywords: ("Lab 06", "", "Huffman", "mã hóa nguồn", "MATLAB"),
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
  spacing: 0.65em,
  first-line-indent: (amount: 1.25cm, all: true),
  justification-limits: (
    tracking: (min: 0em, max: 0.01em),
    spacing: (min: 95%, max: 150%),
  ),
)
#set heading(numbering: "1.1.1")
#show heading: set text(font: "Times New Roman", size: 13pt, weight: "bold")
#show heading: set par(first-line-indent: 0pt)
#show heading.where(level: 1): it => [
  #pagebreak(weak: true)
  #align(center)[#text(
    size: 16pt,
    weight: "bold",
  )[#if it.numbering != none {
      counter(heading).display()
      [. ]
    }#it.body]]
  #v(5pt)
  #align(center)[#line(length: 7cm, stroke: 0.7pt + ink)]
  #v(8pt)
]
#show link: set text(fill: blue)
#show link: underline
#show ref: set text(fill: blue)
// Văn bản dùng Times New Roman; ký hiệu toán dùng phông có bảng OpenType MATH.
#show math.equation: set text(font: "Cambria Math", size: 13pt)
#set math.equation(numbering: "(1)")
#set figure(gap: 5pt)
#set figure.caption(separator: [: ])
#show figure.caption: caption => [
  #set par(first-line-indent: 0pt, justify: true)
  #context text(font: "Times New Roman", size: 13pt)[
    #text(weight: "bold")[#caption.supplement #caption.counter.display(
        caption.numbering,
      )]#caption.separator#caption.body
  ]
  #v(0.10cm)
]
#show table: set par(
  first-line-indent: 0pt,
  justify: false,
  leading: 0.25em,
  spacing: 0.2em,
)
#show outline: set par(first-line-indent: 0pt)
#show: codly-init.with()
#codly(
  languages: codly-languages
    + (
      matlab: (name: "MATLAB", color: blue),
      output: (name: "Kết quả MATLAB", color: blue),
    ),
  stroke: 0.55pt + rgb("#777777"),
  radius: 2pt,
  fill: luma(98%),
  inset: (x: 8pt, y: 2pt),
  display-icon: false,
  breakable: true,
)
#show raw: set text(font: "Times New Roman", size: 13pt)
#show raw.where(block: true): set par(
  leading: 0.25em,
  spacing: 0pt,
  first-line-indent: 0pt,
  justify: false,
)
#show raw.where(block: false): it => box(
  fill: gray,
  inset: (x: 2pt, y: 1pt),
  stroke: 0.4pt + luma(89%),
  radius: 1.5pt,
)[#it]

#set page(numbering: none, footer: none)
#rect(width: 100%, height: 100%, stroke: 2pt + ink, inset: 7pt)[
  #rect(width: 100%, height: 100%, stroke: 0.65pt + ink, inset: 15pt)[
    #set par(justify: false, leading: 0.5em, first-line-indent: 0pt)
    #align(center)[
      *ĐẠI HỌC QUỐC GIA THÀNH PHỐ HỒ CHÍ MINH* \
      *TRƯỜNG ĐẠI HỌC KHOA HỌC TỰ NHIÊN* \
      *KHOA ĐIỆN TỬ - VIỄN THÔNG* \
      BỘ MÔN VIỄN THÔNG VÀ MẠNG
      #v(1.1cm)
      #block(width: 100%, inset: 10pt, fill: pale, stroke: 0.7pt + blue)[
        *THỰC HÀNH CÁC HỆ THỐNG TRUYỀN THÔNG* \
        *Lớp: 24DTV_DKD2*
      ]
      #v(1.2cm)
      #text(size: 17pt, weight: "bold")[BÁO CÁO THỰC HÀNH LAB 06]
      #v(0.8cm)
      #text(size: 17pt, fill: blue, weight: "bold")[MÃ HÓA NGUỒN HUFFMAN]
      #v(0.4cm)
      #line(length: 9cm, stroke: 0.7pt + ink)
      #v(0.6cm)
      Tạo bảng mã, mã hóa và giải mã \
      Khảo sát mở rộng nguồn bậc 2 và bậc 3
    ]
    #v(1.5cm)
    #grid(
      columns: (4.7cm, 1fr),
      row-gutter: 10pt,
      [*Giảng viên hướng dẫn:*], [ThS. Ngô Minh Nghĩa],
      [*Sinh viên thực hiện:*], [Lương Hải Long],
      [*Mã số sinh viên:*], [],
      [*Lớp học phần:*], [24DTV_DKD2],
      [*Hình thức thực hiện:*], [Cá nhân],
      [*Đơn vị đào tạo:*],
      [Khoa Điện tử - Viễn thông \
        Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM],
    )
    #v(1fr)
    #align(center)[*Thành phố Hồ Chí Minh* \
      *Tháng 11 năm 2026*]
  ]
]
#pagebreak()
#set page(numbering: "i", footer: context align(right)[#counter(page).display(
  "i",
)])
#counter(page).update(1)
#align(center)[#text(size: 16pt, weight: "bold")[MỤC LỤC]]
#v(10pt)
#outline(title: none, depth: 2)
#pagebreak()
#align(center)[#text(size: 16pt, weight: "bold")[DANH SÁCH HÌNH]]
#v(10pt)
#{
  set text(size: 11pt)
  set par(leading: 0.35em, spacing: 0.3em)
  outline(title: none, target: figure.where(kind: image))
}
#pagebreak()
#align(center)[#text(size: 16pt, weight: "bold")[DANH SÁCH BẢNG VÀ KÝ HIỆU]]
#v(10pt)
#{
  set text(size: 11pt)
  set par(leading: 0.35em)
  outline(title: none, target: figure.where(kind: table))
}
#v(12pt)
#tab(
  (2.6cm, 1fr),
  [*Ký hiệu*],
  [*Ý nghĩa*],
  [$p_i$],
  [Xác suất xuất hiện ký hiệu thứ $i$.],
  [$ell_i$],
  [Số bit của từ mã ứng với ký hiệu thứ $i$.],
  [$H(X)$],
  [Entropy nguồn, đơn vị bit/ký hiệu nguồn.],
  [$H_m$],
  [Entropy khối gồm $m$ bit nguồn, đơn vị bit/khối.],
  [$macron(L)_m$],
  [Chiều dài từ mã trung bình, đơn vị bit mã/khối.],
  [$R_m$],
  [Số bit mã trung bình trên một bit nguồn.],
  [$eta_m$],
  [Hiệu suất bộ mã tính từ entropy và chiều dài trung bình.],
  [$n$, $N$, $r$],
  [Số bit gốc, số bit sau đệm và số bit đệm.],
  [MSB],
  [Bit có trọng số lớn nhất, đặt bên trái khi chuyển đổi.],
)
#pagebreak()
#set page(numbering: "1", footer: context align(right)[#counter(
  page,
).display()])
#counter(page).update(1)
#include "01-co-so.typ"
#include "02-tao-ma.typ"
#include "03-bac2.typ"
#include "04-bac3.typ"
#include "05-tong-ket.typ"
