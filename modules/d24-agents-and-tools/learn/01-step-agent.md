## Call a function with a dictionary

Two stars turn a dictionary into named values.

```python
def cook(dish, minutes):
    return f"{dish} is ready in {minutes} minutes"

order = {"dish": "Dosa", "minutes": 5}
print(cook(**order))

kitchen = {"cook": {"run": cook, "needs": {"dish", "minutes"}}}
chosen = kitchen["cook"]
if set(order) == chosen["needs"]:
    print(chosen["run"](**order))
```

A function can stand in a dictionary like any other value. So the program can choose it by its name.
