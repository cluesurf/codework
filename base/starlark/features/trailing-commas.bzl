COLORS = [
    "red",
    "green",
    "blue",
]

def join_two(
    first,
    second,
):
    return first + "-" + second

print(len(COLORS), join_two("red", "blue",))  # 3 red-blue
