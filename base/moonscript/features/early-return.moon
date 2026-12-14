first_even = (nums) ->
  for n in *nums
    if n % 2 == 0
      return n
  -1

print first_even {3, 7, 8, 10}
