let base = 10

let addBase = (x: int): int => x + base

let callWithLocalBase = (): int => {
  let base = 100
  ignore(base)
  addBase(5)
}

let result = callWithLocalBase()
assert(result == 15)
Console.log(result)
