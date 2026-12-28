# Logins, permissions and attacks

## Two different questions

At the moment, everybody can close every ticket. Two questions must be answered before the server does something important:

- **Authentication**: Who are you?
- **Authorization**: Are you allowed to do this?

:::interactive{type="picture" id="two-doors"}
:::

You saw that a known person can still be stopped at the second door. Many programs forget this door.

## Never save a password

One day somebody may copy your database. If the passwords stand there, the thief can open every account, and often also the email of the same people.

A **hash** turns a text into a long number. The same text always gives the same hash, but nobody can calculate back from the hash to the text.

```python
import hashlib

print(hashlib.sha256(b"lotus123").hexdigest()[:16])
print(hashlib.sha256(b"lotus124").hexdigest()[:16])
```

One small change gives a completely different hash. At the login, you compute the hash of the typed password and compare it with the saved one.

## Salt and slowness

A simple hash is not enough. Thieves have lists with the hashes of millions of common passwords. So each user gets a random text, the **salt**, which is mixed into the password. Then two users with the same password have different hashes.

The hash must also be slow. You need it once for each login, but a thief needs it for every guess.

:::interactive{type="picture" id="guessing"}
:::

You saw what a slow hash does to the thief. In real projects, use ready functions such as `generate_password_hash` from the package `werkzeug`. It comes with Flask.

## The server remembers with a cookie

You know that the server forgets you after each answer. After the login, it gives your browser a **cookie**, a small text that the browser sends with every request. Flask signs this cookie with a `SECRET_KEY`. So a user can read it, but cannot change it without being noticed.

```python
from flask import Flask, session

app = Flask(__name__)
app.config["SECRET_KEY"] = "only-for-this-example"

@app.get("/login")
def login():
    session["name"] = "Asha"
    return "welcome"

@app.get("/me")
def me():
    return session.get("name", "I do not know you")

c = app.test_client()
print(c.get("/me").get_data(as_text=True))
c.get("/login")
print(c.get("/me").get_data(as_text=True))
```

In Flask, `session` works like a dictionary for each user. Do not put secrets into it, because the user can read it.

## Check on the server, for every request

Hiding a button is not protection. Anybody can send the request without the button. So each route checks the permission itself.

Also check whose data it is. If `/bills/7` is my bill, what happens when I type `/bills/8`? This hole is called **IDOR**, and it is one of the most common holes in the world.

:::interactive{type="scene" id="other-bill"}
:::

The code 401 means "I do not know you", and 403 means "I know you, but you may not do this".

## The attacks that you know now

:::interactive{type="explore" id="attack-list"}
:::

Give each person only the permissions that the work needs. This rule is called **least privilege**. When an account is stolen, the damage stays small.

## What you know now

- First ask who it is, and then ask whether it is allowed.
- Save a slow hash with a salt, and never the password.
- Every route checks the permission and the owner on the server.

:::interactive{type="sort" id="which-code"}
:::
