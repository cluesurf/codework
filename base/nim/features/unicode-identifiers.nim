proc circleArea(radius: float): float =
  let π = 3.14159
  let δ = radius * radius
  π * δ

echo circleArea(2.0)
echo circleArea(1.0)
