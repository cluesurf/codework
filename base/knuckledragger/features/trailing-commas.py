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


assert len(colors) == 3
assert join_two(colors[0], colors[2]) == "red-blue"
