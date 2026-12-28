## A method that uses another method

Inside a class, you call another method through `self`.

```python
class Book:
    def __init__(self, title, days):
        self.title = title
        self.days = days

    def is_late(self):
        return self.days > 14

    def line(self):
        mark = "LATE" if self.is_late() else "ok"
        return f"{self.title}: {mark}"

print(Book("Atlas", 20).line())
```

The short form `A if test else B` chooses one of two values in one line.
