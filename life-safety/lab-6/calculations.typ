#import "../notes-style.typ": *
#import "data.typ": *
#show: prep.with(num:6, title:"Виброзащита · подстановки для всех 80 точек")
#set text(size:9pt)
#set par(leading:0.35em,spacing:0.4em)
#let calc-row(g,m,values,i) = {
  let (a,b,k,d,r) = values.map(v=>v.at(i))
  let f = freq.at(i)
  let (x,y) = (fmt(a,digits:1),fmt(b,digits:1))
  let star = marked.any(z=>z.slice(0,3) == (g,m,f))
  (
    [#f#if star [*†*]],
    $ frac(a_1,a_2) = frac(#x,#y) approx #fmt(k,digits:3) $,
    if a>0 {$ 20 lg frac(a_2,a_1) = 20 lg frac(#y,#x) approx #fmt(d) $}
    else {$ 20 lg frac(a_2,a_1) = 20 lg frac(#y,#x) quad "—" $},
    if a>0 {$ sqrt(1+frac(a_2,a_1)) = sqrt(1+frac(#y,#x)) approx #fmt(r) $}
    else {$ sqrt(1+frac(a_2,a_1)) = sqrt(1+frac(#y,#x)) quad "—" $},
  )
}
#for (g,start,stop) in ((0,0,3),(1,0,3),(2,0,2),(2,2,4)) {
  if g!=0 {pagebreak()}
  heading[Таблица #(g+2). #groups.at(g)]
  [В каждой дроби $a_1$ — ускорение объекта, $a_2$ — источника (м/с²). † — исправленное число прочитано как 1,0 (в табл. 2 это $a_1$, в табл. 3 — $a_2$). При $a_1=0$ деление на ноль невозможно, тире означает отсутствие результата.]
  for (m,values) in results(g).slice(start,stop) {
    heading(level:2, if m == 0 [Без добавочного груза] else [Груз #m г])
    table(columns:(11mm,38mm,62mm,1fr),align:center+horizon, rows:(6.5mm,)+(8.0mm,)*8,
      inset:(x:0.2mm,y:0.35mm),stroke:0.45pt+rule,
      fill:(x,y)=>if y==0 {ink} else if x==0 {pale},
      ..([$f$, Гц],[КП],[$Delta L = 20 lg (1/"КП")$, дБ],[$r = omega/omega_0 = sqrt(1+1/"КП")$]).map(h=>text(fill:white,h)),
      ..range(8).map(i=>calc-row(g,m,values,i)).join())
  }
}
