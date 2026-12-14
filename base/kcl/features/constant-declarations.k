MAX_RETRIES: int = 3

totalAttempts = lambda extra: int -> int {
    MAX_RETRIES + extra
}

assert totalAttempts(2) == 5
