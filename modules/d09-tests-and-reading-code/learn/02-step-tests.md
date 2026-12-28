## Test that something is refused

Some rules say no. A test can check this with `assertRaises`.

```python
import unittest

def take(stock, n):
    if n > stock:
        raise ValueError("Not enough")
    return stock - n

class TestTake(unittest.TestCase):
    def test_too_many(self):
        with self.assertRaises(ValueError):
            take(3, 4)

unittest.main(argv=["x"], exit=False)
```

The test is green when the error appears, and red when it does not.
