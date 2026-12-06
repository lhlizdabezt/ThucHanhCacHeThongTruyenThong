#import "config.typ": *
#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.10": *

#set document(
  title: "Báo cáo Lab 05a - Điều chế và giải điều chế OOK, BFSK",
  author: meta.name,
  keywords: ("Lab 05a", "", "OOK", "BFSK", "Simulink"),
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
  spacing: 0.65em,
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


#import "config.typ": *

#set page(numbering: none, footer: none)
#rect(width: 100%, height: 100%, stroke: 2pt + ink, inset: 7pt)[
  #rect(width: 100%, height: 100%, stroke: 0.65pt + ink, inset: 15pt)[
    #set par(justify: false, leading: 0.5em, first-line-indent: 0pt)
    #align(center)[
      *ĐẠI HỌC QUỐC GIA THÀNH PHỐ HỒ CHÍ MINH* \
      *TRƯỜNG ĐẠI HỌC KHOA HỌC TỰ NHIÊN* \
      *KHOA ĐIỆN TỬ - VIỄN THÔNG* \
      BỘ MÔN VIỄN THÔNG VÀ MẠNG
      #v(1.05cm)
      #block(width: 100%, inset: 10pt, fill: pale, stroke: 0.7pt + blue)[
        *THỰC HÀNH CÁC HỆ THỐNG TRUYỀN THÔNG* \
        *Lớp: 24DTV_DKD2*
      ]
      #v(1.15cm)
      *BÁO CÁO THỰC HÀNH LAB 05a*
      #v(0.65cm)
      #text(fill: blue, weight: "bold")[ĐIỀU CHẾ VÀ GIẢI ĐIỀU CHẾ SỐ]
      #v(0.35cm)
      #line(length: 10cm, stroke: 0.7pt + ink)
      #v(0.45cm)
      Điều chế, giải điều chế OOK và BFSK \
      Khảo sát băng thông trước và sau lọc tạo dạng xung
      #v(0.35cm)
      *Phần 1–4: đến hết băng thông BFSK*
    ]
    #v(1.2cm)
    #grid(
      columns: (4.7cm, 1fr),
      row-gutter: 10pt,
      [*Giảng viên hướng dẫn:*], [ThS. Ngô Minh Nghĩa],
      [*Sinh viên thực hiện:*], [Lương Hải Long],
      [*Mã số sinh viên:*], [],
      [*Lớp học phần:*], [24DTV_DKD2],
      [*Đơn vị đào tạo:*],
      [Khoa Điện tử - Viễn thông \
        Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM],
    )
    #v(1fr)
    #align(center)[*Thành phố Hồ Chí Minh* \
      *Ngày 02 tháng 11 năm 2026*]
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
  set par(leading: 0.2em, spacing: 0pt, first-line-indent: 0pt)
  outline(title: [MỤC LỤC], depth: 2)
}
#pagebreak()
#heading(numbering: none, outlined: false)[PHẠM VI VÀ QUY ƯỚC]

Báo cáo thực hiện các câu hỏi thuộc Phần 1–4 của bài “Điều chế và giải điều chế số”: điều chế và giải điều chế OOK, băng thông OOK, điều chế và giải điều chế BFSK, băng thông BFSK. Nội dung dừng ở Câu 3 của Phần 4, đúng phạm vi Lab 05a.

#figure(
  tab(
    (1.2cm, 1fr, 2.3cm),
    [*Phần*],
    [*Nội dung thực hiện*],
    [*Câu hỏi*],
    [1],
    [Điều chế và giải điều chế OOK],
    [1–8],
    [2],
    [Băng thông của tín hiệu OOK],
    [1–4],
    [3],
    [Điều chế và giải điều chế BFSK],
    [1–6],
    [4],
    [Băng thông của tín hiệu BFSK],
    [1–3],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Phạm vi 21 câu hỏi của Lab 05a.],
)

Các tên khối và tên trường thông số được giữ theo giao diện MATLAB Simulink để thuận tiện đối chiếu với sơ đồ. Hình sơ đồ, dạng sóng và phổ được lấy từ kết quả mô phỏng; các hình phóng to bổ sung được xuất từ tín hiệu ghi trực tiếp khi chạy mô hình Simulink. Giá trị trên ảnh lưu phản ánh lần mô phỏng tương ứng, không được xem là kết quả của mọi lần chạy nguồn ngẫu nhiên.

Các cửa sổ thông số được chụp trực tiếp trong ứng dụng Simulink và đặt cạnh nội dung liên quan. Các ảnh này dùng để đối chiếu cấu hình nguồn, sóng mang, bộ lọc, khối quyết định và bù trễ với phép tính và dạng sóng thu được.

#figure(
  tab(
    (2.5cm, 1fr),
    [*Ký hiệu*],
    [*Ý nghĩa và đơn vị*],
    [$b(t)$],
    [Dữ liệu nhị phân có giá trị 0 hoặc 1.],
    [$T_b, R_b$],
    [Thời gian một bit (s), tốc độ bit (bit/s).],
    [$R_s$],
    [Tốc độ ký hiệu (baud); với OOK, BFSK nhị phân: $R_s=R_b$.],
    [$f_c$],
    [Tần số sóng mang OOK (Hz).],
    [$f_1, f_2$],
    [Tần số BFSK biểu diễn bit 1 và bit 0 (Hz).],
    [$Delta f$],
    [Độ lệch mỗi tần số BFSK so với tần số giữa (Hz).],
    [$r$],
    [Hệ số roll-off của bộ lọc tạo dạng xung.],
    [$W_("SSB")$],
    [Băng thông dải gốc một phía, từ 0 đến mép băng (Hz).],
    [$W_("DSB")$],
    [Băng thông dải qua từ mép thấp đến mép cao của dải tần dương (Hz).],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Ký hiệu dùng trong các phép tính.],
)

#pagebreak()
#{
  set par(leading: 0.15em, spacing: 0pt, first-line-indent: 0pt)
  outline(title: [DANH MỤC HÌNH], target: figure.where(kind: image))
}

#include "01-ook.typ"
#include "02-bang-thong-ook.typ"
#include "03-bfsk.typ"
#include "04-bang-thong-bfsk.typ"
#include "05-tong-hop.typ"
