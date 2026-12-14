module [colors, join_two]

colors : List Str
colors = [
    "red",
    "green",
    "blue",
]

join_two : Str, Str -> Str
join_two = |
    first,
    second,
|
    "$(first)-$(second)"

expect List.len(colors) == 3
expect join_two("red", "blue",) == "red-blue"
