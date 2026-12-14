import java.math.BigInteger

fun factorial(n: Int): BigInteger {
    var result = BigInteger.ONE
    for (value in 2..n) {
        result = result.multiply(BigInteger.valueOf(value.toLong()))
    }
    return result
}

fun main() {
    println(BigInteger.TWO.pow(100))
    println(factorial(30))
}
