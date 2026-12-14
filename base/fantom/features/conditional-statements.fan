class ConditionalStatements {
  static Void recordSign(Int n, Str[] log) {
    if (n > 0) {
      log.add("pos")
    } else if (n == 0) {
      log.add("zero")
    } else {
      log.add("neg")
    }
  }

  static Void main() {
    log := Str[,]
    recordSign(4, log)
    recordSign(0, log)
    recordSign(-9, log)
    echo(log)
  }
}
