contract RetryPolicy {
  const MAX_RETRIES: u64 = 3;

  fn totalAttempts(extra: u64) -> u64 {
    return MAX_RETRIES + extra;
  }

  entry verify_attempts() {
    guard totalAttempts(2) == 5;
  }
}
