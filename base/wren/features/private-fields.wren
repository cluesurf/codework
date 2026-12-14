class SecretCounter {
  construct new() {
    _count = 0
  }
  next() {
    _count = _count + 1
    return _count
  }
}

var counter = SecretCounter.new()
System.print(counter.next())
System.print(counter.next())
// Direct access to counter._count outside the class is rejected
