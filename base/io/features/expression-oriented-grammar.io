parity := method(number,
    label := if(number % 2 == 0, "even", "odd")
    label
)

parity(4) println // even
parity(7) println // odd
