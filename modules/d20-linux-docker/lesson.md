# Linux, Docker and configuration

## "It works on my computer"

You send ClientDesk to the technician of Sunrise Hostels, and it does not start. The other computer has an older Python, no Flask and another folder.

:::interactive{type="picture" id="two-computers"}
:::

You saw the reason: the program needs more than its code. Today you will pack everything together.

## Most servers speak Linux

Almost all servers run **Linux**. Usually there is no mouse, only a terminal. You already know `cd`, `ls`, `mkdir` and `cat`. A few more commands take you far.

:::interactive{type="explore" id="linux-kit"}
:::

You reach a distant server with `ssh name@address`. It opens a terminal there, and everything on the way is encrypted. Before you type a command, always check **on which computer** you are.

## Who may read this file?

On Linux, every file has an owner and a group. For the owner, the group and all others, three permissions exist: read (`r`), write (`w`) and execute (`x`). In numbers, read is 4, write is 2 and execute is 1, and you add them.

:::interactive{type="picture" id="chmod-numbers"}
:::

A file with secrets should have `600`: only the owner may read and write it. Do not use `777`, even when a page on the internet recommends it. It gives everything to everybody.

## Settings come from outside

The same code should run on your computer, on a test server and at the client. Only the settings are different: the database, the secret key, the mode. An **environment variable** is a named value that the computer gives to a program.

```python
import os

os.environ["APP_ENV"] = "production"     # usually set outside
mode = os.environ.get("APP_ENV", "development")
print(mode)
```

If an important setting is missing in production, the program should stop at the start with a clear message. A program that quietly runs with a wrong key is much more dangerous.

## Pack it with Docker

An **image** is a package with a small Linux, the right Python, all packages and your code. A **container** is a running copy of an image. The recipe for an image is a file with the name `Dockerfile`.

```text
FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD ["gunicorn", "-b", "0.0.0.0:8000", "app:app"]
```

`gunicorn` is a real web server for Python. The server inside Flask is only for your own computer. Each line makes a layer, and Docker uses finished layers again.

:::interactive{type="picture" id="layers"}
:::

You saw why the requirements come before the code: the code changes often, and the packages change rarely.

## A container forgets

When you remove a container, all files inside are gone, also the database. So the data must live outside, in a **volume**. A port also needs a connection to the outside.

```text
docker build -t clientdesk .
docker run -p 8000:8000 -v desk-data:/data --env-file .env clientdesk
```

:::interactive{type="scene" id="with-volume"}
:::

The secrets come from the file `.env`, and this file never goes into Git or into the image.

## What you know now

- Linux commands and permissions are the ground under almost every server.
- Settings and secrets come from the environment.
- An image is the package, a container is the running copy, and data lives in a volume.

:::interactive{type="sort" id="image-or-outside"}
:::
