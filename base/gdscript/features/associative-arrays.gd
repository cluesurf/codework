extends RefCounted

static func lookup_updated_score(key: String) -> int:
	var scores: Dictionary = {
		"ada": 95,
		"lin": 88,
		"sam": 91,
	}
	scores["lin"] = 92
	return int(scores[key])

static func run() -> Array[int]:
	return [lookup_updated_score("lin"), lookup_updated_score("ada")]
