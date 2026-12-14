fn sum_pair(a : Int, b : Int) -> Int {
  let left = a + 1
  let right = b + 1
  left + right
}

fn main {
  println("\{sum_pair(3, 4)} \{sum_pair(0, 0)}")
}
