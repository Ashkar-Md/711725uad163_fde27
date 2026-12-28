# Build an API for other programs

## The next user is a program

The accounts office has its own program. It wants to read the tickets every hour. A web page is made for eyes, and a program would have to search through HTML. After the next change of the page, it would break.

An **API** is a set of addresses for programs. It sends only data, usually as JSON.

:::interactive{type="picture" id="plug-and-socket"}
:::

You saw that the page can change every week, but the API must stay the same. It is a promise.

## Nouns in the path, verbs in the method

The address names a thing, and the method says what to do with it. This style is called **REST**.

| Request | Meaning |
|---|---|
| `GET /api/tickets` | Give me the list. |
| `POST /api/tickets` | Make a new ticket. |
| `GET /api/tickets/7` | Give me ticket 7. |
| `PATCH /api/tickets/7` | Change some fields of ticket 7. |

So there is no address such as `/api/getTicket` or `/api/deleteTicketNow`. A developer who knows one part can guess the others.

:::interactive{type="sort" id="good-address"}
:::

## JSON in and JSON out

In Flask, a route can return a dictionary or a list, and Flask makes JSON from it. `request.get_json(silent=True)` reads the body. With `silent=True`, you get `None` for broken JSON, and you can answer with your own message.

```python
from flask import Flask, request

app = Flask(__name__)

@app.post("/api/items")
def add():
    data = request.get_json(silent=True)
    if not isinstance(data, dict):
        return {"error": "send a JSON object"}, 400
    return {"name": data.get("name")}, 201

c = app.test_client()
print(c.post("/api/items", json={"name": "Lamp"}).get_json())
print(c.post("/api/items", data="oops").status_code)
```

`@app.post` is a short form of `@app.route` with the method POST.

## Errors that help

The developer on the other side sees only your answer. "Bad request" does not help. Say which field is wrong and what you expect. Use the same form for every error, so the other program can handle all of them in one place.

:::interactive{type="compare" id="helpful-error"}
:::

## Large lists come in pages

One day there will be 50,000 tickets. If you send all of them, the answer is slow for everybody. **Pagination** sends a small part, and it says how to get the next one.

:::interactive{type="picture" id="page-by-page"}
:::

You saw that the number of requests grows when the pages are small. A size of 50 to 100 is a common choice.

## Do not break your promise

Other people build on your API. You may **add** a field, because old programs ignore it. But if you rename or remove a field, their programs stop. For such a change, make a second version, such as `/api/v2/tickets`, and give everybody time to move.

:::interactive{type="check" id="breaking-change"}
:::

## What you know now

- A page is for people, and an API is for programs.
- The path has nouns, and the method is the verb.
- Every error has the same form and says what to repair.
- Adding is safe, but renaming breaks other programs.

:::interactive{type="explore" id="api-doc"}
:::
