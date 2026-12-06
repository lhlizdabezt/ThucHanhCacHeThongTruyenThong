#let ink = rgb("#111318")
#let blue = rgb("#0B4DBB")
#let folio(style) = context align(right, counter(page).display(style))
#let front-title(body) = block(width: 100%, below: 9pt, sticky: true, align(
  center,
  text(size: 15pt, weight: "bold", body),
))

#let cover() = rect(width: 100%, height: 100%, stroke: 1.6pt + ink, inset: 5pt)[
  #rect(width: 100%, height: 100%, stroke: 0.55pt + ink, inset: (
    x: 17pt,
    y: 22pt,
  ))[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    #align(center)[
      *ĐẠI HỌC QUỐC GIA THÀNH PHỐ HỒ CHÍ MINH* \
      *TRƯỜNG ĐẠI HỌC KHOA HỌC TỰ NHIÊN* \
      *KHOA ĐIỆN TỬ – VIỄN THÔNG* \
      BỘ MÔN VIỄN THÔNG VÀ MẠNG
      #v(18pt)
      #line(length: 4.9cm, stroke: 0.65pt + ink)
      #v(1.35cm)
      #text(size: 15pt, weight: "bold")[THỰC HÀNH CÁC HỆ THỐNG TRUYỀN THÔNG]
      #v(1.45cm)
      #text(size: 18pt, weight: "bold")[BÁO CÁO THỰC HÀNH LAB 07]
      #v(0.42cm)
      #text(size: 21pt, weight: "bold")[MÃ HÓA SỬA SAI]
      #v(0.48cm)
      #line(length: 6.2cm, stroke: 0.65pt + ink)
      #v(0.35cm)
      Mã khối tuyến tính và mã chập
    ]
    #v(1.55cm)
    #align(center, grid(
      columns: (4.7cm, auto),
      row-gutter: 12pt,
      align: left,
      [*Giảng viên hướng dẫn*], [ThS. Ngô Minh Nghĩa],
      [*Sinh viên thực hiện*], [Lương Hải Long],
      [*Mã số sinh viên*], [],
      [*Lớp học phần*], [24DTV\_DKD2],
    ))
    #v(1fr)
    #align(center)[*Thành phố Hồ Chí Minh* \
      *Tháng 11 năm 2026*]
  ]
]

#let photo(path, caption, alt: "", width: 100%) = figure(
  image("assets/" + path, width: width, alt: alt),
  kind: image,
  supplement: [Hình],
  caption: caption,
)
#let gallery(caption, panels, columns: 2, width: 100%, height: auto) = {
  let cells = panels
    .enumerate()
    .map(((index, (path, label))) => align(center)[
      #image(
        "assets/bo-sung/" + path + ".png",
        width: width,
        height: height,
        fit: "contain",
      )
      #v(3pt)
      #set par(first-line-indent: 0pt, justify: false)
      #text(size: 11pt)[#strong[(#numbering("a", index + 1))] #label]
    ])
  figure(
    grid(
      columns: (1fr,) * columns,
      column-gutter: 10pt,
      row-gutter: 8pt,
      align: center + bottom,
      ..cells,
    ),
    kind: image,
    supplement: [Hình],
    caption: caption,
  )
}
#let tbl(body, caption) = figure(
  body,
  kind: table,
  supplement: [Bảng],
  caption: caption,
)
#let layout(columns, ..cells) = table(
  columns: columns,
  inset: (x: 5pt, y: 3pt),
  stroke: 0.45pt + luma(73%),
  fill: (_, y) => if y == 0 { luma(94%) },
  align: center + horizon,
  ..cells,
)
#let lec = link(<tai-lieu-lab07>)[\[1\]]
#let lab5 = link(<tai-lieu-lab05>)[\[2\]]
