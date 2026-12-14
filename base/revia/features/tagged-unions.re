re 0.1 compact
unit @tagged_union_demo

type @Shape = union {
  circle { radius: float64 },
  rect { width: float64, height: float64 }
}

fn @area(%shape: @Shape) -> float64 {
  return match %shape {
    circle(%c) => 3.141592653589793 * %c.radius * %c.radius
    rect(%r) => %r.width * %r.height
  }
}
