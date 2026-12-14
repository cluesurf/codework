Red []

; Red/System routine enforces static integer types at compile time
line-total: routine [
    unit-price [integer!]
    quantity [integer!]
    return: [integer!]
][
    unit-price * quantity
]

print line-total 15 3  ; 45
