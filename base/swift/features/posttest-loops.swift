func countDigits(_ value: Int) -> Int {
    var n = abs(value)
    var digits = 0
    repeat {
        n /= 10
        digits += 1
    } while n > 0
    return digits
}

print(countDigits(0))
print(countDigits(4096))
