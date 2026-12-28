## Join results from two helpers

`update` puts the values of one dictionary into another one.

```python
def price(item):
    return {"price": 40, "from": "list"}

def stock(item):
    return ["shelf 3"]

result = {"item": "tea", "place": None}
result.update(price("tea"))
places = stock("tea")
if places:
    result["place"] = places[0]
print(result)
```

The start values stay when a helper finds nothing. So the answer always has the same fields.
