extends RefCounted

static func classify_score(score: int) -> String:
	match score:
		100:
			return "perfect"
		var high when high >= 80 and high <= 99:
			return "strong"
		var passing when passing >= 60 and passing <= 79:
			return "passing"
		_:
			return "retry"

static func run() -> Array[String]:
	return [
		classify_score(100),
		classify_score(88),
		classify_score(65),
		classify_score(42),
	]
