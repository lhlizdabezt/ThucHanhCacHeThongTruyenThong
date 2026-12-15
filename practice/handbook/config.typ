#import "@preview/codly:1.3.0": codly, codly-init
#import "@preview/codly-languages:0.1.10": codly-languages

#let ink = rgb("#111318")
#let blue = rgb("#0B4DBB")
#let rule = 0.55pt + ink
#let pale = luma(96%)
#let page-margin = (left: 2.5cm, right: 2cm, top: 2cm, bottom: 2cm)

#let folio = context {
  if here().page() > 2 { align(right, text(11pt)[#here().page()]) }
}

#let handbook(body) = {
  set page(paper: "a4", margin: page-margin, footer: folio)
  set text(font: "Times New Roman", size: 13pt, lang: "vi", fill: ink, top-edge: 0.8em, bottom-edge: -0.2em)
  set par(
    justify: true,
    leading: 0.50em,
    spacing: 0.68em,
    first-line-indent: (amount: 1.25cm, all: true),
    justification-limits: (tracking: (min: 0em, max: 0.01em), spacing: (min: 95%, max: 142%)),
  )
  set heading(numbering: "1.1.1")
  show heading: set par(first-line-indent: 0pt, justify: false)
  show heading: set text(size: 13pt)
  show heading.where(level: 1): it => [
    #pagebreak(weak: true)
    #block(width: 100%, below: 12pt, sticky: true)[
      #align(center)[
        #if it.numbering != none [
          #text(size: 14pt, weight: "bold")[#if it.numbering == "A.1.1" [PHỤ LỤC] else [CHƯƠNG] #context counter(heading).display(it.numbering)]
          #v(3pt)
        ]
        #text(size: 16pt, weight: "bold")[#it.body]
        #v(4pt)
        #line(length: 7cm, stroke: 0.7pt + ink)
      ]
    ]
  ]
  show link: set text(fill: blue)
  show link: underline
  show ref: set text(fill: blue)
  show outline: set par(first-line-indent: 0pt, justify: false, leading: 0.3em, spacing: 0.25em)
  show outline.entry: set text(size: 11.5pt)
  show math.equation: set text(font: "Cambria Math")
  set math.equation(numbering: "(1)", supplement: [Biểu thức])
  set figure(gap: 0.32em, supplement: [Hình])
  show figure.where(kind: table): set figure(supplement: [Bảng])
  set figure.caption(separator: [: ])
  show figure.caption: cap => [
    #set par(first-line-indent: 0pt, justify: true, leading: 0.34em)
    #context text(size: 10.8pt)[
      #if cap.numbering != none [
        #strong[#cap.supplement #cap.counter.display(cap.numbering)]#cap.separator
      ]
      #cap.body
    ]
    #v(0.10cm)
  ]
  show table: set text(size: 11.5pt)
  show table: set par(first-line-indent: 0pt, justify: false, leading: 0.31em, spacing: 0.28em)
  set table(stroke: 0.45pt + luma(58%), inset: (x: 5pt, y: 4.5pt))
  show table.header: set text(weight: "bold")
  show list: set par(first-line-indent: 0pt, justify: false)
  show enum: set par(first-line-indent: 0pt, justify: false)
  set raw(theme: none)
  show: codly-init.with()
  codly(
    languages: codly-languages + (
      simulink: (name: "MATLAB Simulink", color: blue),
      matlab: (name: "MATLAB", color: blue),
      ketqua: (name: "Kết quả kiểm tra", color: blue),
    ),
    stroke: 0.55pt + rgb("#777777"),
    radius: 2pt,
    fill: luma(98%),
    inset: (x: 8pt, y: 1.75pt),
    zebra-fill: none,
    display-icon: false,
  )
  show raw.where(block: true): set text(font: "Times New Roman", size: 10.5pt)
  show raw.where(block: true): set par(first-line-indent: 0pt, justify: false, leading: 0.32em)
  show raw.where(block: false): it => box(
    fill: pale,
    stroke: 0.36pt + luma(86%),
    inset: (x: 2.5pt, y: 0.7pt),
    outset: (y: 1pt),
    radius: 1.4pt,
  )[#text(font: "Times New Roman", size: 0.96em)[#it]]
  body
}

#let step(body) = block(below: 0.30em, sticky: true)[
  #set par(first-line-indent: 0pt, justify: false)
  #strong(body)
]

#let tab(columns, ..cells) = table(
  columns: columns,
  fill: (_, y) => if y == 0 { pale },
  ..cells,
)

#let tbl(body, caption) = figure(body, caption: caption, kind: table, supplement: [Bảng])

#let photo(path, caption, width: 100%) = figure(
  image(path, width: width),
  caption: caption,
  kind: image,
)

#let front-title(body) = align(center)[
  #set par(first-line-indent: 0pt)
  #text(size: 17pt, weight: "bold", body)
  #v(3pt)
  #line(length: 6.0cm, stroke: 0.7pt + ink)
  #v(0.35cm)
]

#let boxed-cover() = rect(width: 100%, height: 100%, inset: 8pt, stroke: 2.35pt + ink)[
  #rect(width: 100%, height: 100%, inset: 17pt, stroke: 0.75pt + ink)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.40em)
    #align(center)[
      *ĐẠI HỌC QUỐC GIA THÀNH PHỐ HỒ CHÍ MINH* \
      *TRƯỜNG ĐẠI HỌC KHOA HỌC TỰ NHIÊN* \
      *KHOA ĐIỆN TỬ – VIỄN THÔNG* \
      Bộ môn Viễn thông và Mạng
    ]
    #v(0.55cm)
    #align(center, line(length: 5.2cm, stroke: 0.7pt + ink))
    #v(0.70cm)
    #align(center, block(
      width: 85%, inset: (x: 8pt, y: 9pt), stroke: 0.7pt + blue, fill: rgb("#EEF4FF"),
    )[#text(fill: blue, weight: "bold")[HỌC KỲ I · NĂM HỌC 2026–2027]])
    #v(0.92cm)
    #align(center)[
      #text(size: 14pt, weight: "bold")[TÀI LIỆU ÔN THI CUỐI KỲ]
      #v(0.42cm)
      #line(length: 11.4cm, stroke: 0.75pt + ink)
      #v(0.28cm)
      #text(size: 20pt, weight: "bold")[THỰC HÀNH CÁC HỆ THỐNG \
      TRUYỀN THÔNG]
      #v(0.28cm)
      #text(size: 12pt, style: "italic")[Hướng dẫn dựng mô hình, lời giải đề mẫu và 30 đề luyện]
      #v(0.31cm)
      #line(length: 11.4cm, stroke: 0.75pt + ink)
    ]
    #v(0.92cm)
    #align(center, block(width: 12cm)[
      #grid(
        columns: (4.2cm, 1fr), row-gutter: 7pt,
        [*Giảng viên*], [ThS. Ngô Minh Nghĩa],
        [*Họ và tên sinh viên*], [Lương Hải Long],

        [*Lớp*], [#raw("24DTV_DKD2")],
      )
    ])
    #v(1fr)
    #align(center)[*Thành phố Hồ Chí Minh* \ *Tháng 12 năm 2026*]
  ]
]

#let inner-cover() = [
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    *ĐẠI HỌC QUỐC GIA THÀNH PHỐ HỒ CHÍ MINH* \
    *TRƯỜNG ĐẠI HỌC KHOA HỌC TỰ NHIÊN* \
    *KHOA ĐIỆN TỬ – VIỄN THÔNG*
    #v(0.8cm)
    #line(length: 5.2cm, stroke: 0.7pt + ink)
    #v(1.5cm)
    #text(size: 17pt, weight: "bold")[ÔN THI THỰC HÀNH CÁC HỆ THỐNG \
    TRUYỀN THÔNG]
  ]
  #v(0.70cm)
  #block(width: 100%, inset: 14pt, stroke: rule, fill: luma(98%))[
    #grid(
      columns: (4.1cm, 1fr), row-gutter: 7pt,
      [*Học kỳ*], [I, năm học 2026–2027],
      [*Giảng viên*], [ThS. Ngô Minh Nghĩa],
      [*Sinh viên*], [Lương Hải Long],

      [*Lớp*], [#raw("24DTV_DKD2")],
      [*Phạm vi ôn tập*], [Điều biến tương tự, PCM và TDM, điều biến số, mã hóa nguồn, mã hóa sửa sai.],
      [*Môi trường thực hành*], [MATLAB Simulink R2025b và Casio fx-580VN X.],
    )
  ]
  #v(0.58cm)
  #set par(first-line-indent: (amount: 1.25cm, all: true), justify: true)
  Tài liệu dùng để luyện dựng mô hình trên máy và chuẩn bị phần tự luận trên giấy. Mỗi đề luyện có một trang đề trắng và một cụm lời giải chứa lại câu hỏi, tham số khối, thứ tự nối dây và kết quả.

  #v(0.44cm)
  #context {
    let spans = (
      ([Cách in và danh sách mang vào phòng thi], <ke-hoach>, none),
      ([Casio fx-580VN X], <casio>, <casio-cuoi>),
      ([Tra nhanh công thức và đơn vị], <tom-tat>, <tom-tat-cuoi>),
      ([Hai đề mẫu, bản điền và sơ đồ], <phieu-de-mau>, <phieu-de-mau-cuoi>),
      ([Sổ tay kéo khối và nối cổng], <lap-mo-hinh>, <lap-mo-hinh-cuoi>),
      ([Tra tên khối Việt–Anh theo chức năng], <tra-ten-khoi>, <tra-ten-khoi-cuoi>),
      ([Chỉ mục 30 đề luyện], <muc-luc-de>, <muc-luc-de-cuoi>),
    )
    table(
      columns: (1fr, 1.75cm),
      table.header([*Tra cứu*], [*Trang PDF*]),
      ..spans.map(((title, start, end)) => {
        let first = locate(start).page()
        let last = if end == none { first } else { locate(end).page() }
        (link(start, title), align(center, if first == last { str(first) } else { str(first) + "–" + str(last) }))
      }).flatten(),
    )
  }

  #v(1fr)
  #align(center)[*Thành phố Hồ Chí Minh, tháng 12 năm 2026*]
]

#let practice-standalone(body) = {
  set page(paper: "a4", margin: page-margin)
  set text(font: "Times New Roman", size: 13pt, lang: "vi", fill: ink)
  set par(leading: 0.50em, spacing: 0.55em, justify: true, first-line-indent: (amount: 1.25cm, all: true))
  show math.equation: set text(font: "Cambria Math")
  body
}

#let paper-head(code, title) = [
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (1fr, 1fr), column-gutter: 4pt,
    [*TRƯỜNG ĐH KHOA HỌC TỰ NHIÊN* \ Khoa Điện tử – Viễn thông],
    align(right)[*ĐỀ LUYỆN CÁ NHÂN · #code* \ 35 phút · Thang điểm tự luyện: 10],
  )
  #v(5pt)
  #line(length: 100%, stroke: rule)
  #v(1pt)
  #align(center, text(16pt, weight: "bold", title))
  #v(1pt)
  #grid(
    columns: (2fr, 1fr), column-gutter: 9pt,
    [Họ tên #box(line(length: 7.1cm, stroke: 0.5pt + luma(53%)))],
    [MSSV #box(line(length: 3.3cm, stroke: 0.5pt + luma(53%)))],
  )
]

#let answer-lines(n) = block(width: 100%)[
  #for j in range(n) {
    block(height: 17pt, width: 100%, place(bottom + left,
      line(length: 100%, stroke: (paint: luma(66%), thickness: 0.5pt, dash: "dotted"))))
  }
]

#let answer-grid(columns: 18, rows: 4) = layout(size => {
  let w = size.width
  let ht = 56pt
  let grid-rule = 0.4pt + luma(75%)
  box(width: w, height: ht)[
    #place(top + left, rect(width: w, height: ht, fill: none, stroke: 0.55pt + luma(54%)))
    #for i in range(1, columns) {
      place(top + left, dx: w*(i/columns),
        line(start: (0pt, 0pt), end: (0pt, ht), stroke: grid-rule))
    }
    #for j in range(1, rows) {
      place(top + left, dy: ht*(j/rows), line(length: w, stroke: grid-rule))
    }
  ]
})
