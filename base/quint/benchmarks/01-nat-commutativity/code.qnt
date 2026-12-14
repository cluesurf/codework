module code {
  pure def addNat(a: int, b: int): int = {
    if (a <= 0) b
    else 0.to(a - 1).foldl(b, (acc, _) => acc + 1)
  }

  pure def rightIdentity(a: int): bool =
    addNat(a, 0) == a

  pure def commutative(a: int, b: int): bool =
    addNat(a, b) == addNat(b, a)
}
