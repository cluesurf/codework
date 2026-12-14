#Requires AutoHotkey v2.0

SumPair(a, b) {
    left := a + 1
    right := b + 1
    return left + right
}

result := SumPair(4, 6) ; 12
