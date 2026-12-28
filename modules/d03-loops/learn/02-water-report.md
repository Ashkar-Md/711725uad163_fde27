## Remember the highest value

A loop can remember the highest value that it has seen so far.

```python
highest = 0
for number in range(1, 8):
    score = (number * 5) % 9
    print(score)
    if score > highest:
        highest = score
print(f"The highest score is {highest}")
```

Only a larger value replaces the old one. A second variable can remember where you found it.
