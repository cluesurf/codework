module tagged_unions {
  type Shape =
    | Circle(int)
    | Rect({ width: int, height: int })

  pure def areaUnits(shape: Shape): int =
    match shape {
      | Circle(radius) => 314159 * radius * radius / 1000
      | Rect(box) => box.width * box.height * 100
    }

  run taggedUnionsTest = {
    assert(areaUnits(Circle(2)) == 1256 and areaUnits(Rect({ width: 3, height: 4 })) == 1200)
  }
}
