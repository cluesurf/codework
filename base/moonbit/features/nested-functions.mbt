fn hypotenuse(width : Double, height : Double) -> Double {
  fn square(value : Double) -> Double {
    value * value
  }
  (square(width) + square(height)).sqrt()
}

fn main {
  println("\{hypotenuse(3.0, 4.0)} \{hypotenuse(5.0, 12.0)}")
}
