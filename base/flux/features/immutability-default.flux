import "array"

// All Flux bindings are immutable by default; state advances via new bindings.
base = 10
next = base + 5
stepOne = 1
stepTwo = stepOne + 1

array.from(rows: [
    { base: base, next: next, counter: stepTwo },
]) |> yield(name: "immutable_bindings")
