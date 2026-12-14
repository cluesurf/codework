#Requires AutoHotkey v2.0

SumAll(values*) {
    total := 0
    for value in values {
        total += value
    }
    return total
}

result := SumAll(1, 2, 3, 4) ; 10
