re 0.1 compact
unit @geometry

type @Shape = union {
  circle { r: float64 },
  rect { w: float64, h: float64 }
}

fn @area(%shape: @Shape) -> float64 {
  return match %shape {
    circle(%c) => 3.141592653589793 * %c.r * %c.r
    rect(%r) => %r.w * %r.h
  }
}
