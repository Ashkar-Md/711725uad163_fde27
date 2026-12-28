## Take a text apart with a pattern

Round brackets in a pattern remember a part of the text.

```python
import re

m = re.fullmatch("([A-Z]+)-([0-9]+)", "TN-042")
print(m.group(1))
print(int(m.group(2)))
print(re.sub("[^0-9]", "", "Tel: 98-76"))
```

The last line keeps only the digits. If a text does not fit, `fullmatch` gives `None`, so check this first.
