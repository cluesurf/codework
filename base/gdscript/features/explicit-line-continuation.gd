extends RefCounted

static func compute_continued_total() -> int:
	var total: int = 10 \
		+ 20 \
		+ 30
	return total

static func run() -> int:
	return compute_continued_total()
