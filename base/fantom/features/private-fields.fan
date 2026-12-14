class SecretCounter {
  private Int count := 0

  Int next() {
    count += 1
    return count
  }
}

class PrivateFields {
  static Void main() {
    counter := SecretCounter()
    echo(counter.next())
    echo(counter.next())
    // counter.count // compile error: private field
  }
}
