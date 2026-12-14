class ConstantDeclarations {
  static const Int maxRetries := 3

  static Int totalAttempts(Int extra) {
    return maxRetries + extra
  }

  static Void main() {
    echo(totalAttempts(2))
  }
}
