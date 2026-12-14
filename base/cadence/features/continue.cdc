access(all) fun sumPositive(_ items: [Int]): Int {
    var total = 0
    for item in items {
        if item < 0 {
            continue
        }
        total += item
    }
    return total
}

access(all) fun main(): [Int] {
    return [
        sumPositive([3, -1, 4, -2, 5]),
        sumPositive([-5, -1])
    ]
}
