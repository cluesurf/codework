extends RefCounted

static func display_name(nickname: Variant) -> String:
	if nickname == null:
		return "guest"
	return str(nickname)

static func run() -> Array[String]:
	var nickname: Variant = null
	return [display_name(nickname), display_name("Ada")]
