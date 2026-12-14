module type_aliases {
  // Quint integers are arbitrary-precision; coordinates use int transparently.
  type Point2D = (int, int)

  pure def absInt(n: int): int = if (n < 0) -n else n

  pure def manhattan(p: Point2D): int =
    absInt(p._1) + absInt(p._2)

  run typeAliasTest = assert(manhattan((3, 4)) == 7)
}
