# Client day 3: put it online and repair it

## Friday, 6 p.m.

You changed one small thing and copied it to the server. Then you went home. On Saturday morning, nobody could write a ticket, and Meera could not reach you.

To bring a new version to the users is called a **deployment**. It should be so safe that it becomes boring.

:::interactive{type="picture" id="small-steps"}
:::

You saw why good teams release small changes often. If something breaks, there are only a few places to search.

## A computer checks every change

People forget to run the tests. So a computer does it after every push. This is called **continuous integration**, or CI. On GitHub, a small file in the folder `.github/workflows` starts it.

```text
name: checks
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.12"
      - run: pip install -r requirements.txt
      - run: python -m unittest
```

If one test fails, the change gets a red cross, and nobody should release it.

:::interactive{type="scene" id="release-line"}
:::

## Is it alive?

A **health check** is an address such as `/health`. Another program calls it every minute. The answer should be 200 only when the app can really work, so it also asks the database.

A line of text is not enough for a busy server. A **structured log** writes each event as JSON, and then you can search and count.

```python
import json

print(json.dumps({"path": "/tickets/new", "status": 500, "ms": 412}))
```

Log what happened, how long it took and which request it was. Never log passwords, keys or private texts.

## When to wake somebody up

If you send an alarm for each small problem, people stop reading them. An alarm should mean: a user has a problem, and a person must act now.

:::interactive{type="picture" id="alarm-level"}
:::

You saw that a very low limit gives false alarms, and a very high one hides real problems.

## First stop the damage

When a release breaks something, you are tempted to search for the mistake at once. But the users wait. Follow this order:

1. **See** how large the problem is.
2. **Stop** the damage. Usually you go back to the last good version, and this is called a **rollback**.
3. **Tell** the client what happens, and when they will hear from you again.
4. **Search** for the reason, now without hurry.
5. **Learn**: make a test, so that it never comes back.

:::interactive{type="check" id="rollback-first"}
:::

An image with a clear version makes a rollback easy, such as `clientdesk:1.4.0`. A change of the database is harder to take back, so first add new columns, and remove old ones only later.

## Write about it without blame

After an incident, the team writes a short report, the **postmortem**. It says what happened, how long it took, why it happened, and what will change. It never looks for a guilty person. "Asha made a mistake" repairs nothing. "Our tests did not cover empty titles" does.

:::interactive{type="sort" id="incident-order"}
:::

## What you know now

- Small releases with automatic checks are safe releases.
- Health checks and structured logs show the truth about a running program.
- First stop the damage, and then search for the reason.

:::interactive{type="check" id="good-message"}
:::
