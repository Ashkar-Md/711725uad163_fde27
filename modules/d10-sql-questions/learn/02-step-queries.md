## A query inside Python

A text with three quotes can have many lines. This is a good form for SQL.

```python
CHEAP = """
SELECT name, price
FROM dishes
WHERE price < 50
ORDER BY price, name
"""
print(CHEAP)
```

Two dishes with the same price are ordered by their name. So the result has the same order every time.
