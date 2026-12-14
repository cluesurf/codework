#Requires AutoHotkey v2.0

SwapValues(&left, &right) {
    temp := left
    left := right
    right := temp
}

alpha := 10
beta := 25
SwapValues(&alpha, &beta)
; alpha == 25, beta == 10
