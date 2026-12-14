Closure<Integer> makeAdder(int offset) {
    int captured = offset
    return { int value -> value + captured }
}

def addSeven = makeAdder(7)
def addTen = makeAdder(10)

assert addSeven(5) == 12
assert addTen(5) == 15
println([addSeven(5), addTen(5)])
