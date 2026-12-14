import "array"

nums = [1, 2, 3]
doubled = array.map(arr: nums, fn: (x) => ({ _value: x * 2 }))

array.from(rows: doubled)
    |> sum()
    |> yield(name: "doubled_sum")
