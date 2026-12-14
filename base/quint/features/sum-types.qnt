module sum_types {
  // Quint is exact-integer only; circle area uses scaled pi (314159 / 100000).
  type Shape =
    | Circle(int)
    | Rectangle({ width: int, height: int })

  pure def areaScaled100(shape: Shape): int =
    match shape {
      | Circle(radius) => 314159 * radius * radius / 1000
      | Rectangle(rect) => rect.width * rect.height * 100
    }

  run sumTypesTest = {
    assert(areaScaled100(Circle(2)) == 1256 and areaScaled100(Rectangle({ width: 3, height: 4 })) == 1200)
  }
}
