let items = [1, 2, 3]
let doubled = items.map { $0 * 2 }
let total = doubled.reduce(0, +)
print(total)
