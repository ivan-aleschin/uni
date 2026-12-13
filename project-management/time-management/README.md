# Тайм-менеджмент

[Индивидуальная работа в Word](./Алешин-ПИН-41-Тайм-менеджмент.docx) · Алешин Иван Кириллович, ПИН-41.

План на период с 14 декабря 2026 года по 13 января 2027 года.
В первой части я распределил учебные, профессиональные и личные задачи по матрице
Эйзенхауэра. Во второй показал, как использую Kalendaro в составе Almanako
для подготовки к экзаменам и Forgejo для работы над проектами.

## Материалы

- [Задания и требования к оформлению](./Задания.docx)
- [Лекция об управлении временем](./Лекция.pdf) — матрица Эйзенхауэра на слайдах 9–13

## Рисунки для Word

| Страница | Рисунок | Исходник |
| --- | --- | --- |
| 2 | [Матрица Эйзенхауэра](./figures/matrix.png) | [matrix.typ](./figures/matrix.typ) |
| 3 | [Подготовка конспектов к экзаменам](./figures/exam-plan.png) | [exam-plan.typ](./figures/exam-plan.typ) |

Как на слайдах 10–12, в матрице срочные дела расположены слева, важные — сверху.
Номера в квадрантах совпадают с номерами в исходном списке. Даты в столбце
«Мой срок» показывают, когда я планирую закончить каждую задачу.

Для пересборки рисунков в окружении репозитория выполните из папки работы

```bash
typst compile --ppi 300 figures/matrix.typ figures/matrix.png
typst compile --ppi 300 figures/exam-plan.typ figures/exam-plan.png
```

Оба PNG встроены в документ. После правок исходников замените рисунки в Word,
сохранив ширину 16,93 см и пропорции.

## Задачи в Forgejo

| Проект | Что вошло в план |
| --- | --- |
| Iskra | [Отключение гарнитуры в Linux](https://git.aleschin.ru/ivan-aleschin/iskra/issues/2412) и [ответ на звонок в Android](https://git.aleschin.ru/ivan-aleschin/iskra/issues/2414) по итогам [проверки звонков](https://git.aleschin.ru/ivan-aleschin/iskra/pulls/2420). |
| Almanako | [Задачи при отказе от цели в Kalendaro](https://git.aleschin.ru/ivan-aleschin/almanako/issues/624) и [проверка выбора аудиовыхода в Tutorejo](https://git.aleschin.ru/ivan-aleschin/almanako/pulls/625). |
| nixos-dotfiles | [Разбор голосовых команд, которые не понял «Рафаил»](https://git.aleschin.ru/ivan-aleschin/nixos-dotfiles/issues/65). |
