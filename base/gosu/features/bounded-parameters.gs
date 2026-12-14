class Token {
}

function largest<T extends Comparable<T>>(first : T, second : T) : T {
  return first.compareTo(second) >= 0 ? first : second
}

print(largest(7, 12))
print(largest("apple", "pear"))
// largest(new Token(), new Token()) // compile error: Token does not extend Comparable
