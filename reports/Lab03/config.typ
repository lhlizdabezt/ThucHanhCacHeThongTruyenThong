#let ink = rgb("#111318")
#let blue = rgb("#0B4DBB")
#let pale = rgb("#EEF4FF")
#let gray = luma(96%)
#import "@preview/codly:1.3.0": codly, codly-offset
#let matlab-listing(path) = {
  codly(breakable: true, inset: (x: 8pt, y: 3pt))
  codly-offset(offset: 0)
  set par(first-line-indent: 0pt, leading: 0.25em, spacing: 0pt)
  raw(read(path), lang: "matlab", block: true)
  codly(breakable: false, inset: 8pt)
  codly-offset(offset: 0)
}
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
#let shot(time, caption, width: 100%) = figure(
  image("assets/user-" + time + ".png", width: width),
  caption: caption,
  supplement: [Hình],
)
#let capture(name, caption) = figure(
  image("assets/" + name + ".png", width: 100%),
  caption: caption,
  supplement: [Hình],
)
#let spectrum(name, caption) = figure(
  image("assets/" + name + ".jpg", width: 100%),
  caption: caption,
  supplement: [Hình],
)
