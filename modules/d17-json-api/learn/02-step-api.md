## A group of routes in its own file

This example has everything in one file, so that you can run it.

```python
from flask import Blueprint, Flask

books = Blueprint("books", __name__, url_prefix="/api")

@books.get("/books")
def list_books():
    return ["Atlas", "Poems"]

app = Flask(__name__)
app.register_blueprint(books)
print(app.test_client().get("/api/books").get_json())
```

The prefix stands in front of every route of the blueprint. Without `register_blueprint`, the app does not know these routes.
