class NullableTypes {
  static Str? findNick(Int id) {
    return id == 1 ? "ada" : null
  }

  static Int nickLength(Int id) {
    Str? nick := findNick(id)
    return nick != null ? nick.size : 0
  }

  static Void main() {
    echo(nickLength(1))
    echo(nickLength(9))
  }
}
