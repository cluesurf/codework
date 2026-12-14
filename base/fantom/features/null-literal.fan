class NullLiteral {
  static Str displayName(Str? nickname) {
    return nickname != null ? nickname : "guest"
  }

  static Void main() {
    Str? nickname := null
    echo(displayName(nickname))
    echo(displayName("Ada"))
  }
}
