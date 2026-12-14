class NullSafety {
  static Str? findCity(Str code) {
    return code == "BKY" ? "Berkeley" : null
  }

  static Str cityOrUnknown(Str code) {
    return findCity(code) ?: "unknown"
  }

  static Void main() {
    echo(cityOrUnknown("BKY"))
    echo(cityOrUnknown("ZZZ"))
  }
}
