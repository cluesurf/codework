fun halvings(start: Int): Int {
    var n = start
    var steps = 0
    while (n > 1) {
        n /= 2
        steps += 1
    }
    return steps
}

fun main() {
    println(halvings(16))
    println(halvings(1))
}
