#import "config.typ": *
#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.10": *

#set document(
  title: "Báo cáo Lab 02 - Điều chế và giải điều chế AM",
  author: meta.name,
  keywords: ("Lab 02", "", "DSB-FC", "DSB-SC", "SSB", "AWGN"),
)
#set page(paper: "a4", margin: (left: 2.5cm, right: 2cm, top: 2cm, bottom: 2cm))
// Quy cách chung theo mục I của hướng dẫn trình bày của Khoa.
// Hộp dòng 1 em + leading 0,5 em tạo khoảng cách hai đường cơ sở 19,5 pt.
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
  spacing: 0.85em,
  first-line-indent: (amount: 1.25cm, all: true),
)
#set heading(numbering: "1.1.1")
#show heading: set text(font: "Times New Roman", size: 13pt, weight: "bold")
#show heading: set par(first-line-indent: 0pt)
#show heading.where(level: 1): it => [
  #pagebreak(weak: true)
  #block(above: 10pt, below: 8pt)[
    #it
    #v(3pt)
    #line(length: 100%, stroke: 0.6pt + ink)
  ]
]
#show link: set text(fill: blue)
#show link: underline
#show ref: set text(fill: blue)
// Times New Roman không có bảng OpenType MATH; Cambria Math chỉ phục vụ
// ký hiệu toán học, còn toàn bộ văn bản, tiêu đề, bảng và chú thích dùng TNR.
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
#show table: set par(first-line-indent: 0pt, justify: false)
#show outline: set par(first-line-indent: 0pt)
#show: codly-init.with()
#codly(
  languages: codly-languages
    + (simulink: (name: "MATLAB Simulink", color: blue)),
  stroke: 0.55pt + rgb("#777777"),
  radius: 2pt,
  fill: luma(98%),
  inset: 8pt,
  display-icon: false,
  breakable: false,
)
#show raw: set text(font: "Times New Roman", size: 13pt)
#show raw.where(block: false): it => box(
  fill: gray,
  inset: (
    x: 2pt,
    y: 1pt,
  ),
  stroke: 0.4pt + luma(89%),
  radius: 1.5pt,
)[#it]

// Bìa một trang, khung kép lấy phong cách từ báo cáo ASIC được cung cấp.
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
      #v(1.3cm)
      *BÁO CÁO THỰC HÀNH LAB 02*
      #v(0.6cm)
      #text(fill: blue, weight: "bold")[ĐIỀU CHẾ VÀ GIẢI ĐIỀU CHẾ AM]
      #v(0.4cm)
      #line(length: 10cm, stroke: 0.7pt + ink)
      #v(0.4cm)
      DSB-FC, DSB-SC và SSB \
      Thu kết hợp và khảo sát nhiễu AWGN
    ]
    #v(1.4cm)
    #grid(
      columns: (4.8cm, 1fr),
      row-gutter: 9pt,
      [*Giảng viên hướng dẫn:*], [#meta.teacher],
      [*Sinh viên thực hiện:*], [#meta.name],
      [*Mã số sinh viên:*], [#meta.id],
      [*Lớp học phần:*], [#meta.class],
      [*Đơn vị đào tạo:*],
      [Khoa Điện tử - Viễn thông \
        Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM],
    )
    #v(1fr)
    #align(center)[*Thành phố Hồ Chí Minh* \
      *Tháng 10 năm 2026*]
  ]
]
#pagebreak()
#set page(numbering: "1", footer: context [
  #set par(first-line-indent: 0pt)
  #line(length: 100%, stroke: 0.4pt + luma(65%))
  #v(3pt)
  #align(right)[#counter(page).display()]
])
#counter(page).update(1)
#{
  set par(leading: 0.15em, spacing: 0pt, first-line-indent: 0pt)
  outline(title: [MỤC LỤC], depth: 2)
}
#pagebreak()
#heading(numbering: none, outlined: false)[DANH MỤC CHỮ VIẾT TẮT]
#block[
  #set par(first-line-indent: 0pt, justify: false)
  #tab(
    (2.6cm, 1fr),
    [*Ký hiệu*],
    [*Ý nghĩa*],
    [AM],
    [Điều chế biên độ (Amplitude Modulation).],
    [DSB-FC],
    [Hai biên có sóng mang (Double Sideband Full Carrier).],
    [DSB-SC],
    [Hai biên triệt sóng mang (Double Sideband Suppressed Carrier).],
    [SSB],
    [Điều chế đơn biên (Single Sideband).],
    [USB],
    [Biên trên (Upper Sideband).],
    [LSB],
    [Biên dưới (Lower Sideband).],
    [FIR],
    [Đáp ứng xung hữu hạn (Finite Impulse Response).],
    [AWGN],
    [Nhiễu Gaussian trắng cộng (Additive White Gaussian Noise).],
    [SNR],
    [Tỷ số tín hiệu trên nhiễu (Signal-to-Noise Ratio).],
    [DC],
    [Thành phần một chiều (Direct Current).],
  )
]
Ký hiệu của từng đại lượng được giải thích tại nơi dùng công thức. Tên
khối và trường thông số giữ theo MATLAB Simulink để thuận tiện đối chiếu
với giao diện và giáo trình.
#pagebreak()
#{
  set par(leading: 0.25em, spacing: 0.25em, first-line-indent: 0pt)
  outline(title: [DANH MỤC HÌNH], target: figure.where(kind: image))
}
#pagebreak()
#outline(title: [DANH MỤC BẢNG], target: figure.where(kind: table))
#pagebreak()

#include "01-thiet-lap.typ"
#include "02-dsb-fc.typ"
#include "03-dsb-sc.typ"
#include "04-ssb.typ"
#include "05-nhieu.typ"
#include "06-ket-luan.typ"
#include "07-thao-tac.typ"
