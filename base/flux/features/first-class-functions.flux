import "array"

addOne = (x) => x + 1
square = (x) => x * x
operations = [addOne, square]

first = operations[0]
second = operations[1]
result = second(x: first(x: 3))

array.from(rows: [{ output: result }]) |> yield(name: "pipeline")
