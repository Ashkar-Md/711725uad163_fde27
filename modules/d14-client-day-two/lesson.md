# Client day 2: two systems, two answers

## 1,240 or 1,187?

The hostel system says that 1,240 students live in the hostels. The accounts office says that 1,187 students pay. Both offices are sure that they are right, and the owner is angry.

Comparing two systems and explaining each difference is called **reconciliation**.

:::interactive{type="picture" id="two-circles"}
:::

You saw that equal totals can hide many differences. So never compare only the totals.

## Three lists explain everything

Every comparison gives three lists: rows that are only in system A, rows that are only in system B, and rows that are in both but with different values.

```python trace
a = {"101": "Asha", "102": "Ravi"}
b = {"102": "Ravi K", "103": "John"}
only_a = [k for k in a if k not in b]
only_b = [k for k in b if k not in a]
different = [k for k in a if k in b and a[k] != b[k]]
print(only_a, only_b, different)
```

Each list has another reason, and another person can repair it. This is much more useful than "there are 53 errors".

## What belongs together?

You need a value that is the same in both systems. This is the **match key**. A register number is a good key. A name is a weak key, because two people can have the same name, and one person can be written in two ways.

:::interactive{type="picture" id="weak-key"}
:::

You saw the two mistakes of a weak key: it joins different people, and it separates the same person.

## Nearly the same

Sometimes there is no good key. Then you can measure how similar two texts are. `difflib` gives a number from 0 to 1.

```python
from difflib import SequenceMatcher

def similar(a, b):
    return SequenceMatcher(None, a.lower(), b.lower()).ratio()

print(round(similar("Asha Kumari", "Asha Kumary"), 2))
print(round(similar("Asha Kumari", "John Peter"), 2))
```

Use this only to make a list of **possible** matches. A person must confirm them. A wrong match can send a bill to the wrong student.

## Which system is right?

There is often no single right system. Ask for each fact: where is it first written, and who repairs it? This system is the **source of truth** for the fact.

:::interactive{type="sort" id="who-is-right"}
:::

Write the decision down, together with the name of the person who made it. In three months, somebody will ask again.

## Say it without blame

Both offices will read your report. If it sounds like blame, they will stop helping you. Describe the reason in the process, and not the person.

:::interactive{type="compare" id="blame-or-reason"}
:::

Begin with the number that everybody wants to know. Then explain the groups, from the largest to the smallest.

## What you know now

- Compare rows, and not only totals.
- A strong match key is worth more than clever code.
- Each fact has one source of truth, and a person decides it.

:::interactive{type="check" id="equal-totals"}
:::
