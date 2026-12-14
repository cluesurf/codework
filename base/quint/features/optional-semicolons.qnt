module optional_semicolons {
  pure def sumPair(a: int, b: int): int = {
    val left = a + 1
    val right = b + 1
    left + right
  }

  run sumPairTest = {
    assert(sumPair(3, 4) == 9 and sumPair(0, 0) == 2)
  }
}
