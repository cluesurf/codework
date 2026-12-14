access(all) fun sum(_ values: [Int]): Int {
    var total = 0
    for value in values {
        total += value
    }
    return total
}

access(all) fun main(): Int {
    let items = [10, 20, 30, 40, 50]
    let middle = items.slice(from: 1, upTo: 4)
    return sum(middle)
}
