let first_even = fun(nums: [Int]) -> Int do
  for n in iter(nums) do
    if n % 2 == 0 then
      return(n)
    end
  end
  return(-1)
end

print(first_even([1, 3, 8, 10]))
print(first_even([1, 3, 5]))
