#import "notes-style.typ": ink, accent, rule
#set document(title:"БЖД • Краткие конспекты для тетради",author:"БЖД")
#set text(font:"Liberation Sans",lang:"ru",size:14pt,fill:ink)
#set par(leading:0.65em,spacing:1em)
#show heading.where(level:1): it => block(above:0pt,below:7mm,text(size:18pt,weight:"bold",fill:accent,it.body))
#show math.equation.where(block:true): set block(above:4mm,below:4mm)
#let labs = (1,2,3,4,5,6,8,9)
#let id = sys.inputs.at("lab",default:"all")
#for n in labs {
  if id != "all" and str(n) != id {continue}
  set page(paper:"a5",margin:(x:13mm,top:21mm,bottom:16mm),
    header:[
      #set text(size:10pt,fill:accent,weight:"bold")
      БЖД    /    ЛАБОРАТОРНАЯ № #n #h(1fr) #context if calc.odd(counter(page).get().first()) [ЛИЦЕВАЯ] else [ОБОРОТ]
      #v(-2mm)
      #line(length:100%,stroke:0.85pt+accent)
    ],footer:[
      #set text(size:9pt,fill:ink)
      #line(length:100%,stroke:0.45pt+rule)
      #v(-2mm)
      В тетрадь  /  № #n #h(1fr) Ход работы и вопросы — в notes.pdf
    ])
  include ("lab-"+str(n)+"/short.typ")
}
