module constructor_patterns {
  type Shape =
    | Circle(int)
    | Rect((int, int))

  pure def areaScaled(shape: Shape): int =
    match shape {
      | Circle(r) => 314159 * r * r / 1000
      | Rect(dims) => dims._1 * dims._2 * 100
    }

  run constructorPatternsTest = {
    assert(areaScaled(Rect((3, 4))) == 1200 and areaScaled(Circle(2)) == 1256)
  }
}
