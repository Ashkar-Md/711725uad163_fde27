## Change the row that is already there

An upsert needs a column without doubles.

```python
import sqlite3

db = sqlite3.connect(":memory:")
db.execute("CREATE TABLE prices (item TEXT PRIMARY KEY, price INTEGER)")
command = """
INSERT INTO prices (item, price) VALUES (?, ?)
ON CONFLICT (item) DO UPDATE SET price = excluded.price
"""
db.execute(command, ("rice", 50))
db.execute(command, ("rice", 55))
print(db.execute("SELECT * FROM prices").fetchall())
```

There is only one row, and it has the new price.
