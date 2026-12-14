proc readAt(nums: openArray[int], index: int): int =
  nums[index]

let nums = [10, 20, 30]
echo readAt(nums, 2)

try:
  discard readAt(nums, 5)
except IndexDefect as err:
  echo "bounds error: ", err.msg
