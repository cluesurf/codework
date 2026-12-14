extends RefCounted

static func record_sign(n: int, log: Array[String]) -> void:
	if n > 0:
		log.append("pos")
	elif n == 0:
		log.append("zero")
	else:
		log.append("neg")

static func run() -> Array[String]:
	var log: Array[String] = []
	record_sign(4, log)
	record_sign(0, log)
	record_sign(-9, log)
	return log
