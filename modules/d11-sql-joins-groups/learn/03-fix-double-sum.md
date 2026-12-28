## A query inside a query

Sometimes you only want to know whether something exists. Then a small query in brackets is safer than a join.

```sql
SELECT name
FROM students
WHERE id IN (SELECT student_id FROM loans)
```

Each student appears once, even with ten loans. A join would show this student ten times.
