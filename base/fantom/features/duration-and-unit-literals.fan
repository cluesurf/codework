class DurationAndUnitLiterals {
  static Void main() {
    timeout := 2min + 30sec
    echo(timeout.toMillis)
    echo(timeout.toSec)
  }
}
