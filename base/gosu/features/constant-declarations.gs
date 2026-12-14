class RetryPolicy {
  public static final var MAX_RETRIES : int = 3

  public static function totalAttempts(extra : int) : int {
    return MAX_RETRIES + extra
  }
}

print(RetryPolicy.totalAttempts(2))
