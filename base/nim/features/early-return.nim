proc firstEven(nums: openArray[int]): int =
  for n in nums:
    if n mod 2 == 0:
      return n
  -1

echo firstEven([1, 3, 8, 10])
echo firstEven([1, 3, 5])
