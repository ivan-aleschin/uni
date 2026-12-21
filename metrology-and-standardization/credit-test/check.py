"""Сверка списка вопросов в DOCX с нумерацией и вёрсткой в Typst."""

import json
import subprocess
from collections import defaultdict
from xml.etree import ElementTree
from zipfile import ZipFile


with ZipFile("Вопросы.docx") as source:
    document = ElementTree.fromstring(source.read("word/document.xml"))

questions = []
for paragraph in document.findall(".//{*}p"):
    text = "".join(node.text or "" for node in paragraph.findall(".//{*}t")).strip()
    # Номер 39 про формы регулирования набран вручную посреди автосписка.
    if paragraph.find("./{*}pPr/{*}numPr") is not None or text.startswith("39."):
        questions.append(text)

if len(questions) != 69 or not all(questions):
    raise SystemExit("В исходнике ожидалось 69 непустых вопросов")

layout = json.loads(subprocess.check_output([
    "typst", "query", "main.typ", "<positions>", "--field", "value", "--one",
]))
labels = [label for label, page in layout["answers"]]
if labels != [f"q{i}" for i in range(1, len(questions) + 1)]:
    raise SystemExit("Проверь порядок и номера ответов относительно DOCX")

by_page = defaultdict(list)
for label, page in layout["answers"]:
    by_page[page].append(label)

if layout["pages"] != 40 or set(by_page) != set(range(2, 41)):
    raise SystemExit("Ожидались оглавление и 39 страниц с ответами")

for page, group in by_page.items():
    if len(group) not in (1, 2):
        raise SystemExit(f"На странице {page} оказалось {len(group)} ответов")
    if len(group) == 1 and group[0] not in {
        "q25", "q26", "q27", "q54", "q55", "q58", "q63", "q64", "q69",
    }:
        raise SystemExit(f"На странице {page} оставлен только {group[0]}")

print("Проверено 69 вопросов, 40 страниц, 30 пар и 9 отдельных разборов.")
