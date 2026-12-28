# How the web works

## From one computer to all of them

ClientDesk runs on your computer. But Meera, the workers and 1,200 students need it too. You do not want to install it 1,200 times.

On the web, the program runs on one computer, and we call it the **server**. The browser on each phone is a **client**. The client asks, and the server answers.

:::interactive{type="picture" id="ask-and-answer"}
:::

You saw that the server does nothing until somebody asks. Each question gets exactly one answer.

## The address of a question

A web address is called a **URL**. Each part has its own job.

:::interactive{type="explore" id="url-parts"}
:::

The part after the question mark is the **query string**. It has pairs of names and values with the sign `&` between them. Python can take a URL apart:

```python
from urllib.parse import urlsplit, parse_qs

url = urlsplit("https://desk.example.com/tickets?status=open&page=2")
print(url.path)
print(parse_qs(url.query))
```

All values are lists of strings, because a name can appear more than once.

## What a request contains

A **request** has a method, a path, headers and sometimes a body. The method says what you want to do.

| Method | Meaning | Safe to repeat? |
|---|---|---|
| GET | Show me something. | Yes |
| POST | Make something new. | No |
| PATCH | Change a part. | Usually |
| DELETE | Remove something. | Yes |

**Headers** are small notes, such as "I would like to have JSON". The **body** carries data, for example the text of a new ticket.

:::interactive{type="check" id="get-or-post"}
:::

A GET request must never change anything. Browsers and search engines send GET requests whenever they like.

## The answer has a number

Each **response** begins with a **status code**. The first digit tells you almost everything.

:::interactive{type="picture" id="status-doors"}
:::

You saw the most useful rule for debugging: 4xx means that the question was wrong, and 5xx means that the server broke.

## The server forgets you

After each answer, the server forgets who you are. The web is **stateless**. So every request must bring everything that the server needs, such as a proof that you are logged in. You will build this on day 19.

:::interactive{type="scene" id="page-journey"}
:::

One page often needs many requests: one for the text, one for the style, and one for each picture.

## What you know now

- The client asks, and the server answers with a status code, headers and a body.
- GET only reads, and POST makes something new.
- 4xx points to the client, and 5xx points to the server.

:::interactive{type="sort" id="who-made-the-mistake"}
:::
