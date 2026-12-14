class Token

fun <T : Comparable<T>> largest(first: T, second: T): T =
    if (first >= second) first else second

fun main() {
    println(largest(7, 12))
    println(largest("apple", "pear"))
    // largest(Token(), Token()) // compile error: Token does not satisfy Comparable<Token>
}
