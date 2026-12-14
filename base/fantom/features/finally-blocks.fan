class FinallyBlocks {
  static Void runWithCleanup(Bool shouldFail, Str[] log) {
    try {
      log.add("open")
      if (shouldFail) throw Err("operation failed")
    } finally {
      log.add("closed")
    }
  }

  static Void main() {
    normalLog := Str[,]
    runWithCleanup(false, normalLog)
    echo(normalLog)

    failedLog := Str[,]
    try { runWithCleanup(true, failedLog) } catch (Err err) {}
    echo(failedLog)
  }
}
