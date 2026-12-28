# Your first program

## Meet your first client

Sunrise Hostels has many hostels. When a tap leaks or the Wi-Fi stops, a student writes it in a paper notebook. A problem like this is called a **ticket**. Many tickets are lost, and nobody knows how many are waiting.

A **Forward Deployed Engineer**, or FDE, works close to the client. An FDE asks questions, finds the real problem, builds a solution, and helps people to use it. You will do this for Sunrise Hostels in the next 27 days.

First, look at the problem. The office can finish 8 tickets in one day.

:::interactive{type="picture" id="waiting-tickets"}
:::

You saw that a small difference each day becomes a big pile after one week.

## Tell the computer to speak

A **program** is a list of instructions for the computer. We write our programs in a language called Python. The computer follows the lines from top to bottom.

The instruction `print` shows something on the screen. Text must be inside quotes, so that Python knows where the text begins and ends.

```python
print("Sunrise Hostels")
print("The tap in room 12 is leaking.")
```

What will change if you swap the two lines? Make your guess, then change the code and run it.

You saw that the order of the lines decides the order on the screen.

## Give a value a name

A program must remember things. A **variable** is a name for a value. The sign `=` stores the value on the right under the name on the left.

You can store a new value under the same name. The old value is then gone.

What will be the last number on the screen? Guess first, then press **Visualize**.

```python trace
waiting = 5
print(waiting)
waiting = waiting + 3
print(waiting)
```

Python first works out the right side, which is 5 + 3. Then it stores 8 under the name `waiting`.

## Text is not a number

Python keeps text and numbers apart. A piece of text is called a **string**, and it has quotes. A whole number is called an **integer**, and it has no quotes.

The sign `+` does two different jobs. It adds two numbers, but it joins two strings.

:::interactive{type="picture" id="add-or-join"}
:::

You saw that `2 + 3` is 5, but `"2" + "3"` is `"23"`. This is one of the most common mistakes of new programmers.

## Ask the user

The instruction `input()` waits until the user types a line. It **always** gives you a string, even when the user types a number.

Use `int()` to turn the string into an integer. Then you can calculate with it.

```python no-run
rooms = int(input())
print(rooms + 1)
```

:::interactive{type="check" id="what-input-gives"}
:::

You now know the usual pattern: read the text, turn it into a number, and then calculate.

## Put values inside a sentence

A client does not want to see only a number. The client wants to read a sentence. An **f-string** is a string with the letter `f` before the quotes. Python replaces every name in curly brackets with its value.

```python
hostel = "Lotus"
waiting = 14
print(f"{hostel} hostel has {waiting} tickets waiting.")
```

Change the name of the hostel and the number, and run it again.

You changed the values once, and the sentence followed. That is why programmers use variables.

## What you know now

- `print` shows a value, and a variable remembers a value.
- Strings have quotes, and integers do not.
- `input()` gives a string, and `int()` turns it into a number.

:::interactive{type="sort" id="string-or-integer"}
:::
