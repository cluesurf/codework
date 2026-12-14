class NullCoalescing {
  static Int resolveTimeout(Int? timeout) {
    return timeout ?: 30
  }

  static Void main() {
    echo(resolveTimeout(null))
    echo(resolveTimeout(0))
    echo(resolveTimeout(10))
  }
}
