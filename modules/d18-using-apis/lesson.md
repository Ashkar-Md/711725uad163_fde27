# Use the APIs of others

## The other side can fail

Meera wants a text message for each urgent ticket. You do not send it yourself. A company offers this service through an API, and your program calls it.

Now your program depends on a computer that you cannot control. It can be slow, busy or offline.

:::interactive{type="picture" id="waiting-line"}
:::

You saw that one slow partner can stop your own program. So every call needs a **timeout**, which is the longest time that you wait.

## A call and its key

The other side must know who you are. It gives you an **API key**, a long secret text. You send it in a header. Never write it into your code, because everybody who sees the code could send messages at your cost.

```python no-run
import json, os, urllib.request

request = urllib.request.Request(
    "https://sms.example.com/messages",
    data=json.dumps({"to": "+91...", "text": "Water in room 12"}).encode(),
    headers={"Authorization": "Bearer " + os.environ["SMS_KEY"],
             "Content-Type": "application/json"},
)
with urllib.request.urlopen(request, timeout=5) as answer:
    print(answer.status, json.load(answer))
```

The key comes from the environment of the computer, and not from the file. Many teams use the package `requests` for such calls, and the ideas are the same.

:::interactive{type="check" id="key-in-git"}
:::

## When to try again

Some problems pass by themselves, and others never do. Look at the kind of the problem:

- A timeout, 500, 502, 503 or 429 can pass. Wait, and try again.
- 400, 401 or 404 will not pass. The same request gives the same answer, so stop and repair it.

If you try again at once, you make a busy server even busier. Wait longer each time: 1, 2, 4, 8 seconds. This is called **exponential backoff**.

:::interactive{type="picture" id="backoff"}
:::

You saw that the waiting time doubles. After a few tries, stop and tell somebody.

## A timeout is not a no

You sent "pay 500 rupees", and no answer came. Did the payment happen? You cannot know. If you send it again, the client may pay twice.

:::interactive{type="scene" id="lost-answer"}
:::

The cure is an **idempotency key**. You send the same number with both tries, and the other side does the work only once.

## Do not ask too often

Most APIs have a **rate limit**, for example 60 requests per minute. Above it, you get the code 429. The header `Retry-After` can tell you how many seconds to wait.

Often you do not need the request at all. Keep the answer for some minutes in a **cache**, and use it again.

:::interactive{type="lab" id="cache-lab"}
:::

## Let them call you

Asking every minute "is there something new?" is a waste. With a **webhook**, the other side sends a request to **your** server when something happens.

But anybody can send a request to your address. So the sender adds a **signature**, which is made from the message and a common secret. You compute it again and compare.

:::interactive{type="picture" id="seal"}
:::

You saw that a changed message no longer fits the seal. The same message can also come twice, so remember its ID.

## What you know now

- Every call needs a timeout.
- Try again only for problems that can pass, and wait longer each time.
- Keys stay out of the code.
- Check the signature of every webhook, and expect the same message twice.

:::interactive{type="sort" id="again-or-not"}
:::
