def circle_area (radius: f64) : f64 =
  3.141592653589793 * radius * radius

entry main : (f64, bool, bool, bool) =
  let area = circle_area 2.5
  let infinity = 1.0 / 0.0
  let not_a_number = 0.0 / 0.0
  in (area, f64.isinf infinity, f64.isnan not_a_number, not_a_number != not_a_number)
