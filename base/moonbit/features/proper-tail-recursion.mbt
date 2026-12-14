fn sum_to(n : Int64, acc : Int64) -> Int64 {
  if n <= 0L {
    acc
  } else {
    sum_to(n - 1L, acc + n)
  }
}

fn main {
  println(sum_to(100000L, 0L))
}
