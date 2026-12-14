func makeAdder(step)
    return eval("return func(x) { return x + " + step + " }")

addFive = makeAdder(5)
see call addFive(7) + nl
