#let ink = rgb("#111318")
#let blue = rgb("#0B4DBB")
#let pale = rgb("#EEF4FF")
#let gray = luma(96%)
#let step(n, body) = block(above: 7pt, below: 4pt, sticky: true)[
  #set par(first-line-indent: 0pt)
  #strong[Bước #n.] #body
]
#let tab(columns, ..cells) = table(
  columns: columns,
  align: cells.named().at("align", default: center),
  inset: cells.named().at("inset", default: (x: 5pt, y: 4pt)),
  stroke: 0.5pt + ink,
  fill: (_, y) => if y == 0 { gray },
  table.header(..cells.pos().slice(0, columns.len())),
  ..cells.pos().slice(columns.len()),
)
#let tbl(body, caption, breakable: false) = {
  show figure: set block(breakable: breakable)
  figure(body, kind: table, supplement: [Bảng], caption: caption)
}
#let capture(name, caption) = figure(
  image("assets/" + name + ".png", width: 100%),
  kind: image,
  supplement: [Hình],
  caption: caption,
)
#let result(body) = block(
  width: 100%,
  inset: 8pt,
  fill: pale,
  stroke: 0.55pt + blue,
)[
  #set par(first-line-indent: 0pt)
  #body
]
#let codefile(name) = raw(
  read("../../MATLAB_SImulink_Files/Bai6/" + name + ".m"),
  lang: "matlab",
  block: true,
)
#let output(body) = raw(body, lang: "output", block: true)
