pub fun clamp(value : int, low : int, high : int) : int {
  if value < low then {
    low
  } else if value > high then {
    high
  } else {
    value
  }
}

pub fun main() {
  println(clamp(15, 0, 10))
  println(clamp(-3, 0, 10))
  println(clamp(7, 0, 10))
}
