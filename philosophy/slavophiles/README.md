# Славянофилы в русской философии

- [HTML-презентация](index.html) и [PDF-презентация](presentation.pdf). В презентации 28 слайдов для выступления и один с источниками. Для переключения используй стрелки, пробел или кнопки под слайдом. `F` включает полноэкранный режим.
- [Докладный лист](speech.pdf) и [исходник Typst](speech.typ). Время рассчитано на выступление около 16 минут при темпе примерно 105 слов в минуту. В тексте выделены опорные фразы, в скобках даны справки для себя. В шапке есть отсечки для репетиции, после слайда 24 — запасной фрагмент.
- [Подсказки под рукописный лист](cues.pdf) и [исходник Typst](cues.typ). На лицевой стороне — короткие опоры по номерам слайдов. На обороте — имена, даты, термины и запасной пример.

## Сборка

В корне репозитория один раз выполни `direnv allow`. Затем из папки презентации запусти `make`. Без `direnv` та же сборка из корня запускается командой `nix develop -c make -C philosophy/slavophiles`.

Chromium добавлен в Linux-окружение `flake.nix` для печати HTML, Typst уже входил в окружение. `index.html` можно открыть прямо с диска. Все изображения хранятся рядом, в `assets/`.

## Изображения

| Файл | Происхождение |
| --- | --- |
| `moscow.jpg` | Эдуард Гертнер. «Панорама Кремля в Москве», 1839. [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Panorama_vom_Kreml_in_Moskau.jpg) |
| `chaadaev.jpg` | Портрет П. Я. Чаадаева работы Ж. Вивьена, 1820-е. [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Chaadaev_by_J.Viviene2.jpeg) |
| `teleskop.jpg` | Первая страница «Философического письма», журнал «Телескоп», № 15, 1836. [Факсимиле](https://archive.org/details/ch1836/page/275/mode/1up) |
| `peter.jpg` | Портрет Петра I работы Готфрида Кнеллера, 1698. [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Peter_I_by_Kneller.jpg) |
| `khomyakov.jpg` | Автопортрет А. С. Хомякова, 1842. [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:KhomyakovA_AvtoportretABR.jpg) |
| `kireevsky.jpg` | Портрет И. В. Киреевского. [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Kireevsky.jpg) |
| `aksakov.jpg` | Портрет К. С. Аксакова из «Галереи русских писателей», 1901. [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:GRW183_Aksakov.jpg) |
| `samarin.jpg` | Портрет Ю. Ф. Самарина работы И. Н. Крамского, 1878. [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Yuri_Fyodorovich_Samarin_Kramskoi.jpg) |
| `choir.jpg` | Николай Ярошенко. «Хор», 1894. [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Ярошенко_Хор_1894.jpg), [Музей-усадьба Н. А. Ярошенко](https://museumyaroshenko.ru/yubilej-kartiny-n-a-yaroshenko-xor-1894-g.html) |
| `community.jpg` | Сергей Коровин. «На миру», 1893. [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:KorovinS_NaMiru.jpg) |
