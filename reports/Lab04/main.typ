#import "config.typ": *
#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.10": *

#set document(
  title: "Báo cáo Lab 04 - Điều biến mã xung và ghép kênh phân chia thời gian",
  author: meta.name,
  keywords: ("Lab 04", "", "PCM", "TDM", "Simulink"),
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
    + (
      simulink: (name: "MATLAB Simulink", color: blue),
      matlab: (name: "MATLAB", color: blue),
    ),
  stroke: 0.55pt + rgb("#777777"),
  radius: 2pt,
  fill: luma(98%),
  inset: (x: 8pt, y: 3pt),
  display-icon: false,
  breakable: false,
)
#show raw: set text(font: "Times New Roman", size: 13pt)
#show raw.where(block: true): set par(
  leading: 0.25em,
  spacing: 0pt,
  first-line-indent: 0pt,
)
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
      *BÁO CÁO THỰC HÀNH LAB 04*
      #v(0.6cm)
      #text(
        fill: blue,
        weight: "bold",
      )[ĐIỀU BIẾN MÃ XUNG VÀ GHÉP KÊNH THỜI GIAN]
      #v(0.4cm)
      #line(length: 10cm, stroke: 0.7pt + ink)
      #v(0.4cm)
      Lấy mẫu, lượng tử hóa và mã hóa PCM \
      Ghép và tách hai, ba luồng PCM–TDM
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
#heading(numbering: none, outlined: false)[DANH MỤC KÝ HIỆU]
#tab(
  (2.7cm, 1fr),
  [*Ký hiệu*],
  [*Ý nghĩa*],
  [PCM],
  [Điều biến mã xung.],
  [TDM],
  [Ghép kênh phân chia theo thời gian.],
  [$f_s, T_s$],
  [Tần số và chu kỳ lấy mẫu (Hz, s).],
  [$n, L$],
  [Số bit/mẫu và số mức lượng tử.],
  [$V_p^-,V_p^+$],
  [Hai giới hạn biên độ lượng tử hóa (V).],
  [$Delta$],
  [Độ rộng một khoảng lượng tử (V).],
  [$D_("out"),q$],
  [Giá trị chuẩn hóa theo giáo trình và mã nguyên tại khối.],
  [$R_b,T_b$],
  [Tốc độ bit (bit/s) và thời gian một bit (s).],
  [$M$],
  [Số luồng ghép TDM.],
)
Tên khối và trường thông số giữ theo giao diện MATLAB Simulink. Trong báo cáo, “luồng 1”, “luồng 2” và “luồng 3” lần lượt ứng với 3.000 Hz, 2.000 Hz và 1.000 Hz.
#pagebreak()
#{
  set par(leading: 0.25em, spacing: 0.25em, first-line-indent: 0pt)
  outline(title: [DANH MỤC HÌNH], target: figure.where(kind: image))
}
#pagebreak()
#outline(title: [DANH MỤC BẢNG], target: figure.where(kind: table))
#include "01-co-so.typ"
#include "02-pcm.typ"
#include "03-tdm.typ"
#include "04-ket-luan.typ"
