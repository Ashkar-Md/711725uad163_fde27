# Test AI before the client does

## "It looks good to me"

You changed one sentence in the prompt. You tried three tickets, and they looked good. Then Meera calls: since yesterday, all electric problems go to the plumber.

Three examples are not a test. The answers of a model change with each word in the prompt. So you need a fixed set of cases, called an **evaluation set**, or short **evals**.

:::interactive{type="picture" id="luck-or-skill"}
:::

You saw that with only a few cases, a weak version can look perfect by luck.

## Where do good cases come from?

Take real messages, without private data. People write strange things that you would never invent. A good set has:

- normal cases, as they come every day
- difficult cases, where two answers seem possible
- cases that must be refused
- every mistake that has already happened

A person who knows the work writes the right answer before the test. If two experts disagree, the rule is unclear, and no model can follow it.

:::interactive{type="sort" id="case-kinds"}
:::

## One number is not enough

90 percent sounds good. But perhaps the model never finds the urgent tickets, because only 10 percent are urgent.

:::interactive{type="picture" id="hidden-group"}
:::

So look at each group. For rare and important cases, two numbers help. **Recall** asks: how many of the real urgent tickets did we find? **Precision** asks: how many of our alarms were real?

```python
real = [True, True, True, False, False]
said = [True, False, False, True, False]
hits = sum(1 for r, s in zip(real, said) if r and s)
print("recall", round(hits / sum(real), 2))
print("precision", round(hits / sum(said), 2))
```

Here, one of three real cases was found, and one of two alarms was right.

:::interactive{type="check" id="recall-or-precision"}
:::

## Compare two versions fairly

Run both versions with the same cases. Then do not only compare the totals. Look at the cases that were right before and are wrong now. Such a step back is called a **regression**.

:::interactive{type="scene" id="same-cases"}
:::

Because a model can answer differently each time, run each case several times when the result is close.

## Quality, cost and speed

A larger model is often better, but slower and more expensive. Which one is right? The client decides, and you bring the numbers.

:::interactive{type="lab" id="which-model"}
:::

For the time, do not use the average only. Sort all times, and look at the value that 95 percent of the answers reach. It shows what the unlucky users feel.

## Attack your own feature

Add cases that try to break it: hidden orders, empty texts, very long texts, other languages, and questions about private data. For these cases, the right result is often "refused" or "ask a person".

:::interactive{type="check" id="attack-case"}
:::

## What you know now

- A fixed set of cases replaces the feeling "it looks good".
- Look at each group, and at the cases that became worse.
- Quality, cost, speed and safety belong together, and the client decides with your numbers.

:::interactive{type="check" id="better-total"}
:::
