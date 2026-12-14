def greet(name: str, punctuation: str = "!") -> str:
    return f"Hello, {name}{punctuation}"


assert greet("Ada") == "Hello, Ada!"
assert greet("Ada", "?") == "Hello, Ada?"
print(greet("Ada"))
print(greet("Ada", "?"))
