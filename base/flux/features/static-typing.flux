import "array"

// Flux statically infers (unitPrice: int, quantity: int) => int before execution.
lineTotal = (unitPrice, quantity) => int(v: unitPrice) * int(v: quantity)

array.from(rows: [{ total: lineTotal(unitPrice: 15, quantity: 3) }])
    |> yield(name: "line_total")
