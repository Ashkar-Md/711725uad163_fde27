## One decision inside another

A branch can contain a second decision. The inner lines get four more spaces.

```python
text = "15"
if text.isdigit():
    age = int(text)
    if age >= 18:
        print("Adult")
    else:
        print("Child")
else:
    print("This is not a number.")
```

Python looks at the inner question only when the outer answer is true.
