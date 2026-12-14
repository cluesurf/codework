let pairs = [("b", 2), ("a", 1), ("c", 3)]
let sortedPairs = pairs.sorted { $0.0 < $1.0 }
let shifted = [10, 20, 30].map { $0 + 5 }
let product = [2, 3, 4].reduce(1) { $0 * $1 }

print(sortedPairs)
print(shifted)
print(product)
