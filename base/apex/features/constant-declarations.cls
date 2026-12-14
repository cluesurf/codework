public class RetryPolicy {
    public static final Integer MAX_RETRIES = 3;

    public static Integer totalAttempts(Integer extra) {
        return MAX_RETRIES + extra;
    }
}
