## Index a list by its key

A dictionary with the whole row as its value lets you jump to each row.

```python
books = [{"isbn": "A1", "title": "Atlas"}, {"isbn": "B2", "title": "Poems"}]
by_isbn = {}
for book in books:
    by_isbn[book["isbn"]] = book
print(by_isbn["B2"]["title"])
print(sorted(by_isbn))
```

`sorted` of a dictionary gives its keys in order.
