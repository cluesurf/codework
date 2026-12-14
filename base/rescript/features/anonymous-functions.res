let makeAdder = (step: int): (int => int) => value => value + step

let addFive = makeAdder(5)

assert(addFive(7) == 12)
assert(makeAdder(10)(3) == 13)
Console.log((addFive(7), makeAdder(10)(3)))
