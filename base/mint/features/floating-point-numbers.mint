module Floats {
  fun circleArea (radius : Number) : Number {
    3.141592653589793 * radius * radius
  }

  fun inspectIeee : Tuple(Number, Number, Bool) {
    let area = circleArea(2.5)
    let inf = 1.0 / 0.0
    let nan = 0.0 / 0.0
    {area, inf, nan != nan}
  }
}
