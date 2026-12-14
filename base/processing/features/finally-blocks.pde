void runWithCleanup(boolean shouldFail, StringList log) {
  try {
    log.append("open");
    if (shouldFail) {
      throw new RuntimeException("operation failed");
    }
  } finally {
    log.append("closed");
  }
}
