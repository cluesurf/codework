class SecretCounter {
    private var count = 0

    fun next(): Int {
        count += 1
        return count
    }
}

fun main() {
    val counter = SecretCounter()
    println(counter.next())
    println(counter.next())
    // counter.count // compile error: cannot access 'count': it is private in 'SecretCounter'
}
