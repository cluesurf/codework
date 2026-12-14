module prefix_application {
  // Quint exposes named prefix forms for arithmetic operators (iadd, imul)
  // so nested calls have explicit grouping with no precedence ambiguity.
  pure def computeScaled(a: int, b: int, c: int): int =
    imul(iadd(a, b), c)

  run prefixTest = {
    assert(computeScaled(3, 4, 5) == 35 and computeScaled(2, 6, 3) == 24)
  }
}
