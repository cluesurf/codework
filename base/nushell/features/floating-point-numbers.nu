def circle-area [radius: float]: nothing -> float {
  3.141592653589793 * $radius * $radius
}

let area = (circle-area 2.5)
let positive_infinity = ("inf" | into float)
let not_a_number = ("NaN" | into float)
let is_nan = ($not_a_number != $not_a_number)

print {
  area: $area
  infinity: $positive_infinity
  is_nan: $is_nan
}
