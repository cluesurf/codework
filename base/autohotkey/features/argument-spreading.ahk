#Requires AutoHotkey v2.0

SumThree(first, second, third) {
    return first + second + third
}

numbers := [4, 5, 6]
result := SumThree(numbers*) ; 15
