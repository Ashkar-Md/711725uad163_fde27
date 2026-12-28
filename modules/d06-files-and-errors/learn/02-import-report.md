## Skip to the next round

The word `continue` ends the current round of a loop and starts the next one.

```python
for text in ["12", "", "7"]:
    if text == "":
        print("empty, so we skip it")
        continue
    print(int(text) * 2)
```

The last line does not run for the empty text. `break` would end the whole loop, but `continue` ends only one round.
