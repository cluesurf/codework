class AnonymousFunctions {
  static |Int->Int| makeAdder(Int step) {
    return |Int x -> Int| { x + step }
  }

  static Void main() {
    addFive := makeAdder(5)
    echo(addFive(7))
    echo(makeAdder(10)(3))
  }
}
