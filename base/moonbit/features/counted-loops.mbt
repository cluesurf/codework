fn sum_squares(start : Int, stop : Int) -> Int {
  let mut total = 0
  for i in start..=stop {
    total += i * i
  }
  total
}

fn main {
  println("\{sum_squares(1, 5)} \{sum_squares(1, 3)}")
}
