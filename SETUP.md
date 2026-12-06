# Подготовка к самостоятельной практике

На занятии показ ведёт спикер. Повторить его можно позже. Нужны Codex с доступом к модели и Python 3 с SQLite. Откройте отдельную свежую копию проекта. Для сравнения отключите память и внешние подключения, ограничьте чтение этой папкой, запись каталогом output/. Инструкции AGENTS.md сами по себе не ограничивают права.

## Проверка снимка

Из корня запустите

```sh
python3 - <<'PY'
import hashlib, pathlib, sqlite3
p = pathlib.Path("data/fitflow.db").resolve()
assert hashlib.sha256(p.read_bytes()).hexdigest() == "b2853b8c1e41f712101daf5df1c9a41a9196e9593baa78b53226ea6aedfc539e"
db = sqlite3.connect(p.as_uri() + "?mode=ro", uri=True)
assert db.execute("pragma quick_check").fetchone() == ("ok",)
for table in ("events", "feedback"):
    print(table, db.execute("select count(*) from " + table).fetchone()[0])
PY
```

Если хеш отличается, получите чистую копию той же версии. При повторе не подмешивайте ответы из предыдущей папки output/.
