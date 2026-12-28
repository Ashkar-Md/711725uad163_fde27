## Join with a query

A query in brackets can stand in the place of a table. So you can add first, and join after that.

```sql
SELECT p.name, COALESCE(t.points, 0) AS points
FROM players p
LEFT JOIN (
  SELECT player_id, SUM(points) AS points
  FROM games
  GROUP BY player_id
) t ON t.player_id = p.id
```

Each player has at most one row in the inner result, so nothing counts twice.
