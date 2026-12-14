[circleArea(radius:float) : float ->
  3.141592653589793 * radius * radius]

[main() : void ->
  let area := circleArea(2.5),
      posInf := 1.0 / 0.0,
      nanVal := 0.0 / 0.0 in
    printf("area=~A inf=~A nan_ne=~A\n", area, posInf, nanVal != nanVal)]
