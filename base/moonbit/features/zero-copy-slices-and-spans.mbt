fn sum_view(view : ArrayView[Int]) -> Int {
  let mut total = 0
  for value in view {
    total += value
  }
  total
}

fn main {
  let data = [10, 20, 30, 40, 50]
  let middle : ArrayView[Int] = data[1:4]
  println("sum=\{sum_view(middle)} shared_first=\{middle[0] == data[1]}")
}
