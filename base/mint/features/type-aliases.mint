type Point2D = Tuple(Number, Number)

module Geometry {
  fun manhattan (p : Point2D) : Number {
    let {x, y} = p
    Math.abs(x) + Math.abs(y)
  }

  fun demo : Number {
    manhattan({3.0, 4.0})
  }
}
