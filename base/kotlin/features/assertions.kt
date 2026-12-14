// Enable JVM runtime assertions with: java -ea -jar assertions.jar
fun positiveRatio(numerator: Int, denominator: Int): Int {
    assert(denominator > 0) { "denominator must be positive" }
    return numerator / denominator
}

fun main() {
    println(positiveRatio(10, 2))
}
