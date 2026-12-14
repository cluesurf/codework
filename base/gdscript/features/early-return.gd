extends RefCounted

static func first_even(nums: Array[int]) -> int:
	for value in nums:
		if value % 2 == 0:
			return value
	return -1

static func run() -> Array[int]:
	return [first_even([1, 3, 8, 10]), first_even([1, 3, 5])]
