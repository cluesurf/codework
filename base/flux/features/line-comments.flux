import "array"

// Multiplies the input integer by two.
doubleValue = (n) => {
    return 2 * n // scale value by 2
}

array.from(rows: [{ doubled: doubleValue(n: 21) }]) |> yield(name: "result")
