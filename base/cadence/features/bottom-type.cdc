access(all) fun fail(_ message: String): Never {
    panic(message)
}

access(all) fun requirePositive(_ n: Int): Int {
    if n > 0 {
        return n
    } else {
        fail("expected a positive integer")
    }
}

access(all) fun main(): Int {
    return requirePositive(8)
}
