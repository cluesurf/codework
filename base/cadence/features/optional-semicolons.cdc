access(all) fun sumPair(_ a: Int, _ b: Int): Int {
    let left = a + 1
    let right = b + 1
    return left + right
}

access(all) fun main(): [Int] {
    return [sumPair(3, 4), sumPair(0, 0)]
}
