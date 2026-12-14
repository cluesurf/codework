#Requires AutoHotkey v2.0

AddOne(x) => x + 1
Square(x) => x * x

operations := [AddOne, Square]
value := 3
for op in operations {
    value := op(value)
}
; value == 16
