// Register +++ at precedence 2 so it binds tighter than + (precedence 3).
OperatorTable addOperator("+++", 2)

Number setSlot("+++", method(other,
    self * other + 1
))

// Operator shuffling runs at parse time, so evaluate with doString after registration.
doString("1 + 2 +++ 3") println // 8
doString("2 +++ 3 + 1") println // 8
