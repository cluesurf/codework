colors = [
    "red",
    "green",
    "blue",
]


def join_two(
    first: str,
    second: str,
) -> str:
    return f"{first}-{second}"


result = join_two(
    "red",
    "blue",
)
assert len(colors) == 3
assert result == "red-blue"
print(len(colors), result)
