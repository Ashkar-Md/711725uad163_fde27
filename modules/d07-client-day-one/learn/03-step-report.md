## Make one text from many lines

Collect the lines in a list, and join them at the end.

```python
lines = ["Shopping list"]
for item, n in [("Rice", 2), ("Salt", 1)]:
    lines.append(f"- {item}: {n}")
text = "\n".join(lines)
print(text)
```

`join` puts the sign for a new line between the parts, and not after the last one.
