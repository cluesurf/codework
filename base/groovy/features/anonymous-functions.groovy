Closure<Integer> makeAdder(int step) {
    return { int value -> value + step }
}

def addFive = makeAdder(5)
assert addFive(7) == 12
assert makeAdder(10)(3) == 13
println([addFive(7), makeAdder(10)(3)])
