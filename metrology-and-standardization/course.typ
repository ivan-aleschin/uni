// Общая шапка двух работ ПИН-41.
#let report(title, subtitle: none, body) = {
  let author = "Алешин Иван Кириллович"
  set document(date: none, title: if subtitle == none { title } else { title + ". " + subtitle }, author: author)
  set page(paper: "a4", margin: 20mm, numbering: "1")
  set text(lang: "ru", font: "Libertinus Serif", size: 12pt)
  set par(justify: true, leading: 0.62em)
  set table(
    stroke: (x, y) => (bottom: if y == 0 { 0.7pt } else { 0.35pt + luma(180) }),
    fill: (_, y) => if y == 0 { luma(241) },
    inset: (x: 5pt, y: 4pt),
    align: center + horizon,
  )
  show heading: set text(size: 13pt)
  show heading: set block(above: 1.15em, below: 0.7em)
  align(center)[
    #text(size: 16pt, weight: "bold", title)
    #if subtitle != none { linebreak(); text(size: 13pt, weight: "bold", subtitle) }
  ]
  block[
    #set par(justify: false)
    Дисциплина: «Основы метрологии и стандартизации» \
    Выполнил: #author, группа ПИН-41 \
    Вариант: 1
  ]
  body
}
