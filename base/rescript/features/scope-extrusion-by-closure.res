let makeAdder = (offset: int): (int => int) => {
  let captured = offset
  value => value + captured
}

let addSeven = makeAdder(7)
let addTen = makeAdder(10)

assert(addSeven(5) == 12)
assert(addTen(5) == 15)
Console.log((addSeven(5), addTen(5)))
