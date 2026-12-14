// The @Js facet compiles this same Fantom class to both JVM fcode and JavaScript.
@Js
class Greeter {
  static Str greet(Str name) {
    return "Hello, $name!"
  }

  static Void main() {
    echo(greet("Ada"))
  }
}
