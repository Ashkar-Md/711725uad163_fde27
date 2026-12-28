## A function that uses another function

A function can call a second function. Each one does only one job.

```python
def is_late(minutes):
    return minutes > 10

def bus_line(name, minutes):
    if is_late(minutes):
        return f"{name} (late)"
    return name

print(bus_line("Bus 12", 25))
print(bus_line("Bus 7", 3))
```

`bus_line` asks a question, and `is_late` knows the answer.
