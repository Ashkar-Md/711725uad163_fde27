# The final: a new client in one day

## Look back for one minute

27 days ago, you printed one line. Since then, you have learned to program, to ask databases, to build and protect web apps, to run them, to use AI with care, and to talk with clients.

Today, nobody tells you which tool to use. This is the real work of a forward deployed engineer.

:::interactive{type="picture" id="your-way"}
:::

You saw that each layer stands on the one below it. If something breaks today, go one layer down and look there.

## The message

This email arrives at 9:00:

> "Hello! Fresh Kitchen cooks lunch for 40 schools. Every day, some schools get too few meals, and others throw food away. The orders come as a file, and the drivers have their own app. My boss wants an AI until this evening. Can you help? Regards, Farah"

:::interactive{type="picture" id="farah-first"}
:::

The word AI is in the message. That does not mean that AI is the answer. Find the problem first.

## Plan the day backwards

The demo is at 5 p.m., and it is the only fixed time. So plan from the end to the beginning. Keep the last hour free, because something always goes wrong.

:::interactive{type="picture" id="day-plan"}
:::

Build one thin line through the whole system first: one file, one check, one page. A small thing that works is better than three large things that nearly work. This is called a **walking skeleton**, because it already walks, even without muscles.

## The way of the data

```mermaid
flowchart LR
    F["Orders file"] --> C["Clean and check"]
    A["Drivers API"] --> C
    C --> D["Database"]
    D --> R["Report and API"]
    R --> S["Short text by AI, with checked numbers"]
```

Every box is something that you have already built once: day 13, day 14, day 18, day 12, day 17 and day 22.

:::interactive{type="sort" id="which-day"}
:::

## When you are stuck

It will happen today, and it happens to every engineer. Use these steps:

1. Read the error message aloud, to the end.
2. Say what you expected and what you got.
3. Make the problem smaller, until it fits into five lines.
4. After 20 minutes without progress, ask for help. Show the three steps from above.

:::interactive{type="picture" id="stuck"}
:::

## After today

A 27-day course gives you a strong beginning, and the experience of real projects comes next. Look for a small, real problem near you: a shop, a school, a club. Offer to solve one part of it. Keep your code on GitHub, and write one page about each project: the problem, the way, the result and what you would do differently.

:::interactive{type="explore" id="next-steps"}
:::
