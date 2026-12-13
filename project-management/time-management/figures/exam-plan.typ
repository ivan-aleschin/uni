// Сроки подготовки двух конспектов и резерв до общей даты в календаре.
#set page(width: 170mm, height: auto, margin: (x: 0pt, y: 4pt), fill: white)
#let ink = rgb("#18364b")
#let teal = rgb("#086662")
#let ochre = rgb("#983c1e")
#set text(font: ("Liberation Sans", "Libertinus Serif"), size: 12pt, lang: "ru", hyphenate: false, fill: ink)
#set par(leading: 3pt)
#let dates = ("23 декабря", "26 декабря", "27 декабря")
#let steps = ([Конспект \ по компиляторам], [Конспект по управлению \ качеством ПО], [Резерв на проверку \ двух конспектов])
#let colors = (teal, teal, ochre)
#grid(
  columns: (1fr, 1fr, 1fr), align: center + horizon, row-gutter: 5pt,
  ..dates.enumerate().map(((i, date)) => text(size: 13pt, weight: "bold", fill: colors.at(i), date)),
  ..range(3).map(i => grid(
    columns: (1fr, auto, 1fr), align: center + horizon,
    if i > 0 { line(length: 100%, stroke: 1.4pt + rgb("#90a9ae")) },
    circle(radius: 5pt, fill: colors.at(i)),
    if i < 2 { line(length: 100%, stroke: 1.4pt + rgb("#90a9ae")) },
  )),
  ..steps,
)
