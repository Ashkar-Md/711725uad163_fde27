## Give a whole dictionary to a function

A function can receive one dictionary and use several of its values.

```python
def label(book):
    return f"{book['title']} by {book['author']}"

shelf = [
    {"title": "Malgudi Days", "author": "R. K. Narayan"},
    {"title": "Wings of Fire", "author": "A. P. J. Abdul Kalam"},
]
for book in shelf:
    print(label(book))
```

Use single quotes for the keys, because the f-string itself uses double quotes.
