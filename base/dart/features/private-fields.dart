class SecretCounter {
  int _count = 0;

  int next() {
    _count++;
    return _count;
  }
}

void main() {
  final counter = SecretCounter();
  print(counter.next());
  print(counter.next());
  // Accessing counter._count from outside this library is a compile-time error.
}
