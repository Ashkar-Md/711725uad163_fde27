# Tests, and code from other people

## The Friday surprise

On Friday, you change one small limit. On Monday, the bills of 40 students are wrong. Nobody noticed, because nobody checked the old functions again.

A **test** is a small program that checks another program. You write it once, and the computer repeats it after every change.

:::interactive{type="picture" id="late-mistakes"}
:::

You saw that a mistake costs more when you find it later. Tests find it on the same day.

## Your first test

Python has a tool for tests with the name `unittest`. Each test is a method whose name begins with `test_`. The method `assertEqual` compares the real answer with the expected answer.

```python trace
def price(hours):
    return hours * 250

for hours, expected in [(2, 500), (0, 0)]:
    got = price(hours)
    print(hours, got == expected)
```

This loop already is a test. The tool gives you clearer messages and finds all your tests by itself:

```python
import unittest

def price(hours):
    return hours * 250

class TestPrice(unittest.TestCase):
    def test_two_hours(self):
        self.assertEqual(price(2), 500)

    def test_zero_hours(self):
        self.assertEqual(price(0), 0)

unittest.main(argv=["x"], exit=False)
```

Change 250 to 300 and run it again. The test tells you the place, the real value and the expected value.

## Test at the limits

You cannot test every number. Choose the numbers where a mistake is likely. For the rule "High from 48 hours", the best tests are 47 and 48. A test with 100 finds almost nothing.

:::interactive{type="picture" id="test-points"}
:::

You saw that only a test at the limit can tell `>` and `>=` apart. Also test empty lists, the number 0 and missing values.

## Write the test first

Many engineers write the test before the function. The test fails at first, and this is called **red**. Then they write the smallest code that works, and the test becomes **green**. After that, they make the code tidy, and the tests watch over them.

```mermaid
flowchart LR
    R["Red: the test fails"] --> G["Green: the test passes"] --> T["Tidy: improve the code"] --> R
```

The diagram shows a circle, because you repeat these steps for every new rule.

:::interactive{type="check" id="why-red"}
:::

## Read code that is not yours

An FDE often gets old code from the client. Do not read it from the first line to the last line. Begin with three questions: What goes in? What comes out? Who calls it?

:::interactive{type="explore" id="reading-plan"}
:::

Before you change old code, write a test for what it does **now**. Then you will notice if your change breaks something.

## Work on a branch

A **branch** is a separate line of work in Git. You can try something there, and the version on `main` stays safe. When the work is good, you **merge** it into `main`.

:::interactive{type="scene" id="branch-and-merge"}
:::

In a team, a second person reads your branch before the merge. This is called a **review**.

## What you know now

- A test compares the real answer with the expected answer.
- The best tests are at the limits.
- Old code gets a test before you change it, and new work gets its own branch.

:::interactive{type="sort" id="good-test-values"}
:::
