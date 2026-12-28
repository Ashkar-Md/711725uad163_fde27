# Ask a database

## Many people, one truth

Your tickets are in a CSV file. Now three offices want to work with them at the same time. If two people save the same file, one of them loses their work. And with 200,000 tickets, reading the whole file again and again is slow.

A **database** solves both problems. It keeps the data in tables, it lets many programs work at the same time, and it finds single rows quickly.

:::interactive{type="picture" id="find-one-ticket"}
:::

You saw that a list must look at every row, while a sorted index jumps close to the right place.

## Tables, rows and columns

A **table** has columns and rows. Each column has a name and a type, such as TEXT or INTEGER. Each row is one thing, for example one ticket. One column gives every row its own number, and we call it the **primary key**.

The language for questions is **SQL**. A question in SQL is called a **query**. You say what you want, and the database decides how to find it.

:::interactive{type="explore" id="query-parts"}
:::

Capital letters for the SQL words are only a habit, but they make a query easier to read.

## Choose columns and rows

`SELECT` chooses the columns, `FROM` names the table, and `WHERE` keeps only the rows for which the test is true. Text stands in single quotes. SQL uses one equal sign for a comparison.

```sql trace dataset="tickets"
SELECT title, hours
FROM tickets
WHERE hostel = 'Lily'
```

Watch how the rows of the other hostels disappear. After that, only two columns stay.

You can join tests with `AND` and `OR`, as in Python.

## Put the rows in order

A table has no fixed order. If the order matters, you must ask for it with `ORDER BY`. The word `DESC` puts the largest first, and `LIMIT` takes only the first rows.

```sql trace dataset="tickets"
SELECT id, title, hours
FROM tickets
WHERE status = 'open'
ORDER BY hours DESC, id
LIMIT 3
```

The second column after `ORDER BY` decides when two rows are equal. Without it, two equal rows can come in any order.

## The value that is not there

An empty field in a database has the value **NULL**. It means "we do not know". It is not 0, and it is not an empty text.

:::interactive{type="picture" id="null-gate"}
:::

A comparison with NULL never gives true. So `hours > 24` drops the ticket, and `hours <= 24` drops it too. To find these rows, you must write `hours IS NULL`.

## What you know now

- `SELECT` chooses columns, and `WHERE` chooses rows.
- Only `ORDER BY` gives you a sure order.
- NULL means unknown, and you test it with `IS NULL`.

:::interactive{type="sort" id="which-word"}
:::
