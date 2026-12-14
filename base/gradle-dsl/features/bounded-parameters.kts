fun <T : Comparable<T>> largest(first: T, second: T): T =
    if (first >= second) first else second

class Token

println(largest(7, 12))
println(largest("apple", "pear"))
// largest(Token(), Token()) // compile-time error: Token does not satisfy Comparable<Token>
