firstEven = (nums) ->
  for n in nums
    return n if n % 2 is 0
  -1

console.log firstEven([3, 5, 8, 10]), firstEven([1, 3, 5])
