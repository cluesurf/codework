extends RefCounted

static func sum_slice(values: Array[int], slot: Array[int], index: int) -> void:
	var subtotal: int = 0
	for value in values:
		subtotal += value
	slot[index] = subtotal

static func threaded_sum(left: Array[int], right: Array[int]) -> int:
	var partials: Array[int] = [0, 0]
	var first := Thread.new()
	var second := Thread.new()
	first.start(sum_slice.bind(left, partials, 0))
	second.start(sum_slice.bind(right, partials, 1))
	first.wait_to_finish()
	second.wait_to_finish()
	return partials[0] + partials[1]

static func run() -> int:
	return threaded_sum([1, 2, 3], [4, 5, 6])
