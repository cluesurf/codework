extends RefCounted

static func run() -> Array[bool]:
	var is_ready: bool = true
	var has_error: bool = false
	var ready_clean: bool = is_ready and not has_error
	var failed_check: bool = (not is_ready) or has_error
	var strict_type: bool = typeof(true) == TYPE_BOOL and typeof(1) != TYPE_BOOL
	return [ready_clean, failed_check, strict_type]
