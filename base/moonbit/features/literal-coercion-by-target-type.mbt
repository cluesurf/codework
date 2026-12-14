fn take_int(x : Int) -> Int {
  x
}

fn take_double(y : Double) -> Double {
  y
}

fn main {
  // Numeric literals overload to Int or Double from each parameter's expected type.
  println("\{take_int(10)} \{take_double(10)}")
}
