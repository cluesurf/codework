fn sum_powers_below(limit : Int) -> Int {
  let mut total = 0
  for x = 1; x < limit; x = x * 2 {
    total += x
  }
  total
}

fn main {
  println("\{sum_powers_below(100)} \{sum_powers_below(10)}")
}
