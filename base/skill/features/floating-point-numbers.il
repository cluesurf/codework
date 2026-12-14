; IEEE-754 binary floating-point arithmetic and special values
procedure(circleArea(radius)
  3.141592653589793 * radius * radius
)

let((area posInf nanVal)
  area = circleArea(2.5)
  posInf = 1.0 / 0.0
  nanVal = 0.0 / 0.0
  printf("area=%.12f inf=%L nanSelfNeq=%L\n" area posInf (nanVal != nanVal))
)
