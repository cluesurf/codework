let addOne = (x: int): int => x + 1
let square = (x: int): int => x * x

let applyAll = (operations: array<int => int>, initial: int): int =>
  operations->Array.reduce(initial, (acc, operation) => operation(acc))

let result = applyAll([addOne, square], 3)
assert(result == 16)
Console.log(result)
