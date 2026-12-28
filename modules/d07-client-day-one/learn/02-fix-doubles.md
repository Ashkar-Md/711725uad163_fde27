## Remember what you have seen

A set keeps each value only once. A pair in round brackets can be one value.

```python
seen = set()
for book, year in [("Atlas", 2020), ("Atlas", 2024), ("Atlas", 2020)]:
    key = (book, year)
    if key in seen:
        print("seen before:", key)
    seen.add(key)
print(len(seen))
```

The pair decides what is equal. The same book from another year is a new value.
