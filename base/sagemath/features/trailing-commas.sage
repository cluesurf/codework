colors = [
    "red",
    "green",
    "blue",
]


def join_two(
    first,
    second,
):
    return f"{first}-{second}"


assert len(colors) == 3
assert join_two("red", "blue",) == "red-blue"
print(len(colors), join_two("red", "blue",))
