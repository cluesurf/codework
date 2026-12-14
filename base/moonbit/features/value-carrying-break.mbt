fn first_doubled_over_ten(nums : Array[Int]) -> Int {
  for n in nums {
    if n > 10 {
      break n * 2
    }
  } nobreak {
    -1
  }
}

fn main {
  println(first_doubled_over_ten([3, 7, 12, 19]))
  println(first_doubled_over_ten([1, 2, 11]))
}
