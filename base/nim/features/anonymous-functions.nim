proc makeAdder(step: int): proc(x: int): int =
  result = proc(x: int): int =
    x + step

let addFive = makeAdder(5)
echo addFive(7)
echo makeAdder(10)(3)
