makeAdder = lambda step: int {
    lambda x: int -> int {
        x + step
    }
}

addFive = makeAdder(5)
assert addFive(7) == 12
assert makeAdder(10)(3) == 13
