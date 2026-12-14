func makeAdder(step) {
    return fn(x) -> x + step
}

addFive = makeAdder(5)
print(addFive(7))
