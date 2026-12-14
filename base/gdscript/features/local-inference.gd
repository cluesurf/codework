extends RefCounted

static func summarize() -> int:
	var count := 42
	var scores: Array[float] = [1.5, 2.5]
	var total := count + scores.size()
	return total

static func run() -> int:
	return summarize()
