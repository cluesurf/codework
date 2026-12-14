extends RefCounted

static func sum_doubled() -> int:
	var numbers := [1, 2, 3]
	var total := 0
	for number in numbers:
		var doubled := int(number) * 2
		total += doubled
	return total

static func run() -> int:
	return sum_doubled()
