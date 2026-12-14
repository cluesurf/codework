def makeAdder = { int step ->
    { int value -> value + step }
}

def addFive = makeAdder(5)
assert addFive(7) == 12
