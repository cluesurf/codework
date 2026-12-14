maskA := "1100" fromBase(2)
maskB := "1010" fromBase(2)

andResult := maskA & maskB
orResult := maskA | maskB
xorResult := maskA ^ maskB
notResult := maskA bitwiseComplement & 15

list(andResult, orResult, xorResult, notResult) println // list(8, 14, 6, 3)
