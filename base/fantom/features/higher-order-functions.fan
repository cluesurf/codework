class HigherOrderFunctions {
  static Int applyTwice(|Int->Int| fn, Int value) {
    return fn(fn(value))
  }

  static Void main() {
    echo(applyTwice(|Int x -> Int| { x + 3 }, 4))
    echo(applyTwice(|Int x -> Int| { x * 2 }, 3))
  }
}
