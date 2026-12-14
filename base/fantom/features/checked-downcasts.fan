class CheckedDowncasts {
  static Int stringLengthOrMinusOne(Obj? value) {
    text := value as Str
    return text != null ? text.size : -1
  }

  static Void main() {
    echo(stringLengthOrMinusOne("hello"))
    echo(stringLengthOrMinusOne(42))
  }
}
