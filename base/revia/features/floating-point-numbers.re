re 0.1 compact
unit @floats

fn @circle_area(%radius: float64) -> float64 {
  return 3.141592653589793 * %radius * %radius
}

fn @demo() -> (float64, bool, bool) {
  %area = @circle_area(2.5)
  %inf = 1.0 / 0.0
  %nan = 0.0 / 0.0
  return (%area, float64.is_infinite(%inf), %nan != %nan)
}
