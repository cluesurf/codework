let base = 10

proc addBase(x: int): int =
  x + base

proc caller(): int =
  let base = 100
  discard base
  addBase(5)

echo caller()
