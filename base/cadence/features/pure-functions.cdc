access(all) view fun squareSum(_ a: Int, _ b: Int): Int {
    return a * a + b * b
}

// Marking a function `view` forbids state mutation and event emission at compile time.
access(all) fun main(): Int {
    return squareSum(3, 4)
}
