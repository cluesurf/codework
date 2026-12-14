class LineComments {
  // Compute twice the supplied integer value.
  static Int doubleValue(Int n) {
    return n * 2 // multiply by 2
  }

  static Void main() {
    echo(doubleValue(6))
    echo(doubleValue(-3))
  }
}
