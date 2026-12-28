## Sort pairs and number them

This program finds the two best players and gives them numbers.

```python
players = [(7, "Asha"), (12, "Ravi"), (9, "John")]
players.sort(key=lambda pair: pair[0], reverse=True)
for number, (points, name) in enumerate(players[:2], start=1):
    print(f"[{number}] {name}: {points}")
```

`key` says which part of the pair decides the order. `reverse=True` puts the largest first.
