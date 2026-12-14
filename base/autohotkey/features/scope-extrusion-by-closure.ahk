#Requires AutoHotkey v2.0

MakeAdder(offset) {
    return (value) => value + offset
}

addEight := MakeAdder(8)
result := addEight(12) ; 20
