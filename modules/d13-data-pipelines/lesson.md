# Pipelines that survive bad data

## Every night at two o'clock

You cleaned one file by hand. Now the old system sends a file **every night**, and nobody sits beside the program. A work line that moves data from one place to another is called a **pipeline**.

At night, everything can go wrong: a half file arrives, a column has a new name, or the power fails in the middle.

:::interactive{type="picture" id="night-belt"}
:::

You saw that good rows must go on, bad rows must be kept aside, and no row may disappear.

## Three stages

A clear pipeline has three stages. **Extract** reads the source and changes nothing. **Transform** cleans and checks each row. **Load** writes the good rows into the database.

:::interactive{type="explore" id="stages"}
:::

When something breaks, you know at once which stage to open. You can also test the middle stage alone, without a file and without a database.

## Give every bad row a reason

Do not drop a bad row, and do not stop the whole import because of it. Put it aside **with its reason**. A person can then repair it, and the client sees that you are careful.

```python trace
rows = [("Tap", "30"), ("", "5"), ("Fan", "x")]
good = []
bad = []
for title, hours in rows:
    if title == "":
        bad.append((title, "no title"))
    elif not hours.isdigit():
        bad.append((title, "bad hours"))
    else:
        good.append(title)
print(good, bad)
```

A function can return two values at once: the clean row and the reason. One of them is always `None`.

## Dates are never simple

People write `05/06/2027`. In India this is the 5th of June, and in the USA it is the 6th of May. The safe form is **ISO 8601**: `2027-06-05`, with the year first. Sorted as text, these dates are also in the right order.

```python
from datetime import datetime

d = datetime.strptime("05/06/2027", "%d/%m/%Y")
print(d.date().isoformat())
```

`strptime` reads a text with a pattern. If the text does not fit, it raises a `ValueError`. Try `%m/%d/%Y` and see a different day. Only the client can tell you which one is meant.

## Run it twice without damage

The power fails after half of the rows. Can you start again? A run is **idempotent** when a second run changes nothing more.

:::interactive{type="picture" id="run-twice"}
:::

The secret is a stable number from the source, the source ID. With `UNIQUE` on this column, the command `INSERT … ON CONFLICT … DO UPDATE` changes the old row and does not make a second one. This is called an **upsert**.

## Count before you trust

After each run, compare the numbers. Read rows must be equal to good rows plus bad rows. Also compare with yesterday: 12 rows instead of 900 is not an error for Python, but it is a big alarm for you.

:::interactive{type="lab" id="alarm"}
:::

A pipeline that is silent and wrong is worse than one that stops.

## What you know now

- Extract, transform and load are separate stages.
- Every bad row keeps its reason, and the numbers must add up.
- A stable source ID and an upsert make a second run safe.

:::interactive{type="sort" id="which-stage"}
:::
