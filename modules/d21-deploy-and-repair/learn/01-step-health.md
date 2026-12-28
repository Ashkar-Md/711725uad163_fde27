## Work before and after each request

Flask can call your functions around every request.

```python
from flask import Flask, request

app = Flask(__name__)

def count_visits(app, seen):
    @app.after_request
    def remember(response):
        seen.append((request.path, response.status_code))
        return response

seen = []
count_visits(app, seen)
c = app.test_client()
c.get("/a")
c.get("/b?x=1")
print(seen)
```

The function must return the response. The path has no query string, so private words in the address do not get into the list.
