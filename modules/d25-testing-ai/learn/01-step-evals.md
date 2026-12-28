## Keep two numbers for each group

`setdefault` gives the value of a key, and it adds the value first when the key is missing.

```python
games = [("red", True), ("blue", False), ("red", False), ("red", True)]
table = {}
for team, won in games:
    counts = table.setdefault(team, [0, 0])
    counts[1] += 1
    if won:
        counts[0] += 1
print(table)
print(sorted({"a", "b", "c"} - {"b"}))
```

The team red won 2 of 3 games. The last line shows the values that are only in the first set.
