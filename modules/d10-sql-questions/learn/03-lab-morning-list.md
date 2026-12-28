## Two useful words

`IN` compares with a list of values, and `AS` gives a column a new name.

```sql
SELECT name, price AS rupees
FROM dishes
WHERE kind IN ('soup', 'salad')
```

The result has the columns `name` and `rupees`. The table itself does not change.
