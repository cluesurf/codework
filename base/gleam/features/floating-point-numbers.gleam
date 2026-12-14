import gleam/float

pub fn circle_area(radius: Float) -> Float {
  3.141592653589793 *. radius *. radius
}

pub fn inspect_floats() -> #(Float, Float, Result(Float, Nil)) {
  let area = circle_area(2.5)
  // Gleam uses IEEE-754 64-bit floats and defines `/. 0.0` as `0.0` so BEAM never traps;
  // `float.divide` reports zero division explicitly as `Error(Nil)`.
  let zero_safe = 1.0 /. 0.0
  let checked = float.divide(0.0, 0.0)
  #(area, zero_safe, checked)
}
