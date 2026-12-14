// Flow meters every Cadence loop iteration and statement against a fixed
// computation limit: spin(5) completes within budget, while spin(100000)
// traps safely with a computation-limit exceeded error.
access(all) fun spin(_ iterations: Int): Int {
    var acc = 0
    var i = 0
    while i < iterations {
        acc += i
        i += 1
    }
    return acc
}

access(all) fun main(): Int {
    return spin(5)
}
