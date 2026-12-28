## A helper that may fail

This program asks a helper two times and has a plan for the bad case.

```python
def ask_twice(helper, question):
    for attempt in range(2):
        try:
            answer = helper(question)
        except Exception:
            break
        if answer in ["yes", "no"]:
            return answer
    return "ask a person"

answers = ["maybe", "yes"]
print(ask_twice(lambda q: answers.pop(0), "Is it open?"))
print(ask_twice(lambda q: 1 / 0, "Is it open?"))
```

A `lambda` is a small function in one line. It is handy for fakes in tests.
