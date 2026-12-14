fn sum_even_range(start : Int, stop : Int, step : Int) -> Int {
  let mut total = 0
  for value in start..=stop {
    if (value - start) % step == 0 {
      total += value
    }
  }
  total
}

fn main {
  println(sum_even_range(2, 10, 2))
}
