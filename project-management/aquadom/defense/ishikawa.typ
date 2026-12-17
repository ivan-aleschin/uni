// При 180 dpi рисунок имеет размер 3400 × 1840, как в приложении к реестру.
#set page(width: 1360pt, height: 736pt, margin: 0pt, fill: white)
#let ink = rgb("#0a2142")
#let blue = rgb("#124adb")
#let teal = rgb("#00756f")
#set text(font: ("Liberation Sans", "DejaVu Sans"), lang: "ru", fill: ink, size: 23pt, hyphenate: false)
#set par(leading: 0.35em)

#let put(x, y, body) = place(top + left, dx: x * 1pt, dy: y * 1pt, body)
#let arrow(x, y, dx, dy, color, weight) = {
  let angle = calc.atan2(dx, dy)
  put(x, y, line(end: (dx * 1pt, dy * 1pt), stroke: weight * 1pt + color))
  put(x + dx, y + dy, rotate(angle, origin: top + left, polygon(
    fill: color, (0pt, 0pt), (-14pt, -6pt), (-14pt, 6pt),
  )))
}

#let branch(x, side, color, name, outer, inner) = {
  let spine = 365
  let end = spine + side * 197
  put(x, if side < 0 {end - 56} else {end}, block(
    width: 430pt, height: 56pt, radius: 9pt, fill: color,
    align(center + horizon, text(fill: white, size: 27pt, weight: "bold", name)),
  ))
  arrow(x + 346, end, 110, -side * 194, color, 4)
  let gaps = if side < 0 { (121, 37) } else { (161, 80) }
  for (distance, label) in gaps.zip((outer, inner)) {
    let y = spine + side * distance
    let width = 456 - (distance - 3) * 110 / 194
    arrow(x, y, width, 0, color, 2)
    put(x + 2, y - 64, block(width: (width - 46) * 1pt, height: 55pt, align(bottom, label)))
  }
}

#put(8, 24, text(size: 36pt, weight: "bold")[АкваДом / Качество онлайн-оплаты])
#put(9, 72, text(size: 21pt, fill: rgb("#425574"))[Диаграмма Ишикавы · Возможные причины неверного статуса платежа (риск № 8)])
#arrow(8, 365, 1018, 0, ink, 5)
#branch(8, -1, blue, "Обмен с банком",
  [Связь прервалась до получения ответа банка],
  [После обрыва связи сервер не запросил итог операции])
#branch(508, -1, teal, "Обработка ответа",
  [Сервер принял код отказа за одобрение платежа],
  [Сервер заменил итоговый статус более ранним ответом])
#branch(8, 1, teal, "Привязка платежа к заказу",
  [Сервер перепутал номера двух заказов],
  [Сервер взял статус предыдущей попытки оплаты])
#branch(508, 1, blue, "Мобильное приложение",
  [Приложение использовало устаревшие данные из кэша],
  [Приложение не запросило статус после оплаты])

#put(1030, 237, block(width: 322pt, height: 256pt, radius: 16pt, fill: ink,
  align(center + horizon)[
    #text(fill: rgb("#7aeee1"), size: 20pt, weight: "bold", tracking: 1.4pt)[ДЕФЕКТ]
    #v(10pt)
    #text(fill: white, size: 29pt, weight: "bold")[Статус платежа\ в приложении\ не совпадает\ с ответом банка]
  ],
))
#put(8, 655, block(width: 1344pt, height: 68pt, radius: 10pt, fill: rgb("#eaf3ff"),
  align(center + horizon)[На iOS и Android *статус тестового платежа* должен совпадать с ответом банка по той же операции.],
))
