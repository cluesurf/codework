let parity = (n: int): string => {
  let label = if mod(n, 2) == 0 {
    "even"
  } else {
    "odd"
  }
  label
}

assert(parity(4) == "even")
assert(parity(7) == "odd")
Console.log((parity(4), parity(7)))
