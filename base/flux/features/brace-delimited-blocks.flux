import "array"

clamp = (value, low, high) => {
    bounded = if value < low then
        low
    else if value > high then
        high
    else
        value
    return bounded
}

array.from(rows: [
    { input: -5, output: clamp(value: -5, low: 0, high: 10) },
    { input: 4, output: clamp(value: 4, low: 0, high: 10) },
    { input: 25, output: clamp(value: 25, low: 0, high: 10) },
]) |> yield(name: "clamped")
