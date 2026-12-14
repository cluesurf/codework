fn first_even(nums : Array[Int]) -> Int {
  for n in nums {
    if n % 2 == 0 {
      return n
    }
  }
  -1
}

fn main {
  println("\{first_even([1, 3, 8, 10])} \{first_even([1, 3, 5])}")
}
