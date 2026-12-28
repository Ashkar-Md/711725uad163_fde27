## Sets can be added and subtracted

Sets are made for questions about common values.

```python
import re

a = set(re.findall("[a-z]+", "Rice and tea, rice!".lower()))
b = {"tea", "milk", "and"}
print(sorted(a))
print(sorted(a & b))
print(sorted(a - b))
```

`&` gives the common values, and `-` gives the values that are only in the first set.
