#import "config.typ": blue, ink

#let conv-taps = layout(size => {
  let w = size.width
  let taps = (0.07, 0.25, 0.43, 0.61).map(r => r * w)
  let gate = 0.82 * w
  let end = w - 27pt
  let pen = 0.75pt + ink
  let wire(x, y, x2, y2) = place(top + left, dx: x, dy: y,
    line(end: (x2 - x, y2 - y), stroke: pen))
  let dot(x, y) = place(top + left, dx: x - 1.6pt, dy: y - 1.6pt,
    circle(radius: 1.6pt, fill: ink, stroke: none))
  let symbol(x, y, body) = place(top + left, dx: x - 11pt, dy: y,
    box(width: 22pt, align(center, body)))
  let branch(x, y, first: false) = {
    wire(x, y, gate, y)
    if first { dot(x, y) }
  }
  box(width: w, height: 161pt)[
    #set text(size: 11pt)
    #set par(first-line-indent: 0pt, justify: false)
    #wire(4pt, 27pt, taps.last(), 27pt)
    #for j in range(3) {
      let mid = (taps.at(j) + taps.at(j + 1)) / 2
      place(top + left, dx: mid - 20pt, dy: 17pt,
        box(width: 40pt, height: 20pt, fill: white, stroke: pen, align(center + horizon, [$z^(-1)$])))
    }
    #for (x, label, bottom) in taps.zip(([$u_i$], [$a$], [$b$], [$c$]), (112pt, 142pt, 124pt, 94pt)) {
      symbol(x, 1pt, label)
      wire(x, 27pt, x, bottom)
      dot(x, 27pt)
    }
    #branch(taps.at(0), 70pt, first: true)
    #branch(taps.at(1), 82pt, first: true)
    #branch(taps.at(3), 94pt)
    #branch(taps.at(0), 112pt)
    #branch(taps.at(2), 124pt)
    #wire(taps.at(1), 142pt, end, 142pt)
    #for (first, last, output) in ((65pt, 99pt, [$v_1$]), (108pt, 128pt, [$v_2$])) {
      let mid-y = (first + last) / 2
      place(top + left, dx: gate, dy: first,
        box(width: 28pt, height: last - first, fill: white, stroke: pen, align(center + horizon, [$⊕$])))
      wire(gate + 28pt, mid-y, end, mid-y)
      symbol(end + 13pt, mid-y - 6pt, output)
    }
    #symbol(end + 13pt, 136pt, [$v_3$])
  ]
})

#let nrz(
  bits,
  title,
  ticks: (),
  unit: [s],
  amplitude-height: 22pt,
  show-slots: false,
  levels: ([0], [1]),
  show-values: true,
) = layout(size => {
  let x0 = 35pt
  let x1 = size.width - 25pt
  let w = x1 - x0
  let y1 = 18pt
  let y0 = y1 + amplitude-height
  let width-bit = w / bits.len()
  let pen = 1.05pt + ink
  box(width: size.width, height: y0 + 27pt)[
    #set text(size: 10.5pt)
    #set par(first-line-indent: 0pt, justify: false)
    #place(top + left, dx: 0pt, dy: 0pt, strong(title))
    #place(top + left, dx: x0, dy: y1 - 2pt, line(start: (0pt, 0pt), end: (0pt, y0 - y1+4pt), stroke: 0.5pt + ink))
    #place(top + left, dx: x0, dy: y1, line(length: w, stroke: (paint: luma(76%), thickness: 0.5pt, dash: "dashed")))
    #place(top + left, dx: x0, dy: y0, line(length: w, stroke: 0.5pt + ink))
    #place(top + left, dx: x0 - 30pt, dy: y1 - 6pt, box(width: 23pt, align(right, levels.at(1))))
    #place(top + left, dx: x0 - 30pt, dy: y0 - 6pt, box(width: 23pt, align(right, levels.at(0))))
    #if show-slots {
      for j in range(1,bits.len()) {
        place(top + left, dx: x0+j*width-bit, dy: y1,
          line(start:(0pt,0pt), end:(0pt,amplitude-height),
            stroke:(paint:luma(84%),thickness:0.45pt,dash:"dotted")))
      }
    }
    #for (j, b) in bits.enumerate() {
      let x = x0 + j * width-bit
      let y = if b == 0 { y0 } else { y1 }
      if j > 0 and b != bits.at(j - 1) {
        place(top + left, dx: x, dy: y1, line(start: (0pt, 0pt), end: (0pt, y0 - y1), stroke: pen))
      }
      place(top + left, dx: x, dy: y, line(length: width-bit, stroke: pen))
      if show-values {
        place(top + left, dx: x + 1pt, dy: y1 + amplitude-height/2 - 4pt, box(width: width-bit - 2pt, inset: 0pt, align(center, text(8.5pt, str(b)))))
      }
    }
    #for (j, t) in ticks {
      let x = x0 + j * width-bit
      place(top + left, dx: x, dy: y0, line(start: (0pt, 0pt), end: (0pt, 4pt), stroke: 0.5pt + ink))
      place(top + left, dx: x - 16pt, dy: y0 + 6pt, box(width: 32pt, align(center, t)))
    }
    #place(top + right, dx: -1pt, dy: y0 + 18pt, [$t$ (#unit)])
  ]
})

#let tree(leaves, masses) = layout(size => {
  // Leaves are ordered by their bit strings.
  let w = size.width
  let max-depth = calc.max(..leaves.map(l => l.at(0).len()))
  let xs = range(leaves.len()).map(i => w * ((i + 0.5) / leaves.len()))
  let positions = ()
  let edges = ()
  for (key, mass) in masses.pairs() {
    let indices = leaves.enumerate().filter(e => e.at(1).at(0).starts-with(key)).map(e => e.at(0))
    let x = (xs.at(indices.first()) + xs.at(indices.last())) / 2
    let depth = key.len()
    let mark = leaves.find(l => l.at(0) == key)
    positions.push((key: key, x: x, y: 10pt + depth * 28pt, mass: mass, mark: mark))
  }
  for q in positions.filter(p => p.key != "") {
    let parent = positions.find(p => p.key == q.key.slice(0,-1))
    edges.push((x0: parent.x, y0: parent.y, x1: q.x, y1: q.y, bit: q.key.last()))
  }
  box(width: w, height: 34pt + max-depth * 28pt)[
    #set text(size: 10.2pt)
    #set par(first-line-indent: 0pt, justify: false)
    #for e in edges {
      place(top + left, dx: e.x0, dy: e.y0, line(start: (0pt, 0pt), end: (e.x1 - e.x0, e.y1 - e.y0), stroke: 0.65pt + luma(40%)))
      let delta = if e.bit == "0" { -10pt } else { 4pt }
      place(top + left, dx: 0.55*e.x0+0.45*e.x1+delta, dy: (e.y0+e.y1)/2 - 6pt,
        box(fill: white, inset: (x: 2pt, y: 0pt), e.bit))
    }
    #for e in positions {
      place(top + left, dx: e.x - 21pt, dy: e.y - 7pt,
        box(width: 42pt, inset: (x: 1pt, y: 0pt), fill: white, stroke: 0.45pt + ink, align(center, e.mass)))
      if e.mark != none {
        place(top + left, dx: e.x - 26pt, dy: e.y + 8pt, box(width: 52pt, align(center, e.mark.at(1))))
      }
    }
  ]
})



#let ve-song-dai-qua(khoang, moc, samples: 100) = layout(size => {
  let x0 = 35pt
  let w = size.width - 60pt
  let step = w / khoang.len()
  let center-y = 50pt
  let scale-y = 23pt
  let axis-rule = 0.55pt + ink
  let signal-rule = 0.9pt + ink
  let guide-rule = (paint: luma(70%), thickness: 0.55pt, dash: "dashed")
  box(width: size.width, height: 102pt)[
    #set text(size: 10.5pt)
    #set par(first-line-indent: 0pt, justify: false)
    #place(top + left, dy: 0pt, [$s(t)$ (V)])
    #place(top + left, dx: x0, dy: center-y, line(length: w, stroke: axis-rule))
    #place(top + left, dx: x0, dy: center-y - scale-y - 4pt,
      line(end: (0pt, 2 * scale-y + 8pt), stroke: axis-rule))
    #for (name, dy) in (([$+1$], -scale-y), ([0], 0pt), ([$-1$], scale-y)) {
      place(top + left, dx: x0 - 23pt, dy: center-y + dy - 6pt, name)
    }
    #for (j, (nhan, period-count, amplitude, phase)) in khoang.enumerate() {
      let x = x0 + j * step
      place(top + left, dx: x, dy: 6pt, box(width: step, align(center, nhan)))
      let y(index) = (
        center-y - amplitude * scale-y
        * calc.sin((360 * period-count * index / samples) * 1deg + phase)
      )
      for i in range(samples) {
        let y1 = y(i)
        let y2 = y(i + 1)
        place(top + left, dx: x + step * i / samples, dy: y1,
          line(end: (step / samples, y2 - y1), stroke: signal-rule))
      }
    }
    #for (j, label) in moc.enumerate() {
      let x = x0 + j * step
      if j > 0 {
        place(top + left, dx: x, dy: center-y - scale-y - 1pt,
          line(end: (0pt, 2 * scale-y + 5pt), stroke: guide-rule))
      }
      place(top + left, dx: x - 18pt, dy: center-y + scale-y + 6pt,
        box(width: 36pt, align(center, label)))
    }
    #place(top + right, dy: 89pt, [$t$ (ms)])
  ]
})
