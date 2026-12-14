extends RefCounted

static func ends_sum(xs: Array[int]) -> int:
	match xs:
		[]:
			return 0
		[var only]:
			return int(only)
		[var first, ..]:
			return int(first) + xs[-1]
	return 0

static func run() -> Array[int]:
	return [ends_sum([10, 20, 30, 5]), ends_sum([9]), ends_sum([])]
