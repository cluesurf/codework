def makeAdder(step :int) {
    return fn x :int { x + step }
}

def addFive := makeAdder(5)
println(addFive(7))
