def first_even(nums: List[Int]) -> Int
  for n in nums
    return n if n % 2 == 0
  end
  -1
end

def main() -> Void
  puts(first_even([3, 7, 4, 10]))
  puts(first_even([1, 3, 5]))
end
