# Repeat without effort

## Forty doors in one evening

Your program can decide about one ticket. Tonight, Meera must count the open taps in many rooms. A person must walk to every door and add the number to a list.

A computer never gets tired of this. You write the work once, and a **loop** repeats it.

:::interactive{type="picture" id="walk-the-rooms"}
:::

You saw one number that grows at every door. A loop that adds things up always needs such a number.

## Repeat for every number

The line `for room in range(1, 4):` repeats the lines below it. The variable `room` gets a new value in each round.

The instruction `range(1, 4)` gives the numbers 1, 2 and 3. It **stops before** the second number. `range(3)` starts at 0 and gives 0, 1 and 2.

:::interactive{type="picture" id="range-shelf"}
:::

You saw that the last number is always missing. To include 10, you must write `range(1, 11)`.

## Add up a total

Most loops have three parts. Before the loop, a variable starts at 0. Inside the loop, each round adds something. After the loop, the program prints the result.

```python trace
total = 0
for room in range(1, 4):
    taps = room * 2
    total = total + taps
print(total)
```

Follow the value of `total`. It is 0, then 2, then 6, and then 12. If you put `total = 0` inside the loop, every round would start again from zero.

## Decide inside the loop

A loop can contain an `if`. Then the program counts only what matters. The short form `count += 1` means `count = count + 1`.

The sign `%` gives the rest of a division. For example, `7 % 2` is 1, because 7 is an odd number.

```python
count = 0
for room in range(101, 111):
    if room % 2 == 0:
        count += 1
print(f"{count} rooms have an even number.")
```

Change `== 0` to `== 1` and predict the new number before you run it.

The loop looked at every room, but it counted only some of them.

## Repeat until something happens

Sometimes you do not know the number of rounds. The word `while` repeats as long as a condition is true. The word `break` leaves a loop at once.

```python trace
waiting = 20
day = 0
while waiting > 0:
    waiting = waiting - 8
    day += 1
    print(day, waiting)
print(f"Finished after {day} days")
```

Something inside the loop must change the condition. Otherwise the loop never ends, and we call it an **endless loop**. KGPractica stops such a program for you.

## What you know now

- `for` repeats for a known number of rounds, and `while` repeats until something changes.
- `range` stops before its last number.
- A total starts before the loop, grows inside it, and is printed after it.

:::interactive{type="check" id="where-to-start"}
:::
