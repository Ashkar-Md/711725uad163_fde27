# Many values, and your first commit

## One name for many values

Until now, each variable held one value. For 30 tickets you would need 30 variables. A **list** keeps many values in order under one name. You write it with square brackets.

Each place in a list has a number, and we call it the **index**. The first index is 0, and not 1. The index -1 means the last value.

:::interactive{type="picture" id="locker-row"}
:::

You saw that the index tells how many steps you walk from the first locker.

## Work with a list

`append` puts a value at the end. `len` counts the values. The word `in` asks whether a value is in the list.

A `for` loop can go through a list directly, and you do not need `range`.

```python trace
hostels = ["Lotus", "Jasmine"]
hostels.append("Orchid")
for name in hostels:
    print(name)
print(len(hostels))
print("Lily" in hostels)
```

Follow the variable `name` in the visualization. It gets the next value of the list in each round.

## Describe one thing

A ticket has a title, a hostel and a status. With a list you must remember what stands at index 2. A **dictionary** gives every value a clear name, and this name is called a **key**.

:::interactive{type="picture" id="drawer-keys"}
:::

You ask for a value with its key: `ticket["title"]`. A key that does not exist stops the program with a `KeyError`. The method `ticket.get("room", "unknown")` is safer, because it gives a second choice.

## A list of dictionaries

Real data often looks like a table. In Python, each row is a dictionary, and the table is a list of these dictionaries.

```python trace
tickets = [
    {"title": "Tap", "status": "open"},
    {"title": "Wi-Fi", "status": "done"},
    {"title": "Door", "status": "open"},
]
waiting = []
for ticket in tickets:
    if ticket["status"] == "open":
        waiting.append(ticket["title"])
print(waiting)
```

This pattern is called a **filter**. You begin with an empty list, and you keep only the rows that you want.

## Talk to your computer in the terminal

The **terminal** is a window where you type commands. Engineers use it on every server, because most servers have no mouse and no icons.

| Command | What it does |
|---|---|
| `pwd` | It shows the folder where you are. |
| `ls` | It lists the files in this folder. |
| `cd clientdesk` | It moves into the folder `clientdesk`. |
| `cd ..` | It moves one folder up. |
| `mkdir notes` | It makes a new folder. |

:::interactive{type="check" id="where-am-i"}
:::

These five commands work in PowerShell on Windows and in the terminal on Linux.

## Save points for your work

**Git** remembers every version of your files. A saved version is called a **commit**. If you break something tomorrow, you can go back to today.

You work in a normal folder. `git add` chooses what belongs to the next commit, and `git commit` saves it with a message.

:::interactive{type="scene" id="commit-path"}
:::

You saw that a file which you did not add is not part of the commit.

## What you know now

- A list keeps values in order, and its first index is 0.
- A dictionary finds a value by its key.
- `git add` chooses files, and `git commit` saves them.

:::interactive{type="sort" id="list-or-dictionary"}
:::
