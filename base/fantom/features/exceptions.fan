class Exceptions {
  static Int parsePositive(Str text) {
    value := Int.fromStr(text)
    if (value <= 0) throw ArgErr("expected positive integer: $text")
    return value
  }

  static Int safePositive(Str text) {
    try {
      return parsePositive(text)
    } catch (Err err) {
      return 0
    }
  }

  static Void main() {
    echo(safePositive("12"))
    echo(safePositive("-4"))
  }
}
