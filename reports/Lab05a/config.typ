#let ink = rgb("#111318")
#let blue = rgb("#0B4DBB")
#let pale = rgb("#EEF4FF")
#let gray = luma(96%)
#let meta = (
  name: "Lương Hải Long",
  id: "",
  class: "24DTV_DKD2",
  teacher: "ThS. Ngô Minh Nghĩa",
  course: "Thực hành các hệ thống truyền thông",
)
#let note(title, body) = block(
  width: 100%,
  inset: 9pt,
  stroke: 0.55pt + ink,
  fill: pale,
  breakable: false,
)[
  #set par(first-line-indent: 0pt)
  #strong[#title]
  #parbreak()
  #set par(first-line-indent: (amount: 1.25cm, all: true))
  #body
]
#let tab(columns, ..cells) = table(
  columns: columns, inset: 5pt, stroke: 0.5pt + ink,
  fill: (_, y) => if y == 0 { gray }, ..cells,
)
#let step(n, body) = block(above: 6pt, below: 4pt, sticky: true)[
  #set par(first-line-indent: 0pt)
  #strong[Bước #n.] #body
]
#let capture(name, caption) = [
  #figure(
    image("assets/" + name + ".png", width: 100%),
    caption: caption,
    supplement: [Hình],
  )
  #label(name)
]
#let configuration(name, caption, width: 90%) = [
  #figure(
    image("assets/" + name + ".png", width: width),
    caption: caption,
    supplement: [Hình],
  )
  #label(name)
]
#let pair(a, b, caption) = figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 10pt,
    image("assets/" + a + ".png", width: 100%),
    image("assets/" + b + ".png", width: 100%),
  ),
  caption: caption,
  supplement: [Hình],
)
