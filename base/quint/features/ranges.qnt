module ranges {
  pure def sumEvenRange(start: int, stop: int, step: int): int =
    start.to(stop)
      .filter(n => (n - start) % step == 0)
      .fold(0, (acc, n) => acc + n)

  run rangesTest = assert(sumEvenRange(2, 10, 2) == 30)
}
