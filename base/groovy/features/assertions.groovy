int positiveRatio(int numerator, int denominator) {
    assert denominator > 0 : "denominator must be positive, got ${denominator}"
    return numerator.intdiv(denominator) as int
}

assert positiveRatio(10, 2) == 5
try {
    positiveRatio(10, 0)
    assert false
} catch (AssertionError error) {
    println error.message.readLines().first()
}
