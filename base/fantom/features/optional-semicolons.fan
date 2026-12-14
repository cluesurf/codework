class OptionalSemicolons {
  static Int sumPair(Int a, Int b) {
    left := a + 1
    right := b + 1
    return left + right
  }

  static Void main() {
    echo(sumPair(3, 4))
    echo(sumPair(0, 0))
  }
}
