cell circleArea(radius: Float) -> Float
  return 3.141592653589793 * radius * radius
end

cell main() -> (Float, Float, Bool)
  let area = circleArea(2.5)
  let inf = 1.0 / 0.0
  let nan = 0.0 / 0.0
  return (area, inf, nan != nan)
end
