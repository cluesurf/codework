Counter := Object clone do(
    double := method(number, number * 2)
)

awaitEventualDouble := method(number,
    counter := Counter clone
    future := counter @double(number)
    resolved := nil
    callback := block(value, resolved = value)
    callback call(future asNumber)
    resolved
)

awaitEventualDouble(21) println // 42
