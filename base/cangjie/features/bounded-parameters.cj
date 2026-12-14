struct Token {}

func largest<T>(first: T, second: T): T where T <: Comparable<T> {
    if (first >= second) {
        return first
    }
    return second
}

main() {
    println(largest(7, 12))
    println(largest("apple", "pear"))
    // largest(Token(), Token()) // compile error: Token does not implement Comparable<Token>
}
