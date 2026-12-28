## A function that answers requests

This tiny shop knows only one path.

```python
def shop(method, path, items):
    if path != "/items":
        return 404, {"error": "not found"}
    if method != "GET":
        return 405, {"error": "method not allowed"}
    return 200, items

print(shop("GET", "/items", ["tea", "rice"]))
print(shop("GET", "/cars", []))
print(shop("DELETE", "/items", []))
```

The path is checked first. The code 405 says that the path is right, but the method is not.
