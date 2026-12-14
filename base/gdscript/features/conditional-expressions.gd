extends RefCounted

static func classify(temp: int) -> String:
	var tier: String = "hot" if temp >= 30 else ("mild" if temp >= 15 else "cold")
	return tier

static func run() -> Array[String]:
	return [classify(32), classify(20), classify(5)]
