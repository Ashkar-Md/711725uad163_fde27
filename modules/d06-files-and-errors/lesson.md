# Files, and calm debugging

## The data comes from somewhere else

Your tickets stand inside the program. In real life, the client sends a file. When the program ends, all its variables disappear, but a file stays on the disk.

:::interactive{type="picture" id="memory-and-disk"}
:::

You saw that only the saved tickets came back after the power was gone.

## Open a file

`open` opens a file. The word `with` closes it again when you are finished, even after an error. The letter `"w"` means write, and without it Python only reads.

```python
with open("rooms.txt", "w") as f:
    f.write("12\n")
    f.write("7\n")

with open("rooms.txt") as f:
    for line in f:
        print(line.strip())
```

The sign `\n` means "new line". Each line that you read still has this sign at its end, so you clean it with `strip()`. Remove `.strip()` and look at the empty lines that appear.

## Tables as text: CSV

**CSV** means "comma-separated values". Each line is a row, and commas separate the values. The first line has the names of the columns. Every office program can save a CSV file.

The word `import` brings in a ready part of Python. `csv.DictReader` gives you a dictionary for each row.

```python
import csv

with open("t.csv", "w") as f:
    f.write("id,title\n1,Tap\n2,Fan\n")

with open("t.csv") as f:
    for row in csv.DictReader(f):
        print(row["id"] + row["title"])
```

All values from a CSV file are strings, so you must convert the numbers yourself.

## Data for programs: JSON

**JSON** is the usual format between programs. It looks almost like Python lists and dictionaries. `json.dumps` turns data into text, and `json.loads` turns the text back into data.

:::interactive{type="compare" id="csv-and-json"}
:::

JSON keeps numbers as numbers, and it can hold a list inside a dictionary. CSV cannot do this, but people can open it in a spreadsheet.

## Read an error from bottom to top

When Python stops, it shows a **traceback**. It looks frightening, but it is a map to the mistake. Read the last line first, because it says what went wrong. The line above it shows where.

:::interactive{type="picture" id="error-map"}
:::

The first place in the list is where the program began. The last place is where it stopped, so you begin your search there.

## Expect the trouble

Some errors are normal. A row can contain `n/a` where you expect a number. With `try` and `except`, the program does something useful instead of stopping.

```python trace
hours = []
for text in ["30", "n/a", "5"]:
    try:
        hours.append(int(text))
    except ValueError:
        print("skipped", text)
print(hours)
```

Name the exact error after `except`. If you catch every error, you also hide your own mistakes.

## What you know now

- A file keeps data after the program has ended.
- CSV is a table as text, and JSON keeps the shape of your data.
- The last line of a traceback says what happened, and the line above says where.

:::interactive{type="sort" id="which-error"}
:::
