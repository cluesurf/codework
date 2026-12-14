# Pyright / Pylsp reports hover signature (name: str) -> str
# and resolves go-to-definition directly to greet below.
def greet(name: str) -> str:
    return f"Hello, {name}!"


print(greet("Ada"))
