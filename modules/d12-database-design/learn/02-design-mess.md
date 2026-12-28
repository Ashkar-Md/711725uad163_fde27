## A rule for a pair of values

`UNIQUE` can protect a pair. Then each value may repeat, but the same pair may not.

```python
import sqlite3

db = sqlite3.connect(":memory:")
db.execute("CREATE TABLE votes (person TEXT, day TEXT, UNIQUE (person, day))")
db.execute("INSERT INTO votes VALUES ('Asha', 'Monday')")
db.execute("INSERT INTO votes VALUES ('Asha', 'Tuesday')")
try:
    db.execute("INSERT INTO votes VALUES ('Asha', 'Monday')")
except sqlite3.IntegrityError as e:
    print(e)
```

Asha may vote on each day, but only once per day.
