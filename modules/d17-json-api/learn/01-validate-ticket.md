## Ask a value for its type

JSON can bring any type. Check it before you use the value.

```python
for value in ["tea", 5, True, None, [1]]:
    print(value, isinstance(value, str), type(value) is int)
```

`isinstance` asks "is it a text?", and `type(value) is int` asks "is it exactly a whole number?".
