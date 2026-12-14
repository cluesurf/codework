import "array"

// Flux user functions are pure expressions with no mutable global state or console I/O.
squareSum = (a, b) => a * a + b * b

first = squareSum(a: 3, b: 4)
second = squareSum(a: 3, b: 4)

array.from(rows: [{ value: first, referentiallyTransparent: first == second }])
    |> yield(name: "pure")
