#let title = "Падение золотого юаня"
#let titles = (
  title, "Когда началась гиперинфляция?", "Откуда взялся дефицит бюджета",
  "Что обещал золотой юань", "Сколько денег выпустили", "Почему опустели прилавки",
  "Купюра в полмиллиона юаней", "Что осталось от сбережений", "Как сократили зависимость от эмиссии",
  "Когда цены перестали расти", "Две денежные системы", "Выручка и объём поставок TSMC",
  "Что остановило рост цен",
)
#let paper = rgb("#faf8f1")
#let ink = rgb("#102e30")
#let teal = rgb("#006f67")
#let red = rgb("#b33d26")
#let gold = rgb("#edbb69")
#let dim = rgb("#4c6564")
#let pale = rgb("#d5dfd9")
#let sans = ("Liberation Sans", "DejaVu Sans")
#let serif = ("Libertinus Serif", "DejaVu Serif")
#let num(n) = if n < 10 {"0"+str(n)} else {str(n)}
#let un = "https://www.un.org/en/development/desa/policy/wess/wess_archive/searchable_archive/1950_WESS_Full.pdf#page=71"
#let wu = "https://escholarship.org/content/qt7c69d6c8/qt7c69d6c8_noSplash_85fbae61dc256205448269598006fd97.pdf#page=93"
#let frus = "https://history.state.gov/historicaldocuments/frus1949v09/d684"
#let limit = "https://history.state.gov/historicaldocuments/frus1948v08/d342"
#let hk = "https://www.cato.org/sites/cato.org/files/2020-07/hanke-world-economics-spring-2020.pdf#page=15"
#let imf = "https://www.elibrary.imf.org/view/journals/001/2002/197/article-A001-en.xml"
#let chow = "https://www.princeton.edu/~gchow/freetochooseinchina.htm"
#let war = "https://history.state.gov/milestones/1945-1952/chinese-rev"
#let tw = "https://museum.cbc.gov.tw/web/en-us/history/introduce/ntd"
#let tsmc = "https://investor.tsmc.com/static/annualReports/2024/english/index.html"
#let amd = "https://www.amd.com/en/products/processors/desktops/ryzen/9000-series/amd-ryzen-9-9950x.html"

#let total = titles.len()
#let cloth-url = "https://commons.wikimedia.org/wiki/File:1948%E5%B9%B4%E4%B8%8A%E6%B5%B7%E5%B8%82%E6%B0%91%E6%8A%A2%E8%B4%AD%E5%B8%83%E5%8C%B9.jpg"
#let market-url = "https://commons.wikimedia.org/wiki/File:1948%E5%B9%B4%E4%B8%8A%E6%B5%B7%E9%BB%91%E5%B8%82%E4%BA%A4%E6%98%93%E5%AF%A6%E5%9C%B0%E6%94%9D%E5%BD%B1.png"
#let gold-url = "https://commons.wikimedia.org/wiki/File:100_Yuan_%28Gold%29%2C_Central_Bank_of_China_%281948%29_01.jpg"
#let big-url = "https://commons.wikimedia.org/wiki/File:500.000_Gold_Yuan_-_General_Issue_%28Shanghai%29_-_Central_Bank_of_China_%281949%29_01.jpg"
#let wafer-url = "https://commons.wikimedia.org/wiki/File:Silicon_wafer.jpg"
