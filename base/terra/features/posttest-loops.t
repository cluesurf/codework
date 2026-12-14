terra countDigits(n : int) : int
    var digits = 0
    repeat
        n = n / 10
        digits = digits + 1
    until n == 0
    return digits
end

print(countDigits(0), countDigits(4096))
