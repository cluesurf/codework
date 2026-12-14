fn clamp(value : Int, low : Int, high : Int) -> Int {
  if value < low {
    return low
  }
  if value > high {
    return high
  }
  value
}

fn main {
  println("\{clamp(15, 0, 10)} \{clamp(-3, 0, 10)} \{clamp(7, 0, 10)}")
}
