import "array"

makeAdder = (step) => (value) => value + step
addFive = makeAdder(step: 5)

array.from(rows: [{ sum: addFive(value: 7) }]) |> yield(name: "closure")
