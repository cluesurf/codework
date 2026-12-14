module arbitrary_precision_integers {
  pure val twoTo100: int = 2^100

  pure def factorial(n: int): int =
    1.to(n).fold(1, (acc, k) => acc * k)

  run arbitraryPrecisionTest = {
    assert(
      twoTo100 == 1267650600228229401496703205376 and
      factorial(30) == 265252859812191058636308480000000
    )
  }
}
