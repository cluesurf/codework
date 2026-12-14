# Format deterministically with the official formatter: kcl fmt main.k
greet = lambda name: str -> str {
    "Hello, ${name}!"
}

greeting = greet("Ada")
assert greeting == "Hello, Ada!"
