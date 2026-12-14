class MultilineStrings {
  static Void main() {
    address :=
      "Line 1
       Line 2"
    lines := address.splitLines
    echo(lines.size)
  }
}
