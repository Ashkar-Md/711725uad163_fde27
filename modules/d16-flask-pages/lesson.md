# Pages and forms with Flask

## The framework does the boring part

Yesterday, you split the path and compared the method by hand. A **framework** does this work for you, and thousands of people have tested it. **Flask** is a small framework for Python. A path with its function is called a **route**.

:::interactive{type="picture" id="route-signs"}
:::

You saw that each address leads to one function, and that unknown addresses get 404 without any work from you.

## Your first website

```python
from flask import Flask

app = Flask(__name__)

@app.route("/")
def home():
    return "Hello from ClientDesk"

@app.route("/tickets/<int:id>")
def show(id):
    return f"This is ticket {id}"

client = app.test_client()
print(client.get("/tickets/7").get_data(as_text=True))
print(client.get("/tickets/abc").status_code)
```

The line with `@` stands directly above the function and connects it to the address. `<int:id>` accepts only numbers and gives the number to the function. The **test client** sends requests without a browser, so you can check your site quickly.

## Keep HTML out of Python

A page is a text in **HTML**. If you glue HTML together in Python, the code becomes hard to read. A **template** is an HTML file with gaps, and `render_template` fills them.

:::interactive{type="compare" id="html-two-ways"}
:::

Templates know two signs: two curly brackets show a value, and a curly bracket with a percent sign runs a `for` or an `if`. The files live in the folder `templates`.

Templates also protect you. If a student writes `<script>` into a title, the template shows it as text and does not run it.

## Forms bring data in

A form sends its values with POST. In Flask, `request.form` holds them as strings. Each field of the form has a `name`, and this name is the key.

:::interactive{type="scene" id="form-journey"}
:::

After a good form, answer with a **redirect**. The browser then loads the next page with GET. Without a redirect, pressing F5 sends the form again, and you get the same ticket twice.

## Never trust a form

The browser can check a field, but anybody can send a request without your page. You used `curl` yesterday to do this. So the server must check every value again.

When a value is wrong, show the form again with a clear message, keep what the user typed, and send the status 400.

:::interactive{type="picture" id="kind-form"}
:::

You saw that a good form does not throw away the work of the user.

## Open the database for each request

A real server answers many requests at the same time. Each request should open its own connection and close it at the end. The small file `desk.py` in your project does this, and you only call `desk()`.

:::interactive{type="check" id="debug-mode"}
:::

## What you know now

- A route connects an address and a function.
- Templates keep HTML apart and show dangerous text safely.
- Check on the server, answer mistakes with 400, and redirect after success.

:::interactive{type="sort" id="where-does-it-go"}
:::
