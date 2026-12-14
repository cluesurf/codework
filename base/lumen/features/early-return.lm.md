cell first_even(nums: list[Int]) -> Int
  for n in nums
    if n % 2 == 0
      return n
    end
  end
  return -1
end
