import "array"

parityLabel = (n) => {
    label = if n % 2 == 0 then "even" else "odd"
    return label
}

array.from(rows: [
    { n: 4, label: parityLabel(n: 4) },
    { n: 7, label: parityLabel(n: 7) },
]) |> yield(name: "parity")
