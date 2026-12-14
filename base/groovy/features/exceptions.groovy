int parsePositive(String text) {
    int value = Integer.parseInt(text)
    if (value <= 0) {
        throw new IllegalArgumentException("expected positive integer, got ${value}")
    }
    return value
}

int safePositive(String text) {
    try {
        return parsePositive(text)
    } catch (IllegalArgumentException ignored) {
        return 0
    }
}

assert safePositive('12') == 12
assert safePositive('-4') == 0
println([safePositive('12'), safePositive('-4')])
