# Join tables and count groups

## The answer lives in two tables

Yesterday, every ticket had the name of its hostel. Now Meera asks: "How many beds are in the hostels with water problems?" The beds are in another table. Each ticket has only a number, `hostel_id`, that points to the hostel.

A **join** puts matching rows side by side. The number that points to another table is called a **foreign key**.

:::interactive{type="picture" id="match-the-keys"}
:::

You saw that a ticket finds its hostel through the same number on both sides.

## Write a join

The part after `ON` says which columns must be equal. The short names `t` and `h` save typing. When both tables have a column with the same name, such as `id`, you must say which one you mean.

```sql trace dataset="hostels"
SELECT t.title, h.name, h.beds
FROM tickets t
JOIN hostels h ON h.id = t.hostel_id
WHERE t.category = 'water'
```

The result has columns from both tables. First the rows are matched, and after that `WHERE` filters them.

## Rows without a partner

A normal join shows only rows that have a partner on both sides. Orchid has no ticket, so it disappears. If you want to keep all hostels, use `LEFT JOIN`. The missing values on the right side become NULL.

:::interactive{type="picture" id="left-join-keeps"}
:::

You saw that the question decides. "Which hostels have tickets?" needs `JOIN`. "How many tickets does every hostel have?" needs `LEFT JOIN`.

## From many rows to one number

An **aggregate** turns many rows into one value. The most important ones are `COUNT`, `SUM`, `AVG`, `MIN` and `MAX`.

`COUNT(*)` counts rows. `COUNT(hours)` counts only the rows where `hours` is known. `AVG(hours)` also ignores NULL.

:::interactive{type="check" id="count-null"}
:::

So the average is the average of the known values. Tell your client how many values were unknown.

## One number for each group

`GROUP BY` makes groups first, and then the aggregate works on each group. Every column in `SELECT` should be a group column or an aggregate.

```sql trace dataset="hostels"
SELECT category, COUNT(*) AS n
FROM tickets
GROUP BY category
ORDER BY n DESC, category
```

`WHERE` filters rows before the grouping. `HAVING` filters groups after it, for example `HAVING COUNT(*) >= 2`.

## The trap of the double rows

One ticket can have two visits. When you join tickets with visits, this ticket appears two times. If you now add up the hours, they count twice.

:::interactive{type="compare" id="double-rows"}
:::

After each join, ask one question: how many rows should I have now? Count them with `COUNT(*)` before you trust a sum.

## What you know now

- `JOIN` matches rows through a key, and `LEFT JOIN` keeps rows without a partner.
- `GROUP BY` gives one result row for each group.
- A join can multiply rows, so check the number of rows.

:::interactive{type="sort" id="join-or-left"}
:::
