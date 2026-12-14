circleArea : (Float) ->{} Float
circleArea(radius) = 3.141592653589793 * radius * radius

inspect-floats() = {
  let area = circleArea(2.5)
  let inf = 1.0 / 0.0
  let nan = 0.0 / 0.0
  (area, inf, nan != nan)
}
