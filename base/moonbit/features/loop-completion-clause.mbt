fn find_divisor(nums : Array[Int], divisor : Int) -> String {
  for n in nums {
    if n % divisor == 0 {
      break "found:\{n}"
    }
  } nobreak {
    "none"
  }
}

fn main {
  println(find_divisor([3, 6, 7], 2))
  println(find_divisor([3, 5, 7], 2))
  println(find_divisor([], 2))
}
