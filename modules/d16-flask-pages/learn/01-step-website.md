## One route for showing and reading a form

This guest book has the same shape as your task.

```python
from flask import Flask, redirect, request

app = Flask(__name__)
names = []

@app.route("/guests", methods=["GET", "POST"])
def guests():
    if request.method == "GET":
        return ", ".join(names)
    name = request.form.get("name", "").strip()
    if name == "":
        return "Please write your name.", 400
    names.append(name)
    return redirect("/guests")

c = app.test_client()
print(c.post("/guests", data={"name": "Ravi"}).status_code)
print(c.post("/guests", data={}).status_code)
print(c.get("/guests").get_data(as_text=True))
```

The code 302 is the redirect. For a whole page, return `render_template("page.html", names=names)`.
