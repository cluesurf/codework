#Requires AutoHotkey v2.0

Halvings(n) {
    steps := 0
    while n > 1 {
        n := n // 2
        steps += 1
    }
    return steps
}

zeroSteps := Halvings(1)  ; 0
fourSteps := Halvings(16) ; 4
