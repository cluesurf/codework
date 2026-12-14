class SecretCounter {
  private var _count : int = 0

  public function next() : int {
    _count += 1
    return _count
  }
}

var counter = new SecretCounter()
print(counter.next())
print(counter.next())
// counter._count // compile error: private field is not accessible outside SecretCounter
