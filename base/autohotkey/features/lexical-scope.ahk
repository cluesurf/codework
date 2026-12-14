#Requires AutoHotkey v2.0

base := 10

AddBase(x) {
    return x + base
}

Caller() {
    base := 100
    return AddBase(5)
}

result := Caller() ; 15
