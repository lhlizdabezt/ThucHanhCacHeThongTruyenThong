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
  #body
]
#let tab(columns, ..cells) = table(
  columns: columns, inset: 5pt, stroke: 0.5pt + ink,
  fill: (_, y) => if y == 0 { gray }, ..cells,
)
#let shot(time, caption, height: 6cm) = figure(
  image(
    "../../HinhAnhBaoCao/Bai1/Screenshot 2026-10-03 " + time + ".png",
    width: 100%,
    height: auto,
    fit: "contain",
  ),
  caption: caption,
  supplement: [Hình],
)
#let pair(time1, time2, caption, height: 4.2cm) = {
  let names = (
    "220319": [Mô hình tạo nguồn sine nối với Scope],
    "220912": [Thông số nguồn sine: biên độ 2 V, tần số 1 kHz, 10 mẫu mỗi chu kỳ],
    "221429": [Thông số nguồn Bernoulli ở tốc độ 10 bit/s],
    "221423": [Chuỗi nhị phân quan sát tại Scope ở tốc độ 10 bit/s],
    "221559": [Chuỗi nhị phân giữ mức 1],
    "221456": [Chuỗi nhị phân giữ mức 0],
    "221759": [Thông số nguồn Bernoulli ở tốc độ 10 kbit/s],
    "221751": [Chuỗi nhị phân tại Scope với thời gian bit 100 μs],
  )
  if time1 == "223402" {
    figure(
      grid(
        columns: (1fr, 1fr),
        gutter: 7pt,
        image(
          "../../HinhAnhBaoCao/Bai1/Screenshot 2026-10-03 " + time1 + ".png",
          width: 100%,
        ),
        image(
          "../../HinhAnhBaoCao/Bai1/Screenshot 2026-10-03 " + time2 + ".png",
          width: 100%,
        ),
      ),
      caption: caption,
      supplement: [Hình],
    )
  } else {
    for time in (time1, time2) {
      figure(
        align(center, image(
          "../../HinhAnhBaoCao/Bai1/Screenshot 2026-10-03 " + time + ".png",
          width: if time == "220912" { 6cm } else { 100% },
        )),
        caption: names.at(time),
        supplement: [Hình],
      )
    }
  }
}
#let step(n, body) = block(
  above: 6pt,
  below: 4pt,
  breakable: true,
  sticky: true,
)[
  #strong[Bước #n.] #body
]
