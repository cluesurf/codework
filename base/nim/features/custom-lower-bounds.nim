proc sumExtremes(): int =
  let temps: array[-2..2, int] = [-10, -5, 0, 5, 10]
  temps[-2] + temps[2]

echo sumExtremes()
