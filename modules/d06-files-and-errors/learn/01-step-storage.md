## Two files that work together

One Python file can use the functions of another file. The import uses the file name without `.py`.

```python
import json

books = [{"title": "Malgudi Days", "copies": 3}]
with open("books.json", "w") as f:
    json.dump(books, f)

with open("books.json") as f:
    again = json.load(f)
print(again[0]["copies"] + 1)
```

`dump` writes to a file, and `load` reads from a file. The number stayed a number.
