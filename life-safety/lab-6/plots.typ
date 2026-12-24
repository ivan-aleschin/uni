#import "../notes-style.typ": *
#import "data.typ": *
#let colors = (rgb("697482"),rgb("03689d"),rgb("bb4d10"),rgb("087660"))
#let masses = (0,24,52,82)
#let mark(i) = {
  let col = colors.at(i)
  if i == 0 {circle(radius:0.98mm,stroke:0.45pt+col,fill:white)}
  else if i == 1 {circle(radius:0.98mm,fill:col)}
  else if i == 2 {square(size:1.9mm,fill:col)}
  else {rotate(45deg,square(size:1.65mm,fill:col))}
}
#let legend = align(center,stack(dir:ltr,spacing:4mm,..masses.enumerate().map(((i,m))=>
  box[#mark(i) #h(1mm) #if m==0 [без груза] else [#m г]])))
// В левой и правой колонках одинаковая ось частот. Для нулевого
// ускорения логарифм не определён, отрезок через пропуск не проводим.
#let plot(g,kind) = {
  let ratio = kind == 4
  let db = kind == 3
  let width = if ratio {80mm} else {72mm}
  let height = if ratio {41mm} else {38mm}
  let x(v) = if ratio {(v - 1.2) / 1.8 * width} else {(v - 22) / 10 * width}
  let y(v) = if db {(18 - v) / 21 * height} else {(1.5 - v) / 1.5 * height}
  let ticks = if ratio {(1.2,1.5,1.8,2.1,2.4,2.7,3.0)} else {freq}
  let yticks = if db {(-3,0,3,6,9,12,15,18)} else {(0,0.25,0.5,0.75,1,1.25,1.5)}
  let label(u,v,s) = place(top+left,dx:u - 5mm,dy:v - 2mm,box(width:10mm,height:4mm,align(center+horizon,text(size:8pt,s))))
  let seg(a,b,c,d,st) = place(top+left,line(start:(a,b),end:(c,d),stroke:st))
  let point(u,v,i) = place(top+left,dx:u - 1.5mm,dy:v - 1.5mm,box(width:3mm,height:3mm,align(center+horizon,mark(i))))
  block(width:width+12mm,height:height+7mm,inset:(left:9mm,top:1mm),{
    for t in ticks {
      seg(x(t),0pt,x(t),height,0.35pt+rule)
      label(x(t),height+3mm,str(t).replace(".",","))
    }
    for t in yticks {
      let ref = if db {0} else {1}
      seg(0pt,y(t),width,y(t),if t==ref {0.85pt+ink} else {0.35pt+rule})
      label(-5mm,y(t),str(t).replace(".",","))
    }
    if ratio {
      for i in range(72) {
        let v = 1.3 + i * (1.7/72)
        let w = v + 1.7/72
        seg(x(v),y(1/(v*v - 1)),x(w),y(1/(w*w - 1)),0.9pt+ink)
      }
    }
    for idx in (if ratio {range(3)} else {(g,)}) {
      for (m,values) in results(idx) {
        let j = masses.position(a=>a==m)
        let xx = if ratio {values.at(4)} else {freq}
        let yy = values.at(if db {3} else {2})
        for i in range(freq.len()) {
          if xx.at(i)==none or yy.at(i)==none {continue}
          let (u,v) = (x(xx.at(i)),y(yy.at(i)))
          if not ratio and i>0 and yy.at(i - 1)!=none {
            seg(x(xx.at(i - 1)),y(yy.at(i - 1)),u,v,1pt+colors.at(j))
          }
          point(u,v,j)
        }
      }
    }
  })
}
