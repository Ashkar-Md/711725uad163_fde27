## Decide first and print once

Each branch can store a value. After the branches, one line uses it.

```python
marks = 71
if marks >= 50:
    result = "Pass"
else:
    result = "Try again"
print(f"Result: {result}")
```

Change the marks to 49 and run it again. The last line did not change, but its output did.
