## A default value, and rows as dictionaries

The table can fill in a value that you do not give.

```python
import sqlite3

db = sqlite3.connect(":memory:")
db.row_factory = sqlite3.Row
db.execute("CREATE TABLE IF NOT EXISTS books (id INTEGER PRIMARY KEY, title TEXT, copies INTEGER DEFAULT 1)")
cursor = db.execute("INSERT INTO books (title) VALUES (?)", ("Atlas",))
print("new id:", cursor.lastrowid)
for row in db.execute("SELECT * FROM books"):
    print(dict(row))
```

You gave only the title. The database added the id and the number of copies.
