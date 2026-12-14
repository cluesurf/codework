struct Token {}

func largest<T: Comparable>(_ first: T, _ second: T) -> T {
    first >= second ? first : second
}

print(largest(7, 12))
print(largest("apple", "pear"))
// largest(Token(), Token()) fails compilation: Token does not conform to Comparable
