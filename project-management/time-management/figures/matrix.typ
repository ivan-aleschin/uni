// Матрица для страницы A4 с полями по 2 см. Номера взяты из исходного списка.
#set page(width: 170mm, height: auto, margin: 0pt, fill: white)
#let ink = rgb("#18364b")
#let urgent = rgb("#983c1e")
#let planned = rgb("#075e5c")
#let delegate = rgb("#295993")
#let reduce = rgb("#62437c")
#set text(font: ("Liberation Sans", "Libertinus Serif"), size: 12pt, lang: "ru", hyphenate: false, fill: ink)
#set par(leading: 3pt)
#let axis(label, vertical: false) = grid.cell(
  fill: ink, align: center + horizon, inset: 5pt,
  text(weight: "bold", fill: white, size: 12pt,
    if vertical { rotate(-90deg, reflow: true, label) } else { label }),
)
#let heading(number, title, color) = text(weight: "bold", size: 14pt, fill: color)[#number. #title]
#let quadrant(number, title, color, background, tasks) = grid.cell(fill: background)[
  #heading(number, title, color)
  #v(1pt)
  #grid(
    columns: (auto, 1fr), column-gutter: 7pt, row-gutter: 8pt,
    align: (right, left),
    ..tasks.map(t => (text(weight: "bold", fill: color, t.first()), t.last())).flatten(),
  )
]
#grid(
  columns: (29pt, 1fr, 1fr), rows: (30pt, auto, auto),
  gutter: 2pt, inset: (x: 10pt, y: 10pt), align: top + left,
  [], axis[Срочно], axis[Несрочно],
  axis(vertical: true)[Важно],
  quadrant("I", "Сделать", urgent, rgb("#ffede2"), (
    ("4", "Два теста по правоведению"),
    ("5", "Тест по экономике"),
    ("6", "Презентация по экономике"),
    ("7", "Конспект по философии"),
    ("8", "Конспект по БЖД"),
  )),
  quadrant("II", "Запланировать", planned, rgb("#e0f3ef"), (
    ("12, 9", "Гарнитура в Tutorejo и Iskra"),
    ("1, 2", "Конспекты к экзаменам"),
    ("13", "Команды для «Рафаила»"),
    ("10", "Отказ при звонке в Iskra"),
    ("21", "Редакторы задач Almanako"),
    ("3", "Презентация по практике"),
    ("14", "Глава книги о Linux"),
    ("11", "Задачи при отказе от цели"),
  )),
  axis(vertical: true)[Неважно],
  quadrant("III", "Делегировать", delegate, rgb("#e8eff9"), (
    ("15", "Проверка Iskra на Android"),
    ("16", "Ревью кода Iskra"),
    ("17", "Получение заказа"),
  )),
  quadrant("IV", "Сократить", reduce, rgb("#f0eaf6"), (
    ("18", "Оформление NixOS"),
    ("19", "Новый редактор кода"),
    ("20", "Вид карточек в Almanako"),
  )),
)
