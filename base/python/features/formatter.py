# Format into canonical PEP 8 style: ruff format main.py  (or: black main.py)
def greet(name: str) -> str:
    return f"Hello, {name}!"


print(greet("Ada"))
