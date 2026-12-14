class RetryPolicy {
    static final int MAX_RETRIES = 3

    static int totalAttempts(int extra) {
        return MAX_RETRIES + extra
    }
}

assert RetryPolicy.MAX_RETRIES == 3
assert RetryPolicy.totalAttempts(2) == 5
println RetryPolicy.totalAttempts(2)
