class NestedBlockComments {
  static Int activeValue() {
    /* Outer comment wrapping a disabled block:
       /* Inner nested block comment:
          return 99
       */
       return 0
    */
    return 42
  }

  static Void main() {
    echo(activeValue())
  }
}
