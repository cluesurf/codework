class DefaultArguments {
  static Str greet(Str name, Str punctuation := "!") {
    return "Hello, $name$punctuation"
  }

  static Void main() {
    echo(greet("Ada"))
    echo(greet("Ada", "?"))
  }
}
