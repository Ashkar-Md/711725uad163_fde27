## Keep the zeros

You want every class with the number of its late pupils, also when the number is 0.

```sql
SELECT c.name, COUNT(p.id)
FROM classes c
LEFT JOIN pupils p ON p.class_id = c.id AND p.late = 1
GROUP BY c.id, c.name
```

The test `p.late = 1` stands in `ON`. A class without late pupils stays in the result, and `COUNT(p.id)` gives 0.
