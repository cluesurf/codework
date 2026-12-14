type Point2D = (Double, Double)

fn manhattan(point : Point2D) -> Double {
  point.0.abs() + point.1.abs()
}

fn main {
  println(manhattan((3.0, 4.0)))
}
