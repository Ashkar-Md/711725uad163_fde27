## A check that stops the request

A function with a star takes any number of values. `abort` ends the request at once.

```python
from flask import Flask, abort, session

app = Flask(__name__)
app.config["SECRET_KEY"] = "example"

def only(*names):
    if session.get("name") not in names:
        abort(403)

@app.get("/enter/<name>")
def enter(name):
    session["name"] = name
    return "hello"

@app.get("/kitchen")
def kitchen():
    only("Cook", "Helper")
    return "soup"

c = app.test_client()
print(c.get("/kitchen").status_code)
c.get("/enter/Cook")
print(c.get("/kitchen").get_data(as_text=True))
```

The route needs one line for the check, and the code below it runs only for allowed people.
