#import "style.typ": *
#import "01-quality.typ" as quality
#import "02-measurement.typ" as measurement
#import "03-scales.typ" as scales
#import "04-errors.typ" as errors
#import "05-processing.typ" as processing
#import "06-instruments.typ" as instruments
#import "07-regulation.typ" as regulation
#import "08-standards.typ" as standards
#import "09-fits.typ" as fits
#import "10-certification.typ" as certification

#let sections = (
  ("Качество и техническое регулирование", quality.answers),
  ("Измерения и метрология", measurement.answers),
  ("Единицы и шкалы", scales.answers),
  ("Погрешность и неопределённость", errors.answers),
  ("Обработка результатов", processing.answers),
  ("Средства измерений и эталоны", instruments.answers),
  ("Государственное регулирование", regulation.answers),
  ("Стандартизация", standards.answers),
  ("Допуски и посадки", fits.answers),
  ("Подтверждение соответствия", certification.answers),
)
#let all = sections.map(section => section.last().map(it => it + (section: section.first(),))).flatten().sorted(key: it => it.n)
#assert.eq(all.map(it => it.n), range(1,70))
#let full = (25,26,27,54,55,58,63,64,69)
#set document(title: "Метрология, стандартизация и сертификация · 69 вопросов", date: none)
#set page(paper: "a4", margin: (x: 18mm, top: 19mm, bottom: 18mm),
  header: context if counter(page).get().first() > 1 {
    small(text(fill: teal)[#link(<contents>)[← К оглавлению] #h(1fr) МИЭТ  /  Метрология, стандартизация и сертификация])
    line(length: 100%, stroke: 0.55pt + teal)
  },
  footer: context small(text(fill: ink)[МСиС   /   Подготовка к зачёту #h(1fr) #counter(page).display("1 / 1", both: true)]))
#set text(lang: "ru", font: "Libertinus Serif", size: 13pt, fill: rgb("#162b37"))
#set par(leading: 0.59em)
#set block(spacing: 0.54em)
#set list(indent: 4pt, body-indent: 6pt, spacing: 3pt)
#set enum(indent: 4pt, body-indent: 5pt, spacing: 3pt)
#show strong: set text(fill: ink)
#show math.equation.where(block: true): set block(spacing: 6pt)

#text(size: 11pt, fill: teal, weight: "bold")[МИЭТ    /    69 ВОПРОСОВ К ЗАЧЁТУ] <contents>
#v(3pt)
#text(size: 21pt, weight: "bold", fill: ink)[Метрология, стандартизация и сертификация]
#v(3pt)
#small[Нажми на вопрос для перехода. В заголовках ответов указаны страницы файла «Лекции 1–16».]
#v(6pt)
#let toc(items) = {
  set text(size: 11pt)
  set par(leading: 3pt)
  for (idx, it) in items.enumerate() {
    if idx == 0 or it.section != items.at(idx - 1).section {
      block(above: 9pt, below: 4pt, text(size: 11.5pt, fill: teal, weight: "bold",
        if it.n == 69 { [Выбор подхода к оценке точности] } else { it.section }))
    }
    let dest = label("q" + str(it.n))
    block(width: 100%, above: 5pt, below: 5pt,
      link(dest, grid(columns: (19pt,1fr,16pt), text(fill: teal, weight: "bold", str(it.n)),
        it.title, align(right, context counter(page).at(dest).first()))))
  }
}
#grid(columns: (1fr,1fr), gutter: 15pt, toc(all.slice(0,36)), toc(all.slice(36)))
#v(8pt)
#example[#small[*Проверка перед зачётом.* Объясни, откуда взялась формула, назови единицы и при каких условиях её можно применять. Затем закрой пример и попробуй сделать вывод по числам.]]

#let answer(it, height) = {
  let body = [
    #small(text(fill: teal, weight: "bold")[#it.section #h(1fr) Лекции · #it.pages])
    #v(3pt)
    #heading(level: 1)[#it.n. #it.title]#label("q" + str(it.n))
    #it.body
  ]
  show heading: set text(size: 15.5pt, fill: ink)
  show heading: set block(above: 4pt, below: 10pt)
  context {
    let used = measure(block(width: 174mm, body)).height
    assert(used <= height, message: "Вопрос " + str(it.n) + " вышел за пределы блока на " + repr(used - height))
    block(height: height, width: 100%, above: 0pt, below: 0pt, body)
  }
}
#let i = 0
#while i < all.len() {
  pagebreak()
  if all.at(i).n in full {
    answer(all.at(i), 258mm)
    i += 1
  } else {
    assert(not (all.at(i+1).n in full))
    answer(all.at(i), 126mm)
    block(height: 7mm, above: 0pt, below: 0pt, line(length: 100%, stroke: 0.6pt + rgb("#a4b9c5")))
    answer(all.at(i+1), 126mm)
    i += 2
  }
}

// Метки и фактические номера страниц для проверки после перевёрстки.
#context {
  let answers = query(heading)
  let positions = answers.map(h => (str(h.label), h.location().page()))
  [#metadata((pages: counter(page).final().first(), answers: positions)) <positions>]
}
