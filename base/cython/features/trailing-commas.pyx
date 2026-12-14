# cython: language_level=3

colors = [
    "red",
    "green",
    "blue",
]


cpdef str join_two(
    str first,
    str second,
):
    return f"{first}-{second}"


print(len(colors))
print(join_two("red", "blue",))
