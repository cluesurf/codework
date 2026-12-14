class LexicalScope {
  static const Int base := 10

  static Int addBase(Int x) {
    return x + base
  }

  static Int callFromInnerScope() {
    base := 100
    result := addBase(5)
    echo("caller base=$base addBase(5)=$result")
    return result
  }

  static Void main() {
    echo(callFromInnerScope())
  }
}
