# Programs that decide

## Which ticket is first?

You can read values and print sentences. Now 30 tickets lie on Meera's desk, and only one plumber works today. Somebody must decide which ticket is urgent.

Meera uses a rule. A ticket that waits for 24 hours or more is **Medium**. A ticket that waits for 48 hours or more is **High**. Every other ticket is **Low**.

:::interactive{type="picture" id="ticket-light"}
:::

You saw that the light changes exactly at 24 and at 48. A program needs such exact limits.

## Ask a yes-or-no question

A **comparison** asks a question about two values. The answer is always `True` or `False`.

| Sign | Question |
|---|---|
| `==` | Are both values equal? |
| `!=` | Are they different? |
| `<` and `>` | Is the left value smaller or larger? |
| `<=` and `>=` | Is it smaller or equal, or larger or equal? |

```python
hours = 24
print(hours > 24)
print(hours >= 24)
print(hours == 30)
```

Two signs `==` compare. One sign `=` stores a value. Try the program with 25 hours and see which answers change.

## Do something only when it is true

The word `if` starts a **condition**. Python runs the lines below it only when the answer is `True`. These lines begin with four spaces, and this is called **indentation**.

`elif` means "otherwise, if", and `else` means "in every other case". Python checks from top to bottom and stops at the first true answer.

```python trace
hours = 30
if hours >= 48:
    print("High")
elif hours >= 24:
    print("Medium")
else:
    print("Low")
print("Checked")
```

You saw that Python skipped two of the three branches. The last line has no indentation, so it always runs.

## Combine two questions

Sometimes one question is not enough. The word `and` needs two true answers. The word `or` needs only one true answer. The word `not` turns the answer around.

The hostel gate opens for a student who has an ID card **and** arrives before 9 PM.

:::interactive{type="picture" id="hostel-gate"}
:::

You saw that one false answer is enough to keep the gate closed. With `or`, one true answer would open it.

## Never trust the input

People type `wifi`, `WiFi` or ` wifi `. For Python, these are three different strings. Clean the text before you compare it.

- `text.strip()` removes the spaces at both ends.
- `text.lower()` makes all letters small.
- `text.isdigit()` asks whether the text has only digits.

```python
answer = "  WiFi "
print(answer == "wifi")
answer = answer.strip().lower()
print(answer == "wifi")
print("12a".isdigit())
```

The first comparison is false, and after the cleaning it is true. Good programs clean the input first and decide after that.

## What you know now

- A comparison gives `True` or `False`.
- `if`, `elif` and `else` choose one branch, and the order of the tests matters.
- Text from people needs cleaning before you use it.

:::interactive{type="sort" id="true-or-false"}
:::
