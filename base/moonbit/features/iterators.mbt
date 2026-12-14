fn odd_square_sum(nums : Array[Int]) -> Int {
  nums
    .iter()
    .filter(fn(x) { x % 2 != 0 })
    .map(fn(x) { x * x })
    .fold(init=0, fn(acc, x) { acc + x })
}

fn main {
  println(odd_square_sum([1, 2, 3, 4, 5]))
}
