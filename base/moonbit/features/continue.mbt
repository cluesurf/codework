fn sum_positive(items : Array[Int]) -> Int {
  let mut total = 0
  for item in items {
    if item < 0 {
      continue
    }
    total += item
  }
  total
}

fn main {
  println("\{sum_positive([3, -1, 4, -2, 5])} \{sum_positive([-5, -1])}")
}
