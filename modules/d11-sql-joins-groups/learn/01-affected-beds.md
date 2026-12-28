## Join, filter, group

These three steps often come together. The order in the query is always the same.

```sql
SELECT s.town, COUNT(*) AS n
FROM loans l
JOIN students s ON s.id = l.student_id
WHERE l.returned = 0
GROUP BY s.town
```

The query counts the books that were not returned, for each town.
