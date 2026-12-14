module rec Even: {
  let isEven: int => bool
} = {
  let isEven = (n: int): bool =>
    if n == 0 {
      true
    } else {
      Odd.isOdd(n - 1)
    }
}
and Odd: {
  let isOdd: int => bool
} = {
  let isOdd = (n: int): bool =>
    if n == 0 {
      false
    } else {
      Even.isEven(n - 1)
    }
}

assert(Even.isEven(4) == true)
assert(Odd.isOdd(4) == false)
assert(Odd.isOdd(7) == true)
Console.log((Even.isEven(4), Odd.isOdd(4), Odd.isOdd(7)))
