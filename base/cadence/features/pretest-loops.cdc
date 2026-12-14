access(all) fun halvings(_ start: Int): Int {
    var n = start
    var count = 0
    while n > 1 {
        n = n / 2
        count += 1
    }
    return count
}

access(all) fun main(): [Int] {
    return [halvings(16), halvings(1)]
}
