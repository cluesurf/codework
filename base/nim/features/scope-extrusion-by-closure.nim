proc makeAdder(offset: int): proc(value: int): int =
  result = proc(value: int): int =
    value + offset

let addSeven = makeAdder(7)
let addTen = makeAdder(10)
echo addSeven(5)
echo addTen(5)
