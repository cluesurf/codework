fun main() {
    val isReady: Boolean = true
    val hasError: Boolean = false
    println(isReady && !hasError)
    println(!isReady || hasError)
    println(false || (3 > 5))
    println(isReady is Boolean)
    // if (1) {} // compile error: Int is not implicitly convertible to Boolean
}
