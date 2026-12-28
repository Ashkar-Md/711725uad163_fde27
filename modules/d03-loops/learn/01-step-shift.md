## Stop when a special word arrives

`while True:` repeats without an end. The word `break` leaves the loop.

```python
number = 1
while True:
    number = number * 3
    if number > 50:
        break
    print(number)
print("The loop has ended.")
```

The value 81 is never printed, because `break` comes before the `print` line.
