fn sum_slice(slice : ArrayView[Int]) -> Int {
  let mut total = 0
  for item in slice {
    total += item
  }
  total
}

fn main {
  let items = [10, 20, 30, 40, 50]
  let middle = items[1:4]
  println(sum_slice(middle))
}
