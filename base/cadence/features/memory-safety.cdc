access(all) fun sumSlice(_ sliceRef: &[Int]): Int {
    var total = 0
    for item in sliceRef {
        total += item
    }
    return total
}

access(all) fun main(): [Int] {
    var numbers: [Int] = [2, 4, 6]
    let total = sumSlice(&numbers as &[Int])
    numbers.append(8)
    return [total, numbers.length]
}
