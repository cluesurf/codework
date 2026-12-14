class BooleanValues {
  static Void main() {
    isReady := true
    hasError := false
    echo(isReady && !hasError)
    echo(!isReady || hasError)
    echo(false || (3 > 5))
    echo(true.typeof == Bool#)
    // if (1) {} // compile error: condition must be Bool
  }
}
