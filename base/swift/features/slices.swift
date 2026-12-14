let items = [10, 20, 30, 40, 50]
let middle = items[1..<4]
let total = middle.reduce(0, +)

print(Array(middle))
print(total)
