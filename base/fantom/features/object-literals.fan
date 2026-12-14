@Serializable
class User {
  Str name := ""
  Str role := ""
  Str greet() { return "Hello, $name" }
}

class ObjectLiterals {
  static Void main() {
    user := User {
      name = "Ada"
      role = "admin"
    }
    echo(user.greet())
    echo(user.role)
  }
}
