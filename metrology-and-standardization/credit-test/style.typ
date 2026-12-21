// Карточка хранит и номер страницы в общем PDF лекций.
#let q(n, title, pages, body) = (n: n, title: title, pages: pages, body: body)
#let ink = rgb("#123450")
#let teal = rgb("#00635e")
#let pale = rgb("#eaf3f1")
#let warm = rgb("#914315")
#let small(body) = text(font: "Libertinus Serif", size: 10pt, body)
#let example(body) = block(width: 100%, fill: pale, stroke: (left: 2pt + teal),
  inset: (x: 8pt, y: 5pt), body)
#let tab(cols, ..cells) = block(width: 100%)[
  #set text(size: 11.5pt)
  #table(columns: cols, stroke: (_, y) => (bottom: 0.45pt + rgb("#b2c4cd")),
    fill: (_, y) => if y == 0 { rgb("#e6edf2") },
    inset: (x: 5pt, y: 4.5pt), ..cells)
]
#let flow(..steps) = block(width: 100%)[
  #set text(size: 10.5pt, fill: ink, weight: "semibold")
  #let nodes = steps.pos()
  #grid(columns: (1fr, 15pt) * (nodes.len() - 1) + (1fr,),
    align: center + horizon, ..nodes.map(it => block(width: 100%, fill: rgb("#e6edf2"),
      inset: 5pt, radius: 3pt, align(center, it))).intersperse([→]))
]
// Ось со штрихами в позициях от 0 до 100. Подписи могут быть над и под осью.
#let axis(ticks, bands: (), unit: []) = block(width: 100%, height: 54pt, inset: (x: 35pt))[
  #set text(size: 10pt)
  #for (a,b,c) in bands {
    place(top+left, dx: a * 1%, dy: 20pt, rect(width: (b - a) * 1%, height: 12pt, fill: c))
  }
  #place(top+left, dy: 26pt, line(length: 100%, stroke: 0.8pt + ink))
  #for (pos, title, above, color) in ticks {
    place(top+left, dx: pos * 1%, dy: 16pt, line(end: (0pt, 20pt), stroke: 1.4pt + color))
    place(top+left, dx: pos * 1% - 35pt, dy: if above {0pt} else {38pt},
      box(width: 70pt, align(center, text(fill: color, weight: "bold", title))))
  }
  #place(top+left, dx: 100% + 6pt, dy: 19pt, unit)
]

// Высота поля обозначает допуск, положение относительно нуля — отклонение.
#let fit(title, shaft, note) = block(width: 100%, height: 101pt)[
  #set text(size: 10.5pt)
  #align(center, strong(title))
  #place(top+left, dy: 61pt, line(length: 100%, stroke: (paint: ink, thickness: 0.6pt, dash: "dashed")))
  #place(top+left, dy: 48pt)[0]
  #for (x,y,h,c,name) in ((15%,36pt,25pt,teal,[Отв.]),(55%,shaft,19pt,warm,[Вал])) {
    place(top+left, dx: x, dy: y, rect(width: 37%, height: h, fill: c.lighten(85%), stroke: 0.8pt + c,
      inset: 0pt, align(center+horizon, name)))
  }
  #place(bottom+center, note)
]

// Распределение в координатах z = (x − μ) / σ. Заливка от −σ до +σ.
#let bell = block(height: 60pt, width: 100%)[
  #let point(z) = ((z + 3) * 36pt, 42pt - 38pt * calc.exp(-z*z/2))
  #let arc(a, b) = range(a, b+1).map(i => point(i/20))
  #place(top+left, dx: 8pt, polygon(fill: rgb("#c6e1de"), (72pt,42pt), ..arc(-20,20), (144pt,42pt)))
  #place(top+left, dx: 8pt, polygon(fill: none, stroke: 1pt + teal, ..arc(-60,60)))
  #place(top+left, dx: 8pt, dy: 42pt, line(length: 216pt, stroke: 0.6pt + ink))
  #for i in range(-2,3) {
    place(top+left, dx: 116pt + i*36pt, dy: 39pt, line(end: (0pt,6pt), stroke: 0.6pt + ink))
    place(top+left, dx: 99pt + i*36pt, dy: 48pt,
      box(width: 34pt, align(center, small(([$mu - 2 sigma$],[$mu - sigma$],[$mu$],[$mu + sigma$],[$mu + 2 sigma$]).at(i+2)))))
  }
  #place(top+left, dx: 245pt, dy: 8pt, box(width: 46%)[#small[*Нормальное распределение.* В закрашенном интервале от $mu - sigma$ до $mu + sigma$ лежат примерно 68 % значений. В пределах двух $sigma$ — около 95 %.]])
]

// Прямая МНК и отклонения точек. Масштаб по вертикали — 5 пт на Ом.
#let regression = block(width: 100%, height: 74pt)[
  #set text(size: 10pt)
  #place(top+left, dx: 35pt, dy: 4pt, line(end: (0pt, 51pt), stroke: 0.6pt + ink))
  #place(top+left, dx: 35pt, dy: 55pt, line(length: 190pt, stroke: 0.6pt + ink))
  #place(top+left, dx: 35pt, dy: 50pt, line(end: (180pt,-40pt), stroke: 1.3pt + teal))
  #for (i,offset) in (1,-2,1).enumerate() {
    let x = 35pt + 90pt*i
    let y = 50pt - 20pt*i
    place(top+left, dx: x, dy: y, line(end: (0pt,-5pt*offset), stroke: 1.2pt + warm))
    place(top+left, dx: x - 2.7pt, dy: y - 5pt*offset - 2.7pt, circle(radius: 2.7pt, fill: warm))
    place(top+left, dx: x - 4pt, dy: 60pt, [#(10*i)])
    place(top+left, dx: 11pt, dy: y - 5pt, [#(100+4*i)])
  }
  #place(top+left, dx: 230pt, dy: 60pt)[°C]
  #place(top+left, dx: 250pt, dy: 7pt, box(width: 46%)[*Сопротивление, Ом.* Точки — отсчёты, линия — расчёт. В середине 102 Ом вместо 104 Ом. Остаток −2 Ом показан вертикальным отрезком.])
]
