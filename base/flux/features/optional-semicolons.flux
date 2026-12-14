import "array"

sumPair = (a, b) => {
    left = a + 1
    right = b + 1
    return left + right
}

array.from(rows: [{ total: sumPair(a: 4, b: 9) }]) |> yield(name: "sum")
