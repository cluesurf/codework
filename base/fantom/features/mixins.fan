mixin Timestamped {
  Str tag(Str text) { return "[2026] $text" }
}

class Note : Timestamped {}

class Alert : Timestamped {}

class Mixins {
  static Void main() {
    echo(Note().tag("hello"))
    echo(Alert().tag("disk"))
  }
}
