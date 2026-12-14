iterator filterOdd(nums: openArray[int]): int =
  for n in nums:
    if n mod 2 != 0:
      yield n

proc oddSquareSum(nums: openArray[int]): int =
  for n in filterOdd(nums):
    result += n * n

echo oddSquareSum([1, 2, 3, 4, 5])
