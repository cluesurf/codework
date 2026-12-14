#Requires AutoHotkey v2.0

MakeAdder(step) {
    return (value) => value + step
}

addFive := MakeAdder(5)
result := addFive(7) ; 12
