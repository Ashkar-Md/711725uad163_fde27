## The first rows of an ordered list

The questions "the best three" and "the last five" always need an order and a limit.

```sql
SELECT name, points
FROM players
WHERE team = 'Blue'
ORDER BY points DESC
LIMIT 2
```

This query shows the two best players of the blue team. `LIMIT` without `ORDER BY` gives any two rows.
