Red []

; Embed verbatim Red/System code inside a typed Red routine
add-fast: routine [
    a [integer!]
    b [integer!]
    return: [integer!]
][
    a + b
]

print add-fast 19 23  ; 42
