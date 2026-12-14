#Requires AutoHotkey v2.0

CountDigits(n) {
    digits := 0
    loop {
        digits += 1
        n := n // 10
    } until n = 0
    return digits
}

oneDigit := CountDigits(0)    ; 1
fourDigits := CountDigits(2048) ; 4
