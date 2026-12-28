# Client day 1: the messy file

## The same hostel, five names

You can read files and handle errors. Today Meera sends a file that five people wrote. They typed `Lotus`, `lotus`, ` LOTUS ` and `Lotus Hostel`. For people, this is one hostel. For Python, these are four different texts.

:::interactive{type="picture" id="one-hostel-many-names"}
:::

You saw that a count is wrong when the names are not clean. Cleaning comes before counting.

## Bring the text into one form

To **normalize** data means to bring all spellings into one form. You know `strip()` and `lower()`. The method `replace` exchanges one part of a text for another part, and `title()` makes the first letter of every word large.

```python
def clean_hostel(text):
    text = text.strip().lower()
    text = text.replace("hostel", "").strip()
    return text.title()

print(clean_hostel("  LOTUS "))
print(clean_hostel("Lotus Hostel"))
```

Why is there a second `strip()`? Remove it, and look closely at the length of the result with `len`.

Each step makes the text a little more regular, and at the end all spellings are equal.

## Count with a dictionary

You want to know how many tickets each hostel has. A dictionary can count: the key is the hostel, and the value is the number so far.

```python trace
counts = {}
for hostel in ["Lotus", "Lily", "Lotus"]:
    counts[hostel] = counts.get(hostel, 0) + 1
print(counts)
```

`counts.get(hostel, 0)` gives 0 when the hostel is new. So the first ticket makes it 1, and every other ticket adds 1.

You saw one line that works for the first ticket and for all later ones.

## Put the largest first

A manager reads only the top of a list. So the most important row must stand there. `sorted` gives a new, ordered list. With `key`, you say what counts, and `reverse=True` puts the largest first.

```python
counts = {"Lotus": 7, "Lily": 12, "Orchid": 3}

def number_of(item):
    return item[1]

for name, n in sorted(counts.items(), key=number_of, reverse=True):
    print(name, n)
```

`counts.items()` gives pairs, such as `("Lotus", 7)`. The function `number_of` takes the second part of a pair.

## The same ticket twice

Some students complain two times. If you count both, the problem looks larger than it is. A **set** remembers values without any order and without doubles. It answers very quickly whether it has seen something.

:::interactive{type="picture" id="seen-before"}
:::

You saw that the key decides what counts as "the same". Here it is the room together with the title.

## Tell it to a person

Meera does not want to see your code. A good report answers three questions: What did you find? How sure are you? What should happen next?

:::interactive{type="compare" id="two-reports"}
:::

Always say how many rows you could not use. If you hide them, somebody will find them later, and then nobody will trust your numbers.

## What you know now

- Clean the data first, and count after that.
- `get(key, 0) + 1` counts with a dictionary.
- A report gives the result, the uncertainty and the next step.

:::interactive{type="sort" id="ask-or-decide"}
:::
