fn read_at(nums : Array[Int], index : Int) -> Int {
  nums[index]
}

fn main {
  let nums = [10, 20, 30]
  println(read_at(nums, 2))
  // read_at(nums, 5) aborts at runtime with an index-out-of-bounds panic.
  println(nums.get(5))
}
