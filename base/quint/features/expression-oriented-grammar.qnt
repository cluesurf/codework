module expression_oriented_grammar {
  pure def parity(n: int): str = {
    val label = if (n % 2 == 0) "even" else "odd"
    label
  }

  run parityTest = {
    assert(parity(4) == "even" and parity(7) == "odd")
  }
}
