greet = lambda name: str, punctuation: str = "!" -> str {
    "Hello, ${name}${punctuation}"
}

assert greet("Ada") == "Hello, Ada!"
assert greet("Ada", "?") == "Hello, Ada?"
