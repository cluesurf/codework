iterator fibonacci(): int {.closure.} =
  var a = 0
  var b = 1
  while true:
    yield a
    (a, b) = (b, a + b)

proc take(count: int, gen: iterator(): int): seq[int] =
  for _ in 0 ..< count:
    let value = gen()
    if finished(gen):
      break
    result.add(value)

echo take(6, fibonacci)
