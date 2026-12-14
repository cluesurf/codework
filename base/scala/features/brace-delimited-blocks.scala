def clamp(value: Int, low: Int, high: Int): Int = {
  if (value < low) {
    low
  } else if (value > high) {
    high
  } else {
    value
  }
}

@main def run(): Unit = {
  println(clamp(15, 0, 10))
  println(clamp(-3, 0, 10))
  println(clamp(7, 0, 10))
}
