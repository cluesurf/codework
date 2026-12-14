access(all) fun main(): Int {
    let numbers = [1, 2, 3]
    var doubled: [Int] = []
    var total = 0
    for n in numbers {
        let value = n * 2
        doubled.append(value)
        total += value
    }
    return total
}
