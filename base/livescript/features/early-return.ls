first-even = (nums) ->
  for value in nums
    return value if value % 2 == 0
  -1

console.log first-even [3, 7, 8, 12]
