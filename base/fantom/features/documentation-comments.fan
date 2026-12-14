** Numeric helper methods with structured Fandoc comments.
class DocumentationComments {
  **
  ** Multiply an integer by two.
  ** - 'n': input integer value
  ** - returns: twice the input value
  **
  static Int double(Int n) {
    return n * 2
  }

  static Void main() {
    echo(double(6))
  }
}
