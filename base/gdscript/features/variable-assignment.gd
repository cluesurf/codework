extends RefCounted

static func update_score() -> int:
	var score: int = 10
	score = score + 15
	score = 40
	return score

static func run() -> int:
	return update_score()
