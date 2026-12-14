MAX_RETRIES: con 3;

totalAttempts(extra: int): int {
    return MAX_RETRIES + extra;
}

check(): int {
    return totalAttempts(2); # 5
}
