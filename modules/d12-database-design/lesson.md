# Design a database and use it safely

## One wide table, and its problems

Somebody at Sunrise Hostels built one big table. Each ticket row also holds the name, the city and the phone number of the hostel. Lotus got a new phone number last week. Now some rows have the old number, and some have the new one.

:::interactive{type="picture" id="copied-phone"}
:::

You saw that every copy is a chance to be wrong. Good design keeps each fact in one place.

## Find the things and their relations

Listen to the words of the client. The nouns become tables: hostel, ticket, worker. Then ask how they belong together.

- One hostel has many tickets. The ticket gets a `hostel_id`. This is called **one-to-many**.
- One worker helps with many tickets, and one ticket can need many workers. This is called **many-to-many**. It needs a small table in the middle.

```mermaid
flowchart LR
    H["hostels"] -->|"one has many"| T["tickets"]
    T -->|"one has many"| V["visits"]
    W["workers"] -->|"one has many"| V
```

The diagram shows that `visits` stands between tickets and workers. Each visit joins one ticket with one worker.

:::interactive{type="check" id="one-or-many"}
:::

## Rules that the database keeps

People make mistakes, and programs do too. A **constraint** is a rule in the table itself. The database refuses every row that breaks it.

- `NOT NULL`: the value must be there.
- `UNIQUE`: no two rows may have the same value.
- `CHECK (hours >= 0)`: the test must be true.
- `REFERENCES hostels (id)`: this hostel must exist.

```python
import sqlite3
db = sqlite3.connect(":memory:")
db.execute("CREATE TABLE rooms (number INTEGER UNIQUE, beds INTEGER CHECK (beds > 0))")
db.execute("INSERT INTO rooms VALUES (12, 2)")
try:
    db.execute("INSERT INTO rooms VALUES (12, 3)")
except sqlite3.IntegrityError as e:
    print(e)
```

Change the second room to 13 with 0 beds, and read the new message.

## Python talks to the database

`sqlite3` is a part of Python. `connect` opens the database file, `execute` runs one command, and `fetchall` gives you the rows. `INSERT` adds a row, `UPDATE` changes rows, and `DELETE` removes them.

An `UPDATE` without `WHERE` changes all rows. This is a famous accident, so write the `WHERE` part first.

:::interactive{type="scene" id="python-and-db"}
:::

`commit` makes your changes permanent. Without it, they are gone when the program ends.

## Never glue input into SQL

A student types a name into a search box. If you put this text directly into the SQL text, the student can write SQL too. This attack is called **SQL injection**.

:::interactive{type="picture" id="injection"}
:::

```python trace
name = "x' OR '1'='1"
sql = f"SELECT * FROM t WHERE name = '{name}'"
print(sql)
```

The quote inside the name closed the text too early. The cure is a **placeholder**: write `?` in the SQL, and give the values separately. The database then treats them only as data, and never as a command.

```python
import sqlite3
db = sqlite3.connect(":memory:")
db.execute("CREATE TABLE t (name TEXT)")
db.execute("INSERT INTO t VALUES (?)", ("O'Neil",))
print(db.execute("SELECT * FROM t WHERE name = ?", ("O'Neil",)).fetchall())
```

## All or nothing

Sometimes two changes belong together. A ticket is closed, and its cost is written down. If the power fails between them, the data is wrong. A **transaction** keeps them together: either both happen, or none.

In Python, `with db:` starts a transaction. It commits at the end, and after an error it takes everything back.

:::interactive{type="sort" id="design-choices"}
:::

## What you know now

- Each fact stands in one place, and keys connect the tables.
- Constraints stop wrong data at the door.
- Values go through `?`, and changes that belong together go into one transaction.

:::interactive{type="check" id="which-quote"}
:::
