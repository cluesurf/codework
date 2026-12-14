func sumSlice(_ slice: borrowing ArraySlice<Int>) -> Int {
    slice.reduce(0, +)
}

var values = [2, 4, 6]
let total = sumSlice(values[...])
values.append(8)
print(total, values.count)
