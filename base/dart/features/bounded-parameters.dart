T largest<T extends Comparable<Object>>(T first, T second) {
  return first.compareTo(second) >= 0 ? first : second;
}

class Token {}

void main() {
  print(largest(7, 12));
  print(largest('apple', 'pear'));
  // largest(Token(), Token()); // Compile-time error: Token does not implement Comparable.
}
