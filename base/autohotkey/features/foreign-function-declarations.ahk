#Requires AutoHotkey v2.0

CAbs(value) {
    return DllCall("msvcrt\abs", "Int", value, "CDecl Int")
}

first := CAbs(-42) ; 42
second := CAbs(17) ; 17
