// Общее оформление подготовки к лабораторным работам.
#let ink = rgb("162e45")
#let accent = rgb("006957")
#let pale = rgb("e7f4ef")
#let rule = rgb("9cabb7")
#let prep(num: 0, title: "", body) = {
  set document(title: "БЖД • ЛР № " + str(num) + " • " + title, author: "БЖД")
  set page(paper: "a4", margin: (x: 16mm, top: 19mm, bottom: 17mm),
    header: [
      #set text(size: 9pt, fill: accent, weight:"bold")
      БЖД    /    ПРАКТИКУМ 2024 #h(1fr) ЛАБОРАТОРНАЯ РАБОТА    /    № #num
      #v(-1mm)
      #line(length: 100%,stroke: 1pt+accent)
    ],
    footer: context text(size: 8.5pt, fill: ink)[БЖД   /   ЛР № #num   •   Работай с разрешения и в присутствии преподавателя.#h(1fr)#counter(page).display("1 / 1", both: true)])
  set text(font: "Liberation Sans", size: 11pt, fill: ink, lang: "ru")
  set par(leading: 0.53em, spacing: 0.77em)
  set enum(indent: 0pt, body-indent: 0.55em, spacing: 0.53em)
  set list(spacing: 0.53em)
  show heading.where(level:1): it => block(above: 4mm, below: 2mm, text(fill: accent, size: 14pt, weight: "bold", it.body))
  show heading.where(level:2): it => block(above: 3mm, below: 1.7mm, text(fill: ink,size: 11.5pt, weight: "bold", it.body))
  show math.equation.where(block:true): set block(above:0.6em,below:0.6em)
  block(above:0pt,below:3mm,text(size:19pt,weight:"bold",title))
  body
}
#let tip(body) = block(width: 100%, inset: 3mm, fill: pale, stroke: (left: 2pt+accent),body)
#let qa(n,q,a) = block(breakable:false,above: 2.4mm,below: 2.4mm,
  grid(columns:(7mm,1fr),gutter:1mm,text(fill:accent,weight:"bold")[#n.],[#strong(q) #a]))
#let form(headers, data, widths: none, ht: 8mm, fs: 10pt) = {
  set text(size: fs)
  table(columns: if widths == none {(1fr,) * headers.len()} else {widths},
    rows: (auto,) + (ht,) * data.len(),
    stroke: 0.45pt+rule, inset: (x: 1mm,y: 1.4mm),
    align: (x,y)=> if x==0 {left+horizon} else {center+horizon},
    fill: (x,y)=> if y==0 {ink} else if x==0 {rgb("eff3f6")},
    ..headers.map(s=>text(fill:white, weight:"bold",s)),
    ..data.map(row=> row + ([],)*(headers.len()-row.len())).flatten())
}
