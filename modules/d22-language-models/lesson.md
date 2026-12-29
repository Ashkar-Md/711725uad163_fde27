# Language models and prompts

## Four hundred messages a week

Students do not choose a category. They write "the thing in the bathroom makes noise again". Rules with `if "water" in text` fail for such sentences. A **language model** can read them, because it has learned from a huge amount of text.

A model does one thing: it guesses the next piece of text, again and again. Such a piece is called a **token**. It is a word or a part of a word.

:::interactive{type="picture" id="next-token"}
:::

You saw that the model does not look into a book of facts. It chooses a likely next piece.

## Likely is not the same as true

Because the model writes what is likely, it can say wrong things in a perfect sentence. This is called a **hallucination**. It does not lie on purpose, and it does not notice the mistake.

The number that controls the surprise is the **temperature**. With 0, the model nearly always takes the most likely token. For sorting tickets, choose a low value. For ideas, a higher one is useful.

:::interactive{type="sort" id="model-or-code"}
:::

The rule is simple. If you can check it with clear code, use code. A model is for text that has a thousand forms.

## Ask like a good colleague

A text that you give to the model is a **prompt**. Imagine a new colleague who is clever, but knows nothing about your company. Give this person five things: the role, the task, the rules, the data and the form of the answer.

:::interactive{type="compare" id="weak-strong"}
:::

One or two examples often help more than a long explanation. Also say what to do when the answer is not clear. Without this sentence, the model will guess.

## Ask for JSON, and check it

A program cannot work with a nice sentence. So ask for JSON with exact fields. But the answer still comes from a model, and it can have a wrong category, a missing field or extra text.

```python
import json

reply = '{"category": "watre", "urgent": true}'
data = json.loads(reply)
if data["category"] not in ["water", "wifi", "electric", "other"]:
    print("refused:", data["category"])
```

Treat the answer like a form from a stranger. You already know how to do this: check the type, check the allowed values, and have a plan for the bad case.

:::interactive{type="scene" id="checked-answer"}
:::

## What it costs

You pay for the tokens that you send and for the tokens that you get. A long prompt costs money for each single message. The number of tokens that fit into one request is also limited, and we call it the **context window**.

:::interactive{type="lab" id="token-cost"}
:::

Real prices change often, so look them up before you calculate for a client.

## Private data leaves the building

When you call a model of another company, your text goes to its computers. So send only what is needed. Remove names, phone numbers and rooms when the task does not need them. Ask the client before you send any data, and write the answer down.

:::interactive{type="picture" id="what-to-send"}
:::

## What you know now

- A model writes likely text, and likely is not always true.
- A good prompt has a role, a task, rules, data and a form.
- Check every answer with code, and send as little private data as possible.

:::interactive{type="picture" id="json-is-true"}
:::
