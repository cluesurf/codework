class Counter {
  Int value
  new make(Int value) { this.value = value }
  Void add(Int delta) { value += delta }
}

class ImplicitReceiver {
  static Void main() {
    counter := Counter(10).with {
      add(5)
      add(3)
    }
    echo(counter.value)
  }
}
