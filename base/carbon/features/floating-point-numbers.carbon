library "floating_point_numbers";

fn CircleArea(radius: f64) -> f64 {
  return 3.141592653589793 * radius * radius;
}

fn InspectFloats() -> (f64, f64, bool) {
  let area: f64 = CircleArea(2.5);
  let positive_infinity: f64 = 1.0 / 0.0;
  let not_a_number: f64 = 0.0 / 0.0;
  let is_nan: bool = not_a_number != not_a_number;
  return (area, positive_infinity, is_nan);
}
