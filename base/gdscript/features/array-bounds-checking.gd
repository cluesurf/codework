extends RefCounted

static func read_at(nums: Array[int], index: int) -> int:
	return nums[index]

static func run() -> int:
	var nums: Array[int] = [10, 20, 30]
	# read_at(nums, 5) triggers a runtime out-of-bounds index error in Godot.
	return read_at(nums, 2)
