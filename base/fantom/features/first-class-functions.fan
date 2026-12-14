class FirstClassFunctions {
  static Int applyAll(|Int->Int|[] operations, Int start) {
    value := start
    operations.each |operation| { value = operation(value) }
    return value
  }

  static Void main() {
    addOne := |Int x -> Int| { x + 1 }
    square := |Int x -> Int| { x * x }
    echo(applyAll([addOne, square], 3))
  }
}
