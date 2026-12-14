// Doubles the input integer and preserves its sign.
access(all) fun doubleValue(_ n: Int): Int {
    return 2 * n // multiply by 2
}

access(all) fun main(): [Int] {
    return [doubleValue(6), doubleValue(-3)]
}
