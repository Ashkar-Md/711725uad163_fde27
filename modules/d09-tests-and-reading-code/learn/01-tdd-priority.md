## The form of a test file

The test imports the function from another file and compares results.

```python no-run
import unittest
from solution import is_adult

class TestAdult(unittest.TestCase):
    def test_exactly_18(self):
        self.assertEqual(is_adult(18), True)

    def test_17(self):
        self.assertEqual(is_adult(17), False)
```

In the test tasks of KGPractica, your function is always in the file `solution`. KGPractica also runs your tests on wrong versions of the function. A good test must fail there.
