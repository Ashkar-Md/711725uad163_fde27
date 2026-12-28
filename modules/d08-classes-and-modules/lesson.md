# Classes, and a tidy project

## The data and its rules belong together

Week 1 gave you dictionaries and functions. The ticket is in one place, and its rules are in another place. When the program grows, somebody changes a ticket without following the rules. For example, a ticket is closed twice, or its status is `opne`.

A **class** is a plan. It says which data a thing has and what it can do. An **object** is one real thing that you build from this plan.

:::interactive{type="picture" id="plan-and-houses"}
:::

You saw that one plan makes many houses, and that each house has its own light.

## Write a class

The special method `__init__` runs when you build a new object. The name `self` means "this object". With `self.title = title`, the object remembers its own title.

```python trace
class Ticket:
    def __init__(self, title, hours):
        self.title = title
        self.hours = hours

a = Ticket("Tap", 30)
b = Ticket("Wi-Fi", 5)
a.hours = 31
print(a.hours, b.hours)
```

Both objects have hours, but the values are separate. You changed only the object `a`.

## Teach the object to do something

A function inside a class is called a **method**. You call it with a dot: `ticket.close()`. Python puts the object into `self` for you.

:::interactive{type="picture" id="self-pointer"}
:::

You wrote the method once, and each object used its own values. The word `self` always points to the object before the dot.

## Protect the rules

A method can refuse something that makes no sense. The word `raise` stops with an error that you choose. This is better than wrong data, because a wrong value travels silently through all your reports.

```python
class Room:
    def __init__(self, beds):
        self.beds = beds
        self.guests = 0

    def add_guest(self):
        if self.guests == self.beds:
            raise ValueError("The room is full.")
        self.guests += 1

room = Room(1)
room.add_guest()
try:
    room.add_guest()
except ValueError as e:
    print(e)
```

The room now protects itself. No other part of the program can put too many guests into it by using this method.

## One file for each job

A Python file that others import is called a **module**. A tidy project has one module for each job.

```mermaid
flowchart LR
    A["app.py: talks to people"] --> S["storage.py: reads files"]
    A --> R["report.py: makes reports"]
    A --> T["ticket.py: knows the rules"]
```

The diagram shows that `app.py` uses the three other files, and that they do not need `app.py`.

When you import a file, Python runs it. Lines that should run only when you start the file directly go under `if __name__ == "__main__":`.

```python
def greet(name):
    return f"Hello {name}"

if __name__ == "__main__":
    print(greet("Meera"))
```

## What you know now

- A class is a plan, and an object is a real thing with its own values.
- `self` is the object before the dot.
- Each module has one job, and `app.py` brings them together.

:::interactive{type="sort" id="where-does-it-go"}
:::
