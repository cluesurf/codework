BigInteger factorial(int n) {
    BigInteger result = 1G
    for (int i = 2; i <= n; i++) {
        result *= i
    }
    return result
}

BigInteger bigPower = 2G ** 100
BigInteger fact30 = factorial(30)

assert bigPower.toString() == '1267650600228229401496703205376'
assert fact30.toString() == '265252859812191058636308480000000'
println bigPower
println fact30
