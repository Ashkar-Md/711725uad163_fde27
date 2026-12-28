## Describe the form of a text

A regular expression describes how a text must look.

| Pattern | Meaning |
|---|---|
| `[0-9]` | One digit |
| `[A-Z]` | One capital letter |
| `{3}` | Exactly three times |
| `-` | The sign itself |

```python
import re

print(bool(re.fullmatch("[A-Z]{2}[0-9]{3}", "TN042")))
print(bool(re.fullmatch("[A-Z]{2}[0-9]{3}", "TN42")))
```

`fullmatch` is true only when the whole text fits.
