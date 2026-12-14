colors = [
    "red",
    "green",
    "blue",
]

joinTwo = lambda first: str, second: str, -> str {
    "${first}-${second}"
}

assert len(colors) == 3
assert joinTwo("red", "blue",) == "red-blue"
