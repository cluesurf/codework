func sumPositive(_ items: [Int]) -> Int {
    var total = 0
    for item in items {
        if item < 0 {
            continue
        }
        total += item
    }
    return total
}

print(sumPositive([3, -1, 4, -2, 5]))
print(sumPositive([-5, -1]))
