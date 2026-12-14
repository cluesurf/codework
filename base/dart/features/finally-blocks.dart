void runWithCleanup(bool shouldFail, List<String> log) {
  try {
    log.add('open');
    if (shouldFail) {
      throw StateError('operation failed');
    }
  } finally {
    log.add('closed');
  }
}

void main() {
  final okLog = <String>[];
  runWithCleanup(false, okLog);
  print(okLog);

  final failLog = <String>[];
  try {
    runWithCleanup(true, failLog);
  } on StateError {
    print(failLog);
  }
}
