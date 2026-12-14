import "array"

applyTwice = (fn, value) => fn(x: fn(x: value))
result = applyTwice(fn: (x) => x + 3, value: 4)

array.from(rows: [{ result: result }]) |> yield(name: "applied")
