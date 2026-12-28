## Give the function its helpers from outside

This function writes to a printer. The printer comes from outside, so a test can use a fake one.

```python
def print_all(pages, printer):
    done = 0
    for page in pages:
        try:
            printer(page)
            done += 1
        except OSError:
            print("problem with", page)
    return done

def fake(page):
    if page == "p2":
        raise OSError

print(print_all(["p1", "p2", "p3"], fake))
```

A **fake** plays the part of a real service. You can make it fail whenever you want.
