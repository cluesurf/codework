#Requires AutoHotkey v2.0

SumPositive(items) {
    total := 0
    for item in items {
        if item < 0 {
            continue
        }
        total += item
    }
    return total
}

result := SumPositive([3, -1, 4, -2, 5]) ; 12
