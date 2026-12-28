## Settings from a dictionary

The function gets the environment as a value, so a test can give it any dictionary.

```python
def settings(env):
    return {
        "port": int(env.get("PORT", "5000")),
        "is_test": env.get("MODE") == "test",
    }

print(settings({}))
print(settings({"PORT": "80", "MODE": "test"}))
```

In a Dockerfile, a line with two signs `&&` runs the next command only when the one before worked:

```text
RUN useradd cook && mkdir /recipes && chown cook /recipes
USER cook
```

From the line `USER` on, everything runs as this user.
