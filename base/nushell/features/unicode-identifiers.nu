def circle-area [radius: float]: nothing -> float {
  let π = 3.14159
  let δ = $radius * $radius
  $π * $δ
}

print (circle-area 2.0)
print (circle-area 1.0)
