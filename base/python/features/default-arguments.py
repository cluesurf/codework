def greet(name: str, punctuation: str = "!") -> str:
    return f"Hello, {name}{punctuation}"


print(greet("Ada"))
print(greet("Ada", "?"))
