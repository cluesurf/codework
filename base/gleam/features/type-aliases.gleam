import gleam/float

pub type Point2D =
  #(Float, Float)

pub fn manhattan(point: Point2D) -> Float {
  float.absolute_value(point.0) +. float.absolute_value(point.1)
}

pub fn demo() -> Float {
  manhattan(#(3.0, 4.0))
}
