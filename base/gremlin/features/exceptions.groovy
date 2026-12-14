int parsePositive(String text) {
    int value = Integer.parseInt(text)
    if (value <= 0) {
        throw new IllegalArgumentException("Expected positive integer: ${text}")
    }
    return value
}

int parseOrZero(String text) {
    try {
        return parsePositive(text)
    } catch (IllegalArgumentException ignored) {
        return 0
    }
}

assert parseOrZero('-4') == 0
assert parseOrZero('12') == 12
