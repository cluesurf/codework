import "array"

colors = [
    "red",
    "green",
    "blue",
]

joinTwo = (
    first,
    second,
) => "${first}-${second}"

array.from(rows: [
    { count: length(arr: colors), pair: joinTwo(first: colors[0], second: colors[2]) },
]) |> yield(name: "trailing_commas")
