"""Обновить только рисунок в документе кейса 4, сохранив разметку Word."""

from pathlib import Path
from tempfile import TemporaryDirectory
from zipfile import ZipFile

folder = Path(__file__).resolve().parents[1]
document = folder / "04-Ответ-Реестр-рисков.docx"
chart = (folder / "04-Рисунок-Диаграмма-Ишикавы-АкваДом.png").read_bytes()
resource = "word/media/chart.png"

with TemporaryDirectory(dir=folder) as temp:
    updated = Path(temp) / document.name
    with ZipFile(document) as source:
        if source.read(resource) == chart:
            raise SystemExit(0)
        with ZipFile(updated, "w") as target:
            for entry in source.infolist():
                data = chart if entry.filename == resource else source.read(entry)
                target.writestr(entry, data)
    updated.replace(document)
