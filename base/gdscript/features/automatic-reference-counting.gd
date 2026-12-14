extends RefCounted

class TrackedBuffer extends RefCounted:
	var label: String
	var log: Array[String]

	func _init(initial_label: String, target_log: Array[String]) -> void:
		label = initial_label
		log = target_log

	func _notification(what: int) -> void:
		if what == NOTIFICATION_PREDELETE:
			log.append("deinit:" + label)

static func run() -> Array:
	var log: Array[String] = []
	var first: TrackedBuffer = TrackedBuffer.new("alpha", log)
	var second: TrackedBuffer = first
	first = null
	var after_first: Array[String] = log.duplicate()
	second = null
	return [after_first, log]
