proc applyTwice(fn: proc(x: int): int, value: int): int =
  fn(fn(value))

echo applyTwice(proc(x: int): int = x + 3, 4)
echo applyTwice(proc(x: int): int = x * 2, 3)
