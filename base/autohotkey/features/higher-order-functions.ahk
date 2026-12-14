#Requires AutoHotkey v2.0

ApplyTwice(fn, value) {
    return fn(fn(value))
}

result := ApplyTwice((x) => x + 3, 4) ; 10
