const MAX_RETRIES: Int = 3;

fun totalAttempts(extra: Int): Int {
    return MAX_RETRIES + extra;
}
