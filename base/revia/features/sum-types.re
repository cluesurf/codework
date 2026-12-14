re 0.1 compact
unit @shapes

type @Shape = union {
  circle { radius: float64 },
  rectangle { width: float64, height: float64 }
}

fn @area(%shape: @Shape) -> float64 {
  return match %shape {
    circle(%c) => 3.141592653589793 * %c.radius * %c.radius
    rectangle(%r) => %r.width * %r.height
  }
}

fn @demo() -> (float64, float64) {
  %c = @area(@Shape.circle { radius: 2.0 })
  %r = @area(@Shape.rectangle { width: 3.0, height: 4.0 })
  return (%c, %r)
}
