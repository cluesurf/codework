def read_at(nums: List[Int], index: Int) -> Int
  nums[index]
end

def main() -> Void
  nums = [10, 20, 30]
  puts(read_at(nums, 2))
  # read_at(nums, 5) traps at runtime with an index-out-of-bounds error.
end
