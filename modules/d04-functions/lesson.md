# Small parts you can use again

## The same work, again and again

Your programs can decide and repeat. But the priority rule now stands in one program, the bill in another, and Meera wants both in a third one. If you copy the lines, you must repair every copy later.

A **function** is a small machine with a name. You put values in, it does its work, and it gives a result back.

:::interactive{type="picture" id="cost-machine"}
:::

You saw that the machine always uses the same rule. Only the value that goes in changes.

## Build your own function

The word `def` defines a function. The names in the brackets are its **parameters**. They receive the values from outside. The word `return` gives the result back.

```python trace
def repair_cost(hours):
    cost = hours * 250
    return cost

small = repair_cost(1)
large = repair_cost(4)
print(small + large)
```

Watch the order in the visualization. Python does not run the function when it reads `def`. The function runs only when you **call** it by its name.

## Return is not print

`print` shows something to a person. `return` gives a value back to the program. After that, the program can store it, compare it or calculate with it.

:::interactive{type="picture" id="return-or-print"}
:::

A function without `return` gives back the special value `None`, which means "nothing". That is why `total = show_cost(3)` cannot work when `show_cost` only prints.

## A function has its own room

Variables inside a function are called **local variables**. They exist only while the function works. The program outside cannot see them.

```python
def add_tax(price):
    tax = price * 0.1
    return price + tax

print(add_tax(200))
tax = 5
print(add_tax(200))
print(tax)
```

There are two different variables with the name `tax` here. The function never touches the one outside. This protects you, because two functions cannot destroy each other's values.

## Two inputs, and a normal case

A function can have several parameters. A parameter can also have a **default value**. Python uses it when the caller gives nothing.

```python
def cost(hours, rate=250):
    return hours * rate

print(cost(2))
print(cost(2, 400))
print(cost(hours=3, rate=100))
```

The last call names each value. This makes a long call easier to read. Try a call with a rate of 0.

The function has one rule, but it now serves many cases.

## What you know now

- `def` builds a function, and a call with brackets runs it.
- `return` gives a value back, but `print` only shows it.
- Small functions are easy to test, because you know what goes in and what must come out.

:::interactive{type="sort" id="inside-outside"}
:::
